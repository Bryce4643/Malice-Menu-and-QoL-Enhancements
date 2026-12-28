/*
 * MaliceCheck: finds out why Malice Menu does not load on a console.  It only reads: nothing in the game, on the
 * console or in the settings is changed.  Send it while GTA VI is on the screen and not paused; the answer is in
 * /data/malice_check.log.
 *
 * The game's code is only ever read through the kernel (mdbg), never through ps5debug: on a console where code can
 * be run but not read, ps5debug's way of reading could take the whole console down.
 */
#include <ps5/kernel.h>
#include <ps5/mdbg.h>

#include <errno.h>
#include <netinet/in.h>
#include <stdarg.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/socket.h>
#include <sys/sysctl.h>
#include <sys/time.h>
#include <sys/types.h>
#include <sys/user.h>
#include <unistd.h>

#define LOG_PATH "/data/malice_check.log"
#define TITLE_ID "PPSA01547"

/* GTA VI 01.003.001, relative to the image base; the same places the loader uses */
#define PLAYER_PED_ID 0x06b98eb0ul   /* code */
#define NATIVE_LOCK 0x00001040ul     /* code */
#define ONACQUIRE_SLOT 0x0a226ec0ul  /* data: holds base + ONACQUIRE */
#define ONACQUIRE 0x0194fbf0ul
#define PAD_SLOT 0x0a346878ul        /* data: an imported function */
#define GAME_CLOCK 0x0dc08a38ul    /* data: counts while the game runs */
#define LOCAL_PED 0x0dbf8000ul       /* data: set once the player is in the world */
#define CTRL_ADDR 0x9200000000ul     /* a loaded menu's page */

typedef struct {
	char useless[45];
	char message[3075];
} notify_request_t;
int sceKernelSendNotificationRequest(int, notify_request_t *, size_t, int);
int sceKernelGetAppInfo(pid_t pid, void *info);

static void notify(const char *text)
{
	static notify_request_t request;
	memset(&request, 0, sizeof(request));
	snprintf(request.message, sizeof(request.message), "%s", text);
	sceKernelSendNotificationRequest(0, &request, sizeof(request), 0);
}

static FILE *g_log;
/* Every line goes to the disk at once, so that a crash still leaves the ones before it. */
__attribute__((format(printf, 1, 2))) static void say(const char *format, ...)
{
	va_list list;
	va_start(list, format);
	vfprintf(g_log, format, list);
	va_end(list);
	fputc('\n', g_log);
	fflush(g_log);
	fsync(fileno(g_log));
}

static bool is_gta(int pid)
{
	uint8_t info[0x200] = {0};
	if (sceKernelGetAppInfo(pid, info) != 0) return false;
	for (int i = 0; i < 0x80; ++i)
		if (!memcmp(info + i, TITLE_ID, 9)) return true;
	return false;
}

static int find_game(void)
{
	int mib[4] = {CTL_KERN, KERN_PROC, KERN_PROC_PROC, 0};
	size_t len = 0;
	if (sysctl(mib, 4, NULL, &len, NULL, 0) != 0 || !len) return -1;
	len += len >> 2;
	uint8_t *all = malloc(len);
	int found = -1;
	if (all && sysctl(mib, 4, all, &len, NULL, 0) == 0) {
		for (size_t at = 0; at + sizeof(struct kinfo_proc) <= len;) {
			struct kinfo_proc *kp = (struct kinfo_proc *)(all + at);
			if (kp->ki_structsize < (int)sizeof(struct kinfo_proc)) break;
			if (!strcmp(kp->ki_comm, "eboot.bin")) {
				bool gta = is_gta(kp->ki_pid);
				say("process eboot.bin, pid %d%s", kp->ki_pid, gta ? ", is GTA VI" : ", something else");
				if (gta) found = kp->ki_pid;
			}
			at += (size_t)kp->ki_structsize;
		}
	}
	free(all);
	return found;
}

/* The installed version, as the console's own list has it. */
static void installed_version(void)
{
	static const char *const paths[] = {"/user/appmeta/" TITLE_ID "/param.json", "/system_data/priv/appmeta/" TITLE_ID "/param.json"};
	static const char *const keys[] = {"\"contentVersion\"", "\"masterVersion\"", "\"requiredSystemSoftwareVersion\""};
	static char text[0x10000];
	for (int p = 0; p < 2; ++p) {
		FILE *f = fopen(paths[p], "r");
		if (!f) continue;
		text[fread(text, 1, sizeof(text) - 1, f)] = 0;
		fclose(f);
		for (int k = 0; k < 3; ++k) {
			char *at = strstr(text, keys[k]);
			if (at) say("installed: %.*s", (int)strcspn(at, ",\r\n}"), at);
		}
		return;
	}
	say("installed: param.json not found");
}

static int PID;
static bool look(const char *what, uint64_t at, void *out, size_t len)
{
	memset(out, 0, len);
	errno = 0;
	int result = mdbg_copyout(PID, (intptr_t)at, out, len);
	int error = errno;
	char hex[64] = "";
	for (size_t i = 0; i < len && i < 16; ++i) snprintf(hex + i * 2, 3, "%02x", ((uint8_t *)out)[i]);
	int prot = kernel_get_vmem_protection(PID, (intptr_t)(at & ~0x3ffful), 0x4000);
	if (result == 0) say("  %-22s 0x%012lx  prot %#x  read ok  %s", what, at, prot, hex);
	else say("  %-22s 0x%012lx  prot %#x  NOT READABLE (result %#x, errno %d)", what, at, prot, result, error);
	return result == 0;
}

static void look_all(const char *how, uint64_t base)
{
	uint8_t code[16];
	uint64_t slot = 0, ped = 0;
	uint32_t second = 0;
	static const uint8_t start[8] = {0x55, 0x48, 0x89, 0xe5, 0x41, 0x57, 0x41, 0x56};
	say("base from %s: 0x%lx", how, base);
	if (!base) return;
	bool ok = look("code: PLAYER_PED_ID", base + PLAYER_PED_ID, code, sizeof(code));
	if (ok) say("    code is %s", memcmp(code, start, 8) ? "DIFFERENT from 01.003.001" : "the same as in 01.003.001");
	look("code: native lock", base + NATIVE_LOCK, code, sizeof(code));
	if (look("data: OnAcquire slot", base + ONACQUIRE_SLOT, &slot, 8))
		say("    points to base + 0x%lx, %s", slot - base, slot - base == ONACQUIRE ? "as expected" : "NOT as expected");
	look("data: pad slot", base + PAD_SLOT, &slot, 8);
	look("data: player", base + LOCAL_PED, &ped, 8);
	if (look("data: clock", base + GAME_CLOCK, &second, 4)) {
		int changes = 0;
		uint32_t now = second, last = second;
		for (int i = 0; i < 50; ++i) {
			usleep(100000);
			if (mdbg_copyout(PID, (intptr_t)(base + GAME_CLOCK), &now, 4) == 0 && now != last) ++changes;
			last = now;
		}
		say("    game clock: %u, then %u after 5 s, %d changes%s", second, now, changes,
		    changes ? "" : "  (paused, in the background, or not the clock)");
	}
}

/* ---- ps5debug: is it there, and what does it say about the base? ---- */
struct __attribute__((packed)) packet { uint32_t magic, cmd, len; };
struct __attribute__((packed)) map { char name[32]; uint64_t start, end, offset; uint16_t prot; };
_Static_assert(sizeof(struct map) == 58, "maps entry");

static bool get(int s, void *out, size_t len)
{
	for (uint8_t *p = out; len;) {
		ssize_t n = read(s, p, len);
		if (n <= 0) return false;
		p += n;
		len -= (size_t)n;
	}
	return true;
}

static uint64_t ps5debug_base(void)
{
	struct sockaddr_in sa = {.sin_family = AF_INET, .sin_port = htons(744), .sin_addr.s_addr = htonl(INADDR_LOOPBACK)};
	struct timeval wait = {10, 0};
	int s = socket(AF_INET, SOCK_STREAM, 0);
	if (s >= 0) setsockopt(s, SOL_SOCKET, SO_RCVTIMEO, &wait, sizeof(wait));
	if (s < 0 || connect(s, (struct sockaddr *)&sa, sizeof(sa)) != 0) {
		say("ps5debug: NOT running on port 744");
		if (s >= 0) close(s);
		return 0;
	}
	uint64_t base = 0;
	uint32_t count = 0, status = 0;
	struct __attribute__((packed)) { struct packet head; uint32_t pid; } ask = {{0xFFAABBCCu, 0xBDAA0004u, 4}, (uint32_t)PID};
	if (write(s, &ask, sizeof(ask)) != (ssize_t)sizeof(ask) || !get(s, &status, 4) || status != 0x80000000u || !get(s, &count, 4)) {
		say("ps5debug: running, but gives no memory map (status %#x)", status);
	} else {
		say("ps5debug: running, %u entries in the memory map", count);
		for (uint32_t i = 0; i < count; ++i) {
			struct map e;
			if (!get(s, &e, sizeof(e))) {
				say("ps5debug: the map broke off at entry %u", i);
				break;
			}
			e.name[31] = 0;
			if (strcmp(e.name, "executable")) continue;
			say("  executable 0x%012lx-0x%012lx prot %#x", e.start, e.end, e.prot);
			if ((e.prot & 4) && (!base || e.start < base)) base = e.start;
		}
	}
	close(s);
	return base;
}

int main(void)
{
	g_log = fopen(LOG_PATH, "w");
	if (!g_log) {
		notify("Malice Check: the log could not be written to /data.");
		return 1;
	}
	say("Malice Check 1");
	say("firmware: %#x", kernel_get_fw_version());
	installed_version();
	PID = find_game();
	if (PID < 0) {
		say("GTA VI is not running");
		notify("Malice Check: GTA VI is not running.\nStart it, get into the world, then send this again.");
		fclose(g_log);
		return 0;
	}
	notify("Malice Check is running.\nKeep GTA VI on the screen, not paused, for 20 seconds.");

	uint32_t handle = 0;
	int result = kernel_dynlib_handle(PID, "eboot.bin", &handle);
	intptr_t kernel = result == 0 ? kernel_dynlib_mapbase_addr(PID, handle) : 0;
	say("kernel: module eboot.bin %s, handle %#x", result == 0 ? "found" : "NOT found", handle);
	look_all("the kernel", kernel > 0 ? (uint64_t)kernel : 0);
	uint64_t debugger = ps5debug_base();
	if (debugger && debugger != (uint64_t)kernel) look_all("ps5debug", debugger);
	else if (debugger) say("base from ps5debug: the same");

	uint64_t magic = 0;
	say("menu: %s", mdbg_copyout(PID, CTRL_ADDR, &magic, 8) == 0 && magic == 0x324c4e454d534242ul ? "loaded" : "not loaded");
	say("done");
	fclose(g_log);
	notify("Malice Check is done.\nThe answer is in /data/malice_check.log");
	return 0;
}
