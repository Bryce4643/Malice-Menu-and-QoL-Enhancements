/*
 * MaliceLoader — reconstructed from MaliceLoader.elf (ps5-payload-sdk payload, Homebrew clang/LLD 22.1.8).
 *
 * Injects the embedded freestanding menu image (menu_elf_start..menu_elf_end, see menu_blob.S) into the running
 * GTA VI process (PPSA01547 01.003.001 on firmware 14.23) through the ps5debug-NG server on 127.0.0.1:744,
 * then installs three hooks:
 *   - GOT slot 0x0a346878, the imported pad/input fn      -> menu pad_hook
 *   - game fn-ptr slot 0x0a226ec0 (OnAcquire, 0x194fbf0) -> menu acq_hook
 *   - the entry at +0x20 of the script threads' vtable (slot 0x0a30cb90) -> trampoline -> script_hook, then the
 *     original.  0x6d6b366 calls it for every running script, with that script active.  All three are data: a copy
 *     from the store has its code locked against reading and writing on firmware 14.
 *
 * Every GAME_* address below is an **eboot vaddr**, not a runtime address: firmware 14.23 maps the main
 * executable at a base that is randomised on every launch, so the loader discovers it with CMD_PROC_MAPS and
 * wraps each address in GAME().  The 01.002.001 build could hardcode runtime = vaddr + 0x400000; this one
 * cannot.  g_game_base is also handed to the menu in ControlBlock.game_base.
 *
 * Function addresses in comments are offsets in the original MaliceLoader.elf.
 */
#include <ps5/kernel.h>

#include <elf.h>
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/socket.h>
#include <sys/sysctl.h>
#include <sys/types.h>
#include <sys/user.h>
#include <netinet/in.h>
#include <unistd.h>
#include <time.h>
#include <netinet/tcp.h>
#include <fcntl.h>
#include <signal.h>
#include <sys/stat.h>
#include <ps5/mdbg.h>

#include "menu_syms.h" /* MENU_SYM_* offsets of the embedded menu image (generated from its symtab) */
#include "radio.h"
#include "keyboard.h"
#include "visual_sites.h" /* MaliceMenu/src: eboot pages the menu writes for its post-effect toggles */

#define LOG_PATH "/data/malice_loader.log"

/* ps5debug-NG wire protocol (ps5debug-NG/common/include/protocol.h) */
#define PS5DEBUG_PORT 744
#define PACKET_MAGIC 0xFFAABBCCu
#define CMD_PROC_READ 0xBDAA0002u
#define CMD_PROC_WRITE 0xBDAA0003u
#define CMD_PROC_MAPS 0xBDAA0004u
#define CMD_PROC_PROTECT 0xBDAA0008u
#define CMD_SUCCESS 0x80000000u

struct cmd_packet {
	uint32_t magic;
	uint32_t cmd;
	uint32_t datalen;
} __attribute__((packed));

struct cmd_proc_rw_packet {
	uint32_t pid;
	uint64_t address;
	uint32_t length;
} __attribute__((packed));

struct cmd_proc_protect_packet {
	uint32_t pid;
	uint64_t address;
	uint32_t length;
	uint32_t prot;
} __attribute__((packed));

/* CMD_PROC_MAPS reply: u32 count, then this entry per mapping. */
struct cmd_proc_maps_entry {
	char name[32];
	uint64_t start;
	uint64_t end;
	uint64_t offset;
	uint16_t prot;
} __attribute__((packed));
_Static_assert(sizeof(struct cmd_proc_maps_entry) == 58, "maps entry");

/* Game (PPSA01547 01.003.001) eboot vaddrs - wrap in GAME() for a live address */
#define GAME_PAD_CALLBACK_SLOT 0x0a346878ul /* GOT slot of the imported pad fn (NID "YndgXqQVV7c#U#U");
                                              replaced by pad_hook, which chains to the original via g_orig */
#define GAME_ONACQUIRE_SLOT 0x0a226ec0ul    /* fn ptr; replaced by acq_hook */
#define GAME_MAP_SLOT 0x0a278b88ul          /* the map's update, each picture; called by map_hook */
#define GAME_MAP_ORIG 0x050e7620ul
#define GAME_ONACQUIRE_ORIG 0x0194fbf0ul    /* expected original value of GAME_ONACQUIRE_SLOT */
#define GAME_PLAYER_PED_ID 0x06b98eb0ul     /* native handler PLAYER_PED_ID (0x6471F11FF69D8A77) */
#define GAME_NATIVE_LOCK 0x00001040ul       /* called at the start of every native handler */
#define GAME_SCRIPT_SLOT 0x0a30cb90ul       /* fn ptr: runs one script for this frame (thread, flag); replaced by the trampoline */
#define GAME_SCRIPT_ORIG 0x06d0f2d0ul       /* expected original value of GAME_SCRIPT_SLOT */
#define GAME_HUD_LIST 0x0e68bc00ul          /* pointer to {.., +0x1c u32 count, +0x20 entries[]} */

/* Runtime image base, discovered by dbg_image_base() before any game access. */
static uint64_t g_game_base;
static bool g_locked; /* the game's code can be run, but neither read nor written: see code_locked */
#define GAME(vaddr) (g_game_base + (uint64_t)(vaddr))

/* Control page: the menu finds everything it needs here (see MaliceMenu/src/types.h ControlBlock). */
#define CTRL_ADDR 0x9200000000ul
#define CTRL_PAGE_SIZE 0x4000
#define CTRL_MAGIC 0x324c4e454d534242ul /* "BBSMENL2" */
#define EXT_SIZE 0x10000

extern const uint8_t menu_elf_start[];
extern const uint8_t menu_elf_end[];

static int PID = -1;
static int g_sock = -1;

static int64_t now_ms(void)
{
	struct timespec t;
	clock_gettime(CLOCK_MONOTONIC, &t);
	return (int64_t)t.tv_sec * 1000 + t.tv_nsec / 1000000;
}
static int64_t g_started; /* auto loader: when the game was seen; the log then says how long ago that was */

// 0x9370
static char g_last[0x100]; /* the last line of the log */
static void LOG(const char *msg)
{
	snprintf(g_last, sizeof(g_last), "%s", msg);
	FILE *f = fopen(LOG_PATH, "a");
	if (!f) return;
	if (g_started) fprintf(f, "%5.1fs ", (double)(now_ms() - g_started) / 1000);
	fputs(msg, f);
	fputc('\n', f);
	fclose(f);
}

static bool dbg_connect(void)
{
	g_sock = socket(AF_INET, SOCK_STREAM, 0);
	struct sockaddr_in sa = {0};
	sa.sin_family = AF_INET;
	sa.sin_port = htons(PS5DEBUG_PORT);
	sa.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
	int yes = 1; /* many small questions: never hold one back */
	if (g_sock >= 0) setsockopt(g_sock, IPPROTO_TCP, TCP_NODELAY, &yes, sizeof(yes));
	if (g_sock >= 0 && connect(g_sock, (struct sockaddr *)&sa, sizeof(sa)) == 0) return true;
	if (g_sock >= 0) close(g_sock);
	g_sock = -1;
	return false;
}

static bool send_all(const void *buf, int len)
{
	const uint8_t *p = buf;
	while (len) {
		int n = (int)write(g_sock, p, len);
		if (n <= 0) return false;
		len -= n;
		p += n;
	}
	return true;
}

static bool recv_all(void *buf, int len)
{
	uint8_t *p = buf;
	while (len) {
		int n = (int)read(g_sock, p, len);
		if (n <= 0) return false;
		len -= n;
		p += n;
	}
	return true;
}

static bool send_cmd(uint32_t cmd, const void *body, uint32_t len)
{
	struct cmd_packet hdr = {PACKET_MAGIC, cmd, len};
	uint8_t all[sizeof(hdr) + 64]; /* in one piece */
	if (len > 64) return false;
	memcpy(all, &hdr, sizeof(hdr));
	memcpy(all + sizeof(hdr), body, len);
	return send_all(all, (int)(sizeof(hdr) + len));
}

static bool recv_status_ok(void)
{
	uint32_t status = 0;
	return recv_all(&status, sizeof(status)) && status == CMD_SUCCESS;
}

// 0x9bc0
static int dbg_status(void)
{
	return recv_status_ok() ? 0 : -1;
}

// 0x9a80
static void dbg_read(int pid, uint64_t addr, void *buf, int len)
{
	if (mdbg_copyout(pid, addr, buf, (unsigned long)len) == 0) return; /* the kernel's own way, a hundred times faster */
	struct cmd_proc_rw_packet rp = {pid, addr, len};
	if (!send_cmd(CMD_PROC_READ, &rp, sizeof(rp))) return;
	if (!recv_status_ok()) return;
	recv_all(buf, len);
}

// 0x9630
static void dbg_write(int pid, uint64_t addr, const void *buf, int len)
{
	struct cmd_proc_rw_packet wp = {pid, addr, len};
	if (!send_cmd(CMD_PROC_WRITE, &wp, sizeof(wp))) return;
	if (!recv_status_ok()) return;
	if (!send_all(buf, len)) return;
	dbg_status();
}

// 0x9520
// Returns false when the request failed or the kernel refused the mprotect; the original discards
// the status and returns nothing (callers there ignore it).
static bool dbg_protect(int pid, uint64_t addr, uint32_t len)
{
	struct cmd_proc_protect_packet pp = {pid, addr, len, 7 /* rwx */};
	if (!send_cmd(CMD_PROC_PROTECT, &pp, sizeof(pp))) return false;
	uint32_t status;
	if (!recv_all(&status, sizeof(status))) return false;
	return status == CMD_SUCCESS;
}

/*
 * Lowest executable mapping named "executable" = the main executable's base.
 * The whole reply is drained even once the answer is known, so the socket stays in sync.
 */
static uint64_t dbg_image_base(int pid)
{
	struct cmd_packet hdr = {PACKET_MAGIC, CMD_PROC_MAPS, sizeof(uint32_t)};
	uint32_t pid32 = (uint32_t)pid;
	if (!send_all(&hdr, sizeof(hdr)) || !send_all(&pid32, sizeof(pid32))) return 0;
	if (!recv_status_ok()) return 0;
	uint32_t num = 0;
	if (!recv_all(&num, sizeof(num))) return 0;
	uint64_t base = 0;
	for (uint32_t i = 0; i < num; ++i) {
		struct cmd_proc_maps_entry e;
		if (!recv_all(&e, sizeof(e))) return 0;
		e.name[sizeof(e.name) - 1] = 0;
		if (strcmp(e.name, "executable") != 0) continue;
		if (!(e.prot & 4)) continue; /* must be executable */
		if (!base || e.start < base) base = e.start;
	}
	return base;
}

static uint64_t g_image; /* the menu this process installed */

static uint64_t rd64(uint64_t addr)
{
	uint64_t v = 0;
	dbg_read(PID, addr, &v, sizeof(v));
	return v;
}

/*
 * 0x9780 — pick the HUD/UI object the menu draws through. [GAME_HUD_LIST] holds a count (+0x1c) and an array
 * (+0x20) of entries; for the first 64, entry->+0x1348 is a candidate object. A candidate qualifies when the
 * string at [[[obj+0xc0]+0x48]+0x68] contains ",824569,"; its score is the u32 at [[[[obj+0xc0]+0x58]+0xd8]]+0xe0.
 * Highest score wins (later entries win ties); a best score below 10 means "not found".
 */
static uint64_t find_hud(void)
{
	uint64_t list = rd64(GAME(GAME_HUD_LIST));
	if (!list) return 0;
	uint32_t count = 0;
	dbg_read(PID, list + 0x1c, &count, sizeof(count));
	uint64_t entries = rd64(list + 0x20);
	if (!count) return 0;

	uint32_t best = 0;
	uint64_t hud = 0;
	for (uint64_t i = 0; i < count && i < 64; ++i, entries += 8) {
		uint64_t obj = rd64(rd64(entries) + 0x1348);
		if (!obj) continue;
		uint64_t desc = rd64(obj + 0xc0);
		if (!desc) continue;
		uint64_t info = rd64(desc + 0x48);
		if (!info) continue;
		char name[0x80];
		dbg_read(PID, rd64(info + 0x68), name, sizeof(name));
		name[sizeof(name) - 1] = 0;
		if (!strstr(name, ",824569,")) continue;

		uint32_t score = 0;
		uint64_t p = rd64(rd64(desc + 0x58) + 0xd8);
		if (p && (p = rd64(p)) != 0) score = (uint32_t)rd64(p + 0xe0);
		if (score >= best) {
			best = score;
			hud = obj;
		}
	}
	return best >= 10 ? hud : 0;
}

/* The title id is looked for in the whole answer: on 14.23 it starts at +0x10, the struct in the SDK's samples has it at +0x14. */
int sceKernelGetAppInfo(pid_t pid, void *info);
#define TITLE_ID "PPSA01547"
static bool is_gta(int pid)
{
	uint8_t info[0x200] = {0};
	if (pid <= 0 || sceKernelGetAppInfo(pid, info) != 0) return false;
	for (int i = 0; i < 0x80; ++i)
		if (!memcmp(info + i, TITLE_ID, 9)) return true;
	return false;
}

/* pid of the game; if none says it is GTA VI, of the last process named eboot.bin (system dialogs are too), or -1 */
static int find_eboot_pid(void)
{
	int mib[4] = {CTL_KERN, KERN_PROC, KERN_PROC_PROC, 0};
	size_t len = 0;
	if (sysctl(mib, 4, NULL, &len, NULL, 0) != 0 || len == 0) return -1;
	len += len >> 2;
	uint8_t *buf = malloc(len);
	if (!buf || sysctl(mib, 4, buf, &len, NULL, 0) != 0 || len < sizeof(struct kinfo_proc)) {
		free(buf);
		return -1;
	}
	int pid = -1;
	for (size_t off = 0;;) {
		struct kinfo_proc *kp = (struct kinfo_proc *)(buf + off);
		int size = kp->ki_structsize;
		if (size < (int)sizeof(struct kinfo_proc)) break;
		if (!strcmp(kp->ki_comm, "eboot.bin")) {
			pid = kp->ki_pid;
			if (is_gta(pid)) break;
		}
		off += size;
		if (off + sizeof(struct kinfo_proc) > len) break;
	}
	free(buf);
	return pid;
}

static intptr_t resolve(const char *nid)
{
	intptr_t addr = kernel_dynlib_resolve(PID, 1, nid); /* libkernel */
	if (!addr) addr = kernel_dynlib_resolve(PID, 0x2001, nid); /* libkernel_sys */
	return addr;
}

/* What the 0x220-byte control block written to CTRL_ADDR holds (see the menu's ControlBlock). */
struct control_init {
	uint64_t magic;         /* +0x00 "BBSMENL2" */
	uint32_t stop;          /* +0x08 */
	uint32_t loaded;        /* +0x0c */
	uint64_t game_base;     /* +0x10 */
	uint64_t usleep;        /* +0x18 sceKernelUsleep */
	uint64_t image;         /* +0x20 menu image in the game */
	uint64_t image_size;    /* +0x28 */
	uint64_t orig_pad_cb;   /* +0x30 old [GAME_PAD_CALLBACK_SLOT] */
	uint64_t orig_acquire;  /* +0x38 GAME_ONACQUIRE_ORIG */
	uint8_t pad40[0xc0];    /* +0x40 probe area, used by the menu at run time */
	uint64_t hud;           /* +0x100 find_hud() */
	uint32_t pad_status;    /* +0x108 written by the menu at run time */
	uint32_t visual_magic;  /* +0x10c MALICE_VISUAL_MAGIC once the visual_sites pages are writable */
	uint64_t reserve;       /* +0x110 the block both menu slots live in */
	uint64_t reserve_size;  /* +0x118 */
	uint32_t radio_stop;    /* +0x120 the slot the radio's ring is in is about to be written */
	uint8_t pad124[0xfc];
};
_Static_assert(sizeof(struct control_init) == 0x220, "control block");

static void put64(uint64_t addr, uint64_t v)
{
	dbg_write(PID, addr, &v, sizeof(v));
}

/*
 * Settings helper: the game cannot write files, so after the install this process stays and serves
 * the menu's g_cfg mailbox.  It polls through the kernel (mdbg_copyout), which 14.23 allows for reads
 * but not for writes (EPERM), so its few replies go through a short ps5debug connection.  The pid is
 * looked up again before every access and it leaves as soon as the game is gone or is another process.
 */
#define CFG_DIR "/data/malice/config"
#define CFG_FILE CFG_DIR "/config.json"
#define CFG_TEMP CFG_DIR "/config.json.tmp"
#define INTRO_OFF CFG_DIR "/no-opening-animation" /* there = the menu's opening is switched off */
#define KEYS_ON CFG_DIR "/keyboard-and-mouse" /* there = the menu uses a keyboard and a mouse */
#define SKIP_LOGOS CFG_DIR "/skip-intro-logos" /* there = the auto loader skips the game's logo movie */
#define CFG_MARK CFG_DIR "/config.applying"
#define CFG_TEXT 0x2000
/* Saved vehicles: the menu's CarMail from +0x10 on, as it is (menu globals.h). */
#define CARS_DIR "/data/malice/vehicles"
#define CARS_FILE CARS_DIR "/saved.bin"
#define CARS_SIZE 0x5010
#define CARS_MAGIC 0x53524143u
/* Favorites and hotkeys: the menu's MarkMail as it is (finder.h).  Saved whenever its counter moves. */
#define MARKS_FILE CFG_DIR "/favorites.bin"
#define MARKS_SIZE 984
#define MARKS_MAGIC 0x4b52414du
#define REPLAY_FILE CFG_DIR "/replay.bin" /* the menu's ReplayMail: what a mission replay has changed */
#define REPLAY_SIZE 320
#define REPLAY_MAGIC 0x594c5052u
#define WEAR_FILE CFG_DIR "/appearances.bin" /* the menu's WearMail: saved appearances */
#define WEAR_SIZE 10272
#define OWN_FILE CFG_DIR "/ownlook.bin" /* the menu's WearOwn: Jason and Lucia before another look */
#define OWN_MAGIC 0x4c4e574fu
#define OWN_SIZE 2080
#define WEAR_MAGIC 0x52414557u
struct cfg_head { /* the menu's CfgMail without its text */
	int32_t request, status, length, push;
};

static bool game_alive(void)
{
	uint64_t head[5] = {0}; /* head[4]: the current menu; a newer one has its own helper */
	return find_eboot_pid() == PID && mdbg_copyout(PID, CTRL_ADDR, head, sizeof(head)) == 0 && head[0] == CTRL_MAGIC &&
	       head[4] == g_image;
}

static int cfg_read(char *text)
{
	FILE *f = fopen(CFG_FILE, "rb");
	if (!f) return -1;
	size_t n = fread(text, 1, CFG_TEXT - 1, f);
	fclose(f);
	text[n] = 0;
	return (int)n;
}

static bool file_write(const char *path, const char *temp, const void *text, int len)
{
	FILE *f = fopen(temp, "wb");
	if (!f) return false;
	bool ok = fwrite(text, 1, (size_t)len, f) == (size_t)len;
	ok = fclose(f) == 0 && ok;
	return ok && rename(temp, path) == 0;
}

static bool cfg_write(const char *text, int len)
{
	return file_write(CFG_FILE, CFG_TEMP, text, len);
}

/* Write, then read it back: a lost reply leaves the menu waiting. */
static bool game_put(uint64_t at, const void *data, int len)
{
	static uint8_t back[CARS_SIZE];
	if (len > (int)sizeof(back) || !game_alive()) return false;
	if (!dbg_connect()) return false;
	dbg_write(PID, at, data, len);
	close(g_sock);
	g_sock = -1;
	return mdbg_copyout(PID, at, back, (unsigned long)len) == 0 && memcmp(back, data, (size_t)len) == 0;
}

static void cfg_put(uint64_t at, int32_t v)
{
	if (!game_put(at, &v, sizeof(v))) LOG("settings helper: a reply did not reach the menu");
}

static void cars_serve(uint64_t mail)
{
	static uint8_t data[CARS_SIZE + 1];
	struct cfg_head head;
	if (mdbg_copyout(PID, mail, &head, sizeof(head)) != 0 || (head.request != 1 && head.request != 2)) return;
	int status = 3;
	if (head.request == 1) {
		if (head.length == CARS_SIZE && mdbg_copyout(PID, mail + 16, data, CARS_SIZE) == 0 &&
		    *(uint32_t *)data == CARS_MAGIC && file_write(CARS_FILE, CARS_FILE ".tmp", data, CARS_SIZE))
			status = 1;
	} else {
		FILE *f = fopen(CARS_FILE, "rb");
		size_t n = f ? fread(data, 1, sizeof(data), f) : 0;
		if (f) fclose(f);
		if (!f)
			status = 2;
		else if (n != CARS_SIZE || *(uint32_t *)data != CARS_MAGIC) {
			LOG("saved vehicles: the file is damaged, kept as saved.bin.bad");
			status = rename(CARS_FILE, CARS_FILE ".bad") == 0 ? 2 : 3;
		} else if (game_put(mail + 16, data, CARS_SIZE))
			status = 1;
	}
	cfg_put(mail, 0);
	cfg_put(mail + 4, status);
}

/* Small records of the menu that are kept as files: magic, 1, a count that goes up when it changed, "loaded", the rest. */
#define KEEP_MOST WEAR_SIZE
struct keep {
	const char *file, *what;
	uint32_t magic, size;
	uint64_t at;
	int32_t seen;
};
static bool keep_name(const struct keep *k, char *out, size_t size, const char *more)
{
	return snprintf(out, size, "%s%s", k->file, more) < (int)size;
}
static void keep_load(struct keep *k)
{
	static uint32_t data[KEEP_MOST / 4 + 1];
	char bad[128];
	FILE *f = fopen(k->file, "rb");
	size_t n = f ? fread(data, 1, k->size + 4, f) : 0;
	if (f) fclose(f);
	k->seen = 0;
	if (n == k->size && data[0] == k->magic && data[1] == 1) {
		if (!game_put(k->at + 16, data + 4, (int)k->size - 16)) {
			char line[160];
			snprintf(line, sizeof(line), "%s: could not be put into the menu, the file stays as it is", k->what);
			LOG(line);
			k->seen = -1;
			return;
		}
	} else if (f && keep_name(k, bad, sizeof(bad), ".bad")) {
		char line[160];
		snprintf(line, sizeof(line), "%s: the file is damaged, kept as .bad", k->what);
		LOG(line);
		rename(k->file, bad);
	}
	cfg_put(k->at + 12, 1);
}
static void keep_serve(struct keep *k)
{
	static uint32_t data[KEEP_MOST / 4];
	char next[128];
	if (k->seen < 0 || mdbg_copyout(PID, k->at, data, k->size) != 0) return;
	int32_t now = (int32_t)data[2];
	if (data[0] != k->magic || now == k->seen) return;
	data[2] = data[3] = 0;
	if (keep_name(k, next, sizeof(next), ".tmp") && file_write(k->file, next, data, (int)k->size)) k->seen = now;
}

/* Two switches the menu keeps as files: the value of the switch is whether the file is there, or the opposite. */
struct flag {
	const char *file;
	bool there; /* the value while the file is there */
	uint64_t at;
	int32_t value;
};
static void flag_load(struct flag *f, int32_t in_menu)
{
	f->value = (access(f->file, F_OK) == 0) == f->there;
	if (f->value != in_menu) cfg_put(f->at, f->value);
}
static void flag_serve(struct flag *f)
{
	int32_t now;
	if (mdbg_copyout(PID, f->at, &now, sizeof(now)) != 0 || now == f->value || (now != 0 && now != 1)) return;
	f->value = now;
	if (now == f->there) {
		FILE *file = fopen(f->file, "wb");
		if (file) fclose(file);
	} else
		unlink(f->file);
}

/* The auto loader's place in the queue: a newer one knocks here, and this one then stops after the running game. */
static int g_lock = -1;
static void lock_serve(void)
{
	int other = g_lock >= 0 ? accept(g_lock, NULL, NULL) : -1;
	if (other < 0) return;
	close(other);
	close(g_lock);
	g_lock = -1;
}

/*
 * Malice Radio: songs from /data/malice/radio go into a ring in the menu slot that is not in use, two to
 * three seconds ahead of what is heard (MaliceMenu/src/radio.c plays it).
 */
#define RADIO_DIR "/data/malice/radio"
#define RADIO_LAST CFG_DIR "/radio-playlist"
#define RADIO_LEVELS CFG_DIR "/radio-loudness"
#define RADIO_HEARD CFG_DIR "/radio-heard"
#define RADIO_FRAMES 0x20000u /* 512 KiB; the plugins have the rest of the slot */
#define RADIO_STEP 24000
#define RADIO_STOP (CTRL_ADDR + 0x120)
struct radio_mail { /* the menu's RadioMail */
	uint64_t ring;
	uint32_t size, write;
	int32_t state, songs;
	uint32_t titles;
	int32_t lists;
	char title[64], list[32];
	int32_t at;
	uint32_t start; /* where the song written last begins */
	uint32_t read;
	int32_t want, shuffle;
	uint32_t next, previous, playlist;
	int32_t even, spare2;
};
static uint64_t g_ring; /* 0: no place for one */
static int g_ring_rest; /* ticks until the menu that was there is surely out of its code */

/* The playlist's name and number for the menu; it is remembered for the next time. */
static void radio_list(struct radio_mail *own, bool keep)
{
	const char *name = songs_list_name(songs_list());
	int n = (int)strlen(name);
	bool cut = n > 22;
	if (cut)
		for (n = 20; n > 0 && ((unsigned char)name[n] & 0xc0) == 0x80;) --n;
	for (int i = 0; i < n; ++i) own->list[i] = name[i] == '~' ? '-' : name[i] == '&' ? '+' : name[i] == '<' ? '(' : name[i] == '>' ? ')' : name[i];
	snprintf(own->list + n, sizeof(own->list) - (size_t)n, "%s", cut ? "..." : "");
	own->lists = songs_lists();
	own->at = songs_list() + 1;
	own->songs = songs_count();
	++own->titles;
	FILE *f = keep ? fopen(RADIO_LAST, "w") : NULL;
	if (f) {
		fputs(name, f);
		fclose(f);
	}
}

static void radio_serve(uint64_t mail)
{
	static struct radio_mail m, own;
	static bool on, song, shuffle;
	static uint32_t next, previous, playlist, title_at;
	static char title[64];
	static bool title_due, heard_due;
	static int place, rest;
	static int16_t pcm[RADIO_STEP * 2];
	uint32_t stop = 0;
	if (!g_ring) return;
	if (g_ring_rest > 0) {
		--g_ring_rest;
		on = song = false;
		return;
	}
	if (mdbg_copyout(PID, mail, &m, sizeof(m)) != 0 || mdbg_copyout(PID, RADIO_STOP, &stop, 4) != 0 || stop) return;
	if (!m.want && !on) return;
	bool tell = false;
	if (!m.want || !on) {
		song_close();
		song = title_due = heard_due = false;
		on = m.want != 0;
		memset(&own, 0, sizeof(own));
		own.titles = m.titles + 1;
		own.write = m.read;
		if (on) {
			own.ring = g_ring;
			own.size = RADIO_FRAMES;
			own.state = 1;
			songs_scan(RADIO_DIR);
			songs_levels(RADIO_LEVELS);
			songs_heard(RADIO_HEARD);
			char last[64] = "";
			FILE *f = fopen(RADIO_LAST, "r");
			if (f) {
				last[fread(last, 1, sizeof(last) - 1, f)] = 0;
				fclose(f);
			}
			for (int i = 0; i < songs_lists(); ++i)
				if (!strcmp(last, songs_list_name(i))) songs_pick(i);
			shuffle = m.shuffle;
			songs_order(shuffle, true);
			radio_list(&own, false);
			playlist = m.playlist;
			place = 0;
			next = m.next;
			previous = m.previous;
			rest = 0;
		}
		tell = true;
	}
	songs_even(m.even != 0);
	int move = (int)(m.next - next) - (int)(m.previous - previous);
	next = m.next;
	previous = m.previous;
	if (on && shuffle != (m.shuffle != 0)) {
		shuffle = m.shuffle != 0;
		songs_order(shuffle, true);
		place = -1; /* the song goes on, the new order starts after it */
	}
	if (on && !own.songs && ++rest % 40 == 0 && songs_scan(RADIO_DIR) > 0) {
		songs_order(shuffle, true);
		radio_list(&own, false);
		tell = true;
	}
	if (on && playlist != m.playlist && songs_lists() > 0) {
		songs_pick((int)((unsigned)songs_list() + (m.playlist - playlist)) % songs_lists());
		playlist = m.playlist;
		songs_order(shuffle, true);
		radio_list(&own, true);
		song_close();
		song = title_due = heard_due = false;
		place = 0;
		move = 0;
		own.write = m.read + 4800;
		tell = true;
	}
	if (move && own.songs) {
		song_close();
		song = title_due = heard_due = false;
		/* place is the song being heard, or the one read ahead: the list goes on from there */
		place = ((place + move) % own.songs + own.songs) % own.songs;
		own.write = m.read + 4800;
	}
	if ((int32_t)(own.write - m.read) < 0) own.write = m.read;
	if (heard_due && !title_due && song && (int32_t)(m.read - title_at) >= 48000 * 5) {
		heard_due = false;
		song_heard();
	}
	bool room = on && own.songs && RADIO_FRAMES - (own.write - m.read) >= RADIO_STEP * 2;
	if (title_due && (int32_t)(m.read - title_at) >= 0) {
		memcpy(own.title, title, sizeof(title));
		++own.titles;
		title_due = false;
		tell = true;
	}
	if (!tell && !move && !room) return;
	if (!dbg_connect()) return;
	if (tell || move) dbg_write(PID, mail, &own, (int)offsetof(struct radio_mail, read));
	int bad = 0;
	for (int step = 0; step < 6 && room && RADIO_FRAMES - (own.write - m.read) >= RADIO_STEP + 4800 && bad < own.songs; ++step) {
		if (!song) {
			if (title_due) break; /* one title at a time: very short songs wait */
			if (!song_open(place, title)) {
				++bad;
				place = (place + 1) % own.songs;
				continue;
			}
			song = title_due = heard_due = true;
			title_at = own.write;
			own.start = own.write;
			dbg_write(PID, mail + offsetof(struct radio_mail, start), &own.start, 4);
		}
		int n = song_read(pcm, RADIO_STEP);
		if (n < RADIO_STEP) {
			song_close();
			song = false;
			if (++place >= own.songs) { /* through the list: look what is there now */
				songs_scan(RADIO_DIR);
				songs_order(shuffle, true);
				own.songs = songs_count();
				place = 0;
				if (!own.songs) room = false;
			}
		}
		uint32_t at = own.write & (RADIO_FRAMES - 1), first = RADIO_FRAMES - at < (uint32_t)n ? RADIO_FRAMES - at : (uint32_t)n;
		if (first) dbg_write(PID, g_ring + at * 4ull, pcm, (int)first * 4);
		if ((uint32_t)n > first) dbg_write(PID, g_ring, pcm + first * 2, (int)((uint32_t)n - first) * 4);
		own.write += (uint32_t)n;
		dbg_write(PID, mail + offsetof(struct radio_mail, write), &own.write, 4);
	}
	close(g_sock);
	g_sock = -1;
	if (bad && bad >= own.songs) {
		LOG("radio: none of the songs could be read");
		own.songs = 0;
	}
}

/* An ELF as it has to look at `image`: file contents of its PT_LOADs, relative relocations applied.  Only for the two
   files built with this loader. */
static uint32_t elf_size(const uint8_t *elf)
{
	const Elf64_Ehdr *eh = (const Elf64_Ehdr *)elf;
	const Elf64_Phdr *ph = (const Elf64_Phdr *)(elf + eh->e_phoff);
	uint64_t end = 0;
	for (uint64_t i = 0; i < eh->e_phnum; ++i)
		if (ph[i].p_type == PT_LOAD && ph[i].p_vaddr + ph[i].p_memsz > end) end = ph[i].p_vaddr + ph[i].p_memsz;
	return ((uint32_t)end + 0x3fff) & ~0x3fffu;
}
static void elf_place(const uint8_t *elf, uint64_t image, uint8_t *local)
{
	const Elf64_Ehdr *eh = (const Elf64_Ehdr *)elf;
	const Elf64_Phdr *ph = (const Elf64_Phdr *)(elf + eh->e_phoff);
	for (uint64_t i = 0; i < eh->e_phnum; ++i)
		if (ph[i].p_type == PT_LOAD) memcpy(local + ph[i].p_vaddr, elf + ph[i].p_offset, ph[i].p_filesz);
	const Elf64_Shdr *sh = (const Elf64_Shdr *)(elf + eh->e_shoff);
	for (uint64_t i = 0; i < eh->e_shnum; ++i) {
		if (sh[i].sh_type == 19 /* SHT_RELR: the packed form; the addend is already in place */) {
			uint64_t at = 0;
			for (uint64_t off = sh[i].sh_offset; off < sh[i].sh_offset + sh[i].sh_size; off += 8) {
				uint64_t e = *(const uint64_t *)(elf + off);
				if (!(e & 1)) {
					*(uint64_t *)(local + e) += image;
					at = e + 8;
				} else {
					for (int b = 0; b < 63; ++b)
						if (e >> (b + 1) & 1) *(uint64_t *)(local + at + b * 8) += image;
					at += 63 * 8;
				}
			}
			continue;
		}
		if (sh[i].sh_type != SHT_RELA) continue;
		for (uint64_t off = sh[i].sh_offset; off < sh[i].sh_offset + sh[i].sh_size; off += sizeof(Elf64_Rela)) {
			const Elf64_Rela *r = (const Elf64_Rela *)(elf + off);
			if (ELF64_R_TYPE(r->r_info) == R_X86_64_RELATIVE) *(uint64_t *)(local + r->r_offset) = image + r->r_addend;
		}
	}
}

/* One of the two places: the image, with the scratch area at the end.  From the system's memory where that is given
   (8 MB for both, seen 2027-01-01).  The game's own has only a few MB to spare: do NOT enlarge SLOT_GAME, 2 * 0x300000
   was refused (2026-12-26). */
#define SLOT_GAME 0x190000ull
#define SLOT_SYSTEM 0x400000ull
static uint64_t g_slot = SLOT_GAME; /* what this game has */
#include "plugins.inc"

static void cfg_helper(uint64_t mail, uint64_t cars, uint64_t marks)
{
	static char text[CFG_TEXT];
	static const char on[] = "\"loadOnStart\": true";
	const uint64_t at_request = mail, at_status = mail + 4, at_push = mail + 12, at_text = mail + 16;
	/* The menu's folder under its earlier name: settings and saved vehicles move along. */
	if (access("/data/malice", F_OK) != 0 && access("/data/leonida", F_OK) == 0)
		LOG(rename("/data/leonida", "/data/malice") == 0 ? "settings folder moved to /data/malice" : "settings folder NOT moved: still in /data/leonida");
	mkdir("/data/malice", 0777);
	mkdir(CFG_DIR, 0777);
	mkdir(CARS_DIR, 0777);
	mkdir(RADIO_DIR, 0777);
	plugins_begin();
	struct flag intro = {INTRO_OFF, false, g_image + MENU_SYM_g_introOn, 0}, skip = {SKIP_LOGOS, true, g_image + MENU_SYM_g_skipLogos, 0};
	flag_load(&intro, 1);
	flag_load(&skip, 0);
	struct keep favorites = {MARKS_FILE, "favorites", MARKS_MAGIC, MARKS_SIZE, marks, 0};
	struct keep replay = {REPLAY_FILE, "mission replay", REPLAY_MAGIC, REPLAY_SIZE, g_image + MENU_SYM_g_replay, 0};
	keep_load(&favorites);
	keep_load(&replay);
	struct keep wear = {WEAR_FILE, "appearances", WEAR_MAGIC, WEAR_SIZE, g_image + MENU_SYM_g_wear, 0};
	keep_load(&wear);
	struct keep own = {OWN_FILE, "own look", OWN_MAGIC, OWN_SIZE, g_image + MENU_SYM_g_own, 0};
	keep_load(&own);
	struct flag keys = {KEYS_ON, true, g_image + MENU_SYM_g_kmOn, 0};
	flag_load(&keys, 0);
	keyboard_start(PID, g_image + MENU_SYM_g_kmMail, LOG);
	int state = 0; /* 1 load at start is due, 2 loaded: remove the mark after a minute */
	char *flag = cfg_read(text) > 0 ? strstr(text, on) : NULL;
	if (flag && access(CFG_MARK, F_OK) == 0) {
		/* The game closed within a minute of the last start-up load: do not do that again. */
		memcpy(flag, "\"loadOnStart\":false", sizeof(on) - 1);
		cfg_write(text, (int)strlen(text));
		unlink(CFG_MARK);
		LOG("saved settings not loaded: the game closed right after loading them last time");
		sleep(10);
		if (!game_alive()) {
			keyboard_stop();
			return;
		}
		cfg_put(at_push, 2);
	} else if (flag)
		state = 1;
	for (unsigned tick = 0;; ++tick) {
		usleep(250000);
		if (!game_alive()) break;
		flag_serve(&intro);
		flag_serve(&skip);
		flag_serve(&keys);
		keyboard_want(keys.value == 1);
		lock_serve();
		if (state == 1 && tick >= 40) {
			FILE *f = fopen(CFG_MARK, "wb");
			if (f) fclose(f);
			int n = f ? cfg_read(text) : -1;
			if (n > 0 && game_put(at_text, text, n + 1)) cfg_put(at_push, 1);
			state = 2;
		} else if (state == 2 && tick >= 280) {
			unlink(CFG_MARK);
			state = 0;
		}
		cars_serve(cars);
		keep_serve(&favorites);
		keep_serve(&replay);
		keep_serve(&wear);
		keep_serve(&own);
		radio_serve(g_image + MENU_SYM_g_radio);
		/* a plugin of several files asks for one after the other: stay with it for a moment, the radio needs its turn too */
		for (int quiet = plugins_serve(g_image + MENU_SYM_g_plugins) ? 0 : 5, i = 0; quiet < 5 && i < 30; ++i) {
			usleep(30000);
			quiet = plugins_serve(g_image + MENU_SYM_g_plugins) ? 0 : quiet + 1;
		}
		struct cfg_head head;
		if (mdbg_copyout(PID, mail, &head, sizeof(head)) != 0) continue;
		if (head.request != 1 && head.request != 2) continue;
		int status = 3;
		if (head.request == 1) {
			if (head.length > 0 && head.length < CFG_TEXT &&
			    mdbg_copyout(PID, at_text, text, (unsigned long)head.length) == 0 && cfg_write(text, head.length))
				status = 1;
		} else {
			int n = cfg_read(text);
			if (n <= 0)
				status = 2;
			else if (game_put(at_text, text, n + 1))
				status = 1;
		}
		cfg_put(at_request, 0);
		cfg_put(at_status, status);
	}
	keyboard_stop();
}

/*
 * Replacing a running menu.  The new image is complete in the other slot before the old menu is
 * asked to stop, the old image stays until the swap after this one (a hook may still be on its way through it),
 * and the switch itself is three 8-byte pointer writes: no game code is changed a second time.
 */
#define MENU_CAN_UNLOAD 1u
#define MENU_SCRIPT_DONE 2u
#define MENU_SCREEN_DONE 4u
static uint32_t menu_state(void)
{
	return (uint32_t)(rd64(CTRL_ADDR + 8) >> 32);
}
static void menu_stop(uint32_t v)
{
	dbg_write(PID, CTRL_ADDR + 8, &v, sizeof(v));
}
static bool in_image(uint64_t p, uint64_t image, uint64_t size)
{
	return image && p >= image && p < image + size;
}
/*
 * What stands in GAME_SCRIPT_SLOT: the menu first, then the game's own function, with its two arguments as they were.
 * +0x40 holds the menu's script_hook, +0x48 the original.
 */
static const uint8_t script_stub[0x18] = {
	0x57,                               /* push rdi */
	0x56,                               /* push rsi */
	0x48, 0x83, 0xec, 0x08,             /* sub rsp, 8 (aligned for the call) */
	0xff, 0x15, 0x34, 0x00, 0x00, 0x00, /* call [T+0x40] */
	0x48, 0x83, 0xc4, 0x08,             /* add rsp, 8 */
	0x5e,                               /* pop rsi */
	0x5f,                               /* pop rdi */
	0xff, 0x25, 0x30, 0x00, 0x00, 0x00, /* jmp [T+0x48] */
};

/* The trampoline the first install put in, recognised by its code: in the script slot, or (menus before 0.8) behind
 * PLAYER_PED_ID. */
static uint64_t find_trampoline(void)
{
	uint8_t there[sizeof(script_stub)];
	uint64_t slot = rd64(GAME(GAME_SCRIPT_SLOT));
	if (slot && slot != GAME(GAME_SCRIPT_ORIG) && mdbg_copyout(PID, (intptr_t)slot, there, sizeof(there)) == 0 &&
	    !memcmp(there, script_stub, sizeof(there)))
		return slot;
	if (g_locked) return 0;
	static const uint8_t want[9] = {0x57, 0xff, 0x15, 0x39, 0x00, 0x00, 0x00, 0x5f, 0xe9};
	uint8_t code[0x40] = {0}, stub[9];
	dbg_read(PID, GAME(GAME_PLAYER_PED_ID), code, sizeof(code));
	for (int i = 0; i <= 0x3a; ++i) {
		if (code[i] != 0xe8) continue;
		int32_t rel;
		memcpy(&rel, code + i + 1, sizeof(rel));
		uint64_t at = GAME(GAME_PLAYER_PED_ID) + (uint64_t)(i + 5) + (uint64_t)(int64_t)rel;
		memset(stub, 0, sizeof(stub));
		dbg_read(PID, at, stub, sizeof(stub));
		if (!memcmp(stub, want, sizeof(want))) return at;
	}
	return 0;
}
/*
 * Every allocation makes ps5debug borrow one of the game's threads, and once (2026-12-27) that went
 * wrong: the answer was 0x229 and the game died.  So ask for as little as possible - one block with
 * two slots, used in turn by successive menus - and believe no answer before it has been tried.
 */
#define GAME_CLOCK_SECOND 0x0dc08a38ul
#define GAME_TIMER 0x0e684f60ul /* milliseconds played; runs on where a mission holds the clock (the prologue: 7:30:00) */
#define GAME_PAUSED 0x0ad0e3dcul
static bool usable(uint64_t at, uint64_t size)
{
	if (!at || (at & 0x3fff) || at >= 0x800000000000ull) return false;
	const uint64_t mark = 0x4c454f4e49444121ull;
	for (int i = 0; i < 2; ++i) {
		uint64_t p = i ? at + size - 8 : at;
		put64(p, mark);
		if (rd64(p) != mark) return false;
		put64(p, 0);
	}
	return true;
}
/* Does the game run?  Clock and timer stand still in the pause menu. */
static bool game_moves(void)
{
	uint32_t first = 0, now = 0;
	dbg_read(PID, GAME(GAME_CLOCK_SECOND), &first, sizeof(first));
	for (int i = 0; i < 20; ++i) {
		usleep(100000);
		dbg_read(PID, GAME(GAME_CLOCK_SECOND), &now, sizeof(now));
		if (now != first) return true;
	}
	uint32_t paused = 1;
	dbg_read(PID, GAME(GAME_PAUSED), &paused, sizeof(paused));
	if (paused & 0xffff) return false;
	dbg_read(PID, GAME(GAME_TIMER), &first, sizeof(first));
	usleep(300000);
	dbg_read(PID, GAME(GAME_TIMER), &now, sizeof(now));
	return now != first;
}
static bool menu_unload(void)
{
	menu_stop(1);
	for (int i = 0; i < 200 && !(menu_state() & MENU_SCRIPT_DONE); ++i) usleep(100000);
	if (!(menu_state() & MENU_SCRIPT_DONE)) {
		menu_stop(0); /* carries on, unless it finished in this very moment */
		usleep(300000);
		if (!(menu_state() & MENU_SCRIPT_DONE)) return false;
		menu_stop(1);
	}
	for (int i = 0; i < 30 && !(menu_state() & MENU_SCREEN_DONE); ++i) usleep(100000);
	if (!(menu_state() & MENU_SCREEN_DONE)) LOG("replace: the old menu's (hidden) drawings could not be removed");
	menu_stop(2);
	usleep(500000); /* nothing of the old menu reads the control page after this */
	return true;
}
/* Should a hook of the old menu still be in the game's code, take it out: its memory is about to be used again. */
static void unhook_old(uint64_t image, uint64_t size)
{
	int found = 0;
	for (unsigned i = 0; i < sizeof(visual_sites) / sizeof(visual_sites[0]); ++i) {
		const VisualSite *site = &visual_sites[i];
		uint8_t now[9] = {0};
		int32_t rel;
		if (site->to[1] != HOOK || (site->to[0] != 0xe8 && site->to[0] != 0xe9)) continue;
		dbg_read(PID, GAME(site->offset), now, site->size);
		if (now[0] != site->to[0]) continue;
		memcpy(&rel, now + 1, sizeof(rel));
		if (!in_image(GAME(site->offset) + 5 + (uint64_t)(int64_t)rel, image, size)) continue;
		dbg_write(PID, GAME(site->offset), site->from, site->size);
		++found;
	}
	if (found) {
		char msg[96];
		snprintf(msg, sizeof(msg), "replace: %d hooks of the old menu were still in, taken out", found);
		LOG(msg);
		usleep(300000);
	}
}

static bool peek(uint64_t at, void *out, unsigned long len)
{
	return mdbg_copyout(PID, at, out, len) == 0;
}

__attribute__((unused)) static uint64_t kernel_image_base(int pid)
{
	uint32_t handle = 0;
	intptr_t base = kernel_dynlib_handle(pid, "eboot.bin", &handle) == 0 ? kernel_dynlib_mapbase_addr(pid, handle) : 0;
	return base > 0 ? (uint64_t)base : 0;
}

/*
 * A copy from the store has its code locked on firmware 14: it runs, but reads as nothing but zeros, and
 * must not be written.  The menu goes in through data alone then, and the options that change code stay off.
 * The file is for trying that on a console whose copy is open.
 */
#define LOCKED_TEST "/data/malice/locked_test"
static bool code_locked(void)
{
	static const uint32_t place[3] = {GAME_PLAYER_PED_ID, GAME_NATIVE_LOCK, GAME_SCRIPT_ORIG};
	if (access(LOCKED_TEST, F_OK) == 0) {
		LOG("the game's code is left alone (test)");
		return true;
	}
	for (int i = 0; i < 3; ++i) {
		uint8_t code[16] = {0};
		if (!peek(GAME(place[i]), code, sizeof(code))) continue;
		for (unsigned b = 0; b < sizeof(code); ++b)
			if (code[b]) return false;
	}
	LOG("the game's code is locked (a copy from the store): options that change it are off");
	return true;
}

/* The pointers of 01.003.001, found in its data.  Good for every copy; in place soon after the start. */
static bool data_known(void)
{
	uint64_t acquire = 0, script = 0;
	return peek(GAME(GAME_ONACQUIRE_SLOT), &acquire, 8) && acquire == GAME(GAME_ONACQUIRE_ORIG) &&
	       peek(GAME(GAME_SCRIPT_SLOT), &script, 8) && script == GAME(GAME_SCRIPT_ORIG);
}

/* Is this the game the menu was made for?  Its places in the game's code are compared.  Another tool may have changed
 * a few of them, another version has nearly all of them different. */
static bool right_game(void)
{
	unsigned same = 0, all = 0;
	if (g_locked) {
		if (data_known()) return true;
		LOG("stopped: not GTA VI 01.003.001 (its data is different), nothing was changed");
		return false;
	}
	for (uint32_t i = 0; i < VISUAL_SITE_COUNT; ++i) {
		uint8_t now[9];
		if (visual_sites[i].size < 4) continue;
		++all;
		same += peek(GAME(visual_sites[i].offset), now, visual_sites[i].size) && !memcmp(now, visual_sites[i].from, visual_sites[i].size);
	}
	if (same * 4 >= all * 3) return true;
	char msg[128];
	/* A copy with more patches than that, seen on 14.42 (issue 1): its data tells the version.  visual.c looks at every
	 * place again before it changes it, so the options on patched places just do not switch on. */
	if (data_known()) {
		snprintf(msg, sizeof(msg), "another mod changed this game: %u of %u places are as expected, some options will not switch on", same, all);
		LOG(msg);
		return true;
	}
	snprintf(msg, sizeof(msg), "stopped: not GTA VI 01.003.001 (%u of %u places match), nothing was changed", same, all);
	LOG(msg);
	return false;
}

#include "memory.inc"

// 0x8820
static bool g_radio_stopped;
static int inject_menu(void)
{
	char msg[0x100];

	PID = find_eboot_pid();
	if (PID < 0) {
		LOG("game not running");
		return 1;
	}

	if (!dbg_connect()) {
		LOG("ps5debug not reachable on 744 - load ps5debug first");
		return 2;
	}
	g_game_base = dbg_image_base(PID);
	if (!g_game_base) {
		LOG("could not read the game's memory map - cannot locate the image base");
		return 6;
	}
	snprintf(msg, sizeof(msg), "pid %d, ps5debug ok, game base 0x%lx", PID, g_game_base);
	LOG(msg);

	g_locked = code_locked();
	uint64_t old_image = 0, old_size = 0, old_tramp = 0;
	if (rd64(CTRL_ADDR) == CTRL_MAGIC) {
#ifdef REPLACE_HELPER /* development: swap the helper of a running menu; the value is the old one's pid */
		uint64_t image = rd64(CTRL_ADDR + 0x20);
		close(g_sock);
		signal(SIGPIPE, SIG_IGN);
		signal(SIGHUP, SIG_IGN);
		if (REPLACE_HELPER > 0) kill(REPLACE_HELPER, SIGKILL);
		LOG("settings helper replaced");
		g_image = image;
		cfg_helper(image + MENU_SYM_g_cfg, image + MENU_SYM_g_cars, image + MENU_SYM_g_marks);
		return 0;
#endif
		old_image = rd64(CTRL_ADDR + 0x20);
		old_size = rd64(CTRL_ADDR + 0x28);
		old_tramp = find_trampoline();
		bool ours = old_tramp && in_image(rd64(old_tramp + 0x40), old_image, old_size) &&
		            in_image(rd64(GAME(GAME_PAD_CALLBACK_SLOT)), old_image, old_size) &&
		            in_image(rd64(GAME(GAME_ONACQUIRE_SLOT)), old_image, old_size);
		if (!(menu_state() & MENU_CAN_UNLOAD) || !ours) {
			LOG("menu already loaded and cannot be replaced - restart the game");
			return 0;
		}
		LOG("a menu is running: replacing it");
	}

	if (!old_image && !right_game()) return 10;

	intptr_t fn_usleep = resolve("1jfXLRVzisc");          /* sceKernelUsleep */
	intptr_t fn_gettimeofday = resolve("ejekcaNQNq0");    /* sceKernelGettimeofday */
	intptr_t fn_utc_to_local = resolve("-o5uEDpN+oY");    /* sceKernelConvertUtcToLocaltime */

	/* Image size = highest PT_LOAD end, rounded up to 16 KiB. */
	const Elf64_Ehdr *eh = (const Elf64_Ehdr *)menu_elf_start;
	const Elf64_Phdr *ph = (const Elf64_Phdr *)(menu_elf_start + eh->e_phoff);
	uint64_t end = 0;
	for (uint64_t i = 0; i < eh->e_phnum; ++i)
		if (ph[i].p_type == PT_LOAD && ph[i].p_vaddr + ph[i].p_memsz > end) end = ph[i].p_vaddr + ph[i].p_memsz;
	uint32_t image_size = ((uint32_t)end + 0x3fff) & ~0x3fffu;

	uint32_t span = image_size + EXT_SIZE;
	uint64_t slot = SLOT_GAME;
	if (span > SLOT_SYSTEM) {
		LOG("stopped: this menu is too big for the memory the game can spare, nothing was changed");
		return 7;
	}
	uint64_t reserve = old_image ? rd64(CTRL_ADDR + 0x110) : 0, reserve_size = old_image ? rd64(CTRL_ADDR + 0x118) : 0;
	/* A menu that freezes the time stops the clock as well, so a replace only relies on menu_unload. */
	if (!old_image && !game_moves()) {
		LOG("stopped: the game is not running (paused or frozen), nothing was changed");
		return 9;
	}

	/* The slot the running menu is not in; its last user was unhooked a whole menu ago. */
	uint64_t image = 0;
	struct memory_mail mail = {0};
	if (old_image && reserve_size == 2 * SLOT_SYSTEM) slot = SLOT_SYSTEM;
	if (reserve && reserve_size == 2 * slot && span <= slot && (old_image == reserve || old_image == reserve + slot)) {
		g_slot = slot;
		image = old_image == reserve ? reserve + slot : reserve;
	} else if (old_image) {
		/* The game has no memory to spare for a second one. */
		LOG("replace cancelled: this menu does not fit the place reserved at the start, the old one keeps running - restart the game for the new one");
		return 7;
	} else {
		reserve_size = 2 * slot;
		/* The second is the trampoline: a rel32 inside PLAYER_PED_ID reaches it, so it has to land within +-2 GiB
		   of the game image, a little above it.  So does the menu itself: the changed places in the game's code jump
		   into it (visual.c).  Without a place asked for it lands 6 to 8 GiB away, and FOV, radio, prone and the rest
		   of the hooks switch themselves off again (2026-12-27). */
		mail.block[0].hint = (g_game_base + 0x10100000ull) & ~0x3fffull;
		mail.block[0].size = reserve_size; /* the game's, if the system gives none */
		mail.block[1].hint = (g_game_base + 0x10000000ull) & ~0x3fffull;
		mail.block[1].size = 0x4000;
		mail.block[2].hint = CTRL_ADDR;
		mail.block[2].size = CTRL_PAGE_SIZE;
		/* The menu's two places come from the system's memory (there are only a few MB of the game's to spare); the
		   game's own stays the way back, for a menu that fits there. */
		mail.fn_system = (uint64_t)resolve("kc+LEEIYakc");
		mail.system_size = 2 * SLOT_SYSTEM;
		mail.system_got = (g_game_base + 0x14000000ull) & ~0x3fffull;
		mail.system_result = ~0ull;
		int refused = ask_memory(&mail);
		if (refused) return refused;
		if (!mail.system_result)
			slot = SLOT_SYSTEM;
		else
			snprintf(msg, sizeof(msg), "no system memory (0x%lx): the game's is used", mail.system_result), LOG(msg);
		reserve_size = 2 * slot;
		if (span > slot) {
			LOG("stopped: this menu is too big for the game's own memory, menu not connected - restart the game");
			return 7;
		}
		image = reserve = mail.block[0].got;
		if (!usable(reserve, reserve_size)) {
			snprintf(msg, sizeof(msg), "stopped: bad memory 0x%lx, menu not connected - restart the game", reserve);
			LOG(msg);
			return 3;
		}
	}
	g_slot = slot;
	uint64_t ext = image + slot - EXT_SIZE;

	uint64_t tramp = old_tramp;
	if (!tramp) {
		tramp = mail.block[1].got;
		if (!usable(tramp, 0x4000)) {
			snprintf(msg, sizeof(msg), "stopped: bad trampoline 0x%lx, menu not connected - restart the game", tramp);
			LOG(msg);
			return 3;
		}
	}
	uint64_t ctrl = old_image ? CTRL_ADDR : mail.block[2].got;

	snprintf(msg, sizeof(msg), "IMAGE 0x%lx T 0x%lx ext 0x%lx ctrl 0x%lx", image, tramp, ext, ctrl);
	LOG(msg);
	int64_t far = (int64_t)(image + slot - g_game_base);
	if (far > 0x7fff0000ll || (int64_t)(image - g_game_base) < -0x70000000ll)
		LOG("the menu is too far from the game's code: FOV, radio, prone and other options will not switch on");
	if (ctrl != CTRL_ADDR) {
		LOG("control page did not land at 0x9200000000 - cannot continue");
		return 4;
	}
	if (!old_image && (!usable(ctrl, CTRL_PAGE_SIZE) || !game_moves())) {
		LOG("stopped: the game did not survive the memory requests, menu not connected - restart the game");
		return 3;
	}

	/* The game's own request gives memory without code in it: this opens it, and the menu can't run without. */
	bool opened = false;
	for (int tries = 0; tries < 5 && !opened; ++tries) {
		if (tries) usleep(100000);
		opened = dbg_protect(PID, image, (uint32_t)slot) && dbg_protect(PID, tramp, 0x4000);
	}
	if (!opened) {
		LOG(old_image ? "replace cancelled: the memory could not be opened for the new menu, the old one keeps running"
		              : "stopped: the memory could not be opened for the menu, menu not connected - restart the game");
		return old_image ? 7 : 3;
	}

	/* Unlock the eboot text pages holding the menu's post-effect toggle sites (visual_sites.h), one
	   16 KiB protect per distinct page.  The menu writes them only when visual_magic below is set. */
	uint32_t visual_pages = 0, visual_failed = 0;
	for (uint32_t i = 0; i < VISUAL_SITE_COUNT && !g_locked; ++i) {
		uint64_t page = GAME(visual_sites[i].offset) & ~(uint64_t)(VISUAL_PAGE_SIZE - 1);
		bool seen = false;
		for (uint32_t j = 0; j < i && !seen; ++j)
			seen = (GAME(visual_sites[j].offset) & ~(uint64_t)(VISUAL_PAGE_SIZE - 1)) == page;
		if (seen) continue;
		++visual_pages;
		/* Seen once on 2026-12-26: a request refused for a page that was writable already. */
		bool open = false;
		for (int tries = 0; tries < 5 && !open; ++tries) {
			if (tries) usleep(100000);
			open = dbg_protect(PID, page, VISUAL_PAGE_SIZE);
		}
		if (!open) ++visual_failed;
	}
	static const uint32_t table[2] = {SLOT_RENDER, SLOT_LEAVE};
	for (int i = 0; i < 2 && !g_locked; ++i) { /* visual_pages stays 0 then, and with it visual_magic */
		bool open = false;
		for (int tries = 0; tries < 5 && !open; ++tries) {
			if (tries) usleep(100000);
			open = dbg_protect(PID, GAME(table[i]) & ~(uint64_t)(VISUAL_PAGE_SIZE - 1), VISUAL_PAGE_SIZE);
		}
		++visual_pages;
		visual_failed += !open;
	}
	if (visual_failed) {
		snprintf(msg, sizeof(msg), "visual pages: %u of %u refused, picture options are off", visual_failed, visual_pages);
		LOG(msg);
	} else
		LOG(g_locked ? "visual pages left alone" : "visual pages unlocked");

	uint8_t *local = calloc(1, image_size);
	elf_place(menu_elf_start, image, local);
	if (old_image) { /* the old menu's radio plays from the slot this one goes to */
		uint32_t one = 1;
		dbg_write(PID, RADIO_STOP, &one, sizeof(one));
		g_radio_stopped = true;
		usleep(800000);
	}
	dbg_write(PID, image, local, image_size);
	free(local);
	static const uint8_t blank[EXT_SIZE]; /* a slot may have been used before */
	dbg_write(PID, ext, blank, sizeof(blank));

	uint64_t hud = find_hud();
	snprintf(msg, sizeof(msg), "hud 0x%lx", hud);
	LOG(msg);
	if (old_image && !hud) {
		LOG("replace cancelled: the screen was not found (not in the world?), the old menu keeps running");
		return 6;
	}

	uint64_t orig_pad = old_image ? rd64(CTRL_ADDR + 0x30) : rd64(GAME(GAME_PAD_CALLBACK_SLOT));
	if (old_image) {
		uint8_t sent[0x40], back[0x40] = {0}; /* the new image must really be there first */
		dbg_read(PID, image + MENU_SYM_script_hook, back, sizeof(back));
		memcpy(sent, menu_elf_start + ph[0].p_offset + (MENU_SYM_script_hook - ph[0].p_vaddr), sizeof(sent));
		if (memcmp(sent, back, sizeof(sent)) || !orig_pad || in_image(orig_pad, old_image, old_size)) {
			LOG("replace cancelled: the new menu did not arrive, the old one keeps running");
			return 7;
		}
		if (!menu_unload()) {
			LOG("replace cancelled: the old menu did not stop (is the game paused?), it keeps running");
			return 8;
		}
		if (!g_locked) unhook_old(old_image, old_size);
		static const uint8_t zero[CTRL_PAGE_SIZE];
		dbg_write(PID, CTRL_ADDR, zero, sizeof(zero));
		unlink(CFG_MARK);
	}

	put64(CTRL_ADDR + 0x800, ext);

	struct control_init cb;
	memset(&cb, 0, sizeof(cb));
	cb.magic = CTRL_MAGIC;
	cb.game_base = g_game_base;
	cb.usleep = fn_usleep;
	cb.image = image;
	cb.image_size = image_size;
	cb.orig_pad_cb = orig_pad;
	cb.orig_acquire = GAME(GAME_ONACQUIRE_ORIG);
	cb.hud = hud;
	cb.reserve = reserve;
	cb.reserve_size = reserve_size;
	cb.visual_magic = g_locked ? MALICE_VISUAL_LOCKED : visual_pages && !visual_failed ? MALICE_VISUAL_MAGIC : 0;
	dbg_write(PID, CTRL_ADDR, &cb, sizeof(cb));

	/* Menu globals the menu cannot resolve itself.  These are written before any hook is
	   installed below, so the menu never runs with them unset. */
	/* The randomised image base every GAME_/NATIVE_ macro in the menu adds.  menu_entry would
	   also copy it out of the control block, but this loader installs the hooks directly and
	   never runs menu_entry, so without this store the menu would resolve every game address
	   as 0 + vaddr. */
	put64(image + MENU_SYM_g_game_base, g_game_base);
	put64(image + MENU_SYM_g_orig, cb.orig_pad_cb);
	put64(image + MENU_SYM_g_args, CTRL_ADDR);
	put64(image + MENU_SYM_g_fnGettimeofday, fn_gettimeofday);
	/* The menu's own sound: the names in the order of intro_sound.c.  Any missing one just means no own sound. */
	{
		static const char *const out[] = {"JfEPXVxhFqA", "ekNvsT22rsY", "QOQtbeDqsT4", "s1--uE9mBFw"}; /* sceAudioOut: Init, Open, Output, Close */
		static const char *const threads[] = {"6UgtwV+0zb4", "nsYoNRywwNg", "-Wreprtu0Qs", "W0Hpm2X0uPE"}; /* scePthread: Create, AttrInit, AttrSetdetachstate, Setprio */
		uint32_t handle = 0;
		int missing = 0;
		bool found = kernel_dynlib_handle(PID, "libSceAudioOut.sprx", &handle) == 0;
		for (int i = 0; i < 8; ++i) {
			intptr_t fn = i >= 4 ? resolve(threads[i - 4]) : found ? kernel_dynlib_resolve(PID, handle, out[i]) : 0;
			put64(image + MENU_SYM_g_fnSound + i * 8, fn);
			if (!fn) missing |= 1 << i;
		}
		if (missing) LOG(found ? "own sound: some functions are missing" : "own sound: the game's sound library was not found");
	}
	put64(image + MENU_SYM_g_fnUtcToLocal, fn_utc_to_local);
	put64(image + MENU_SYM_g_acq_orig, GAME(GAME_ONACQUIRE_ORIG));

	/* Hook 1: pad callback. */
	put64(GAME(GAME_PAD_CALLBACK_SLOT), image + MENU_SYM_pad_hook);

	/* Hook 2: OnAcquire. */
	if (!old_image && rd64(GAME(GAME_ONACQUIRE_SLOT)) != GAME(GAME_ONACQUIRE_ORIG)) LOG("warn: OnAcquire slot mismatch");
	put64(GAME(GAME_ONACQUIRE_SLOT), image + MENU_SYM_acq_hook);

	/* The mouse on the map.  Without it the mouse goes to the stick there. */
	put64(image + MENU_SYM_g_mapOrig, GAME(GAME_MAP_ORIG));
	if (old_image || rd64(GAME(GAME_MAP_SLOT)) == GAME(GAME_MAP_ORIG)) put64(GAME(GAME_MAP_SLOT), image + MENU_SYM_map_hook);
	else LOG("warn: map slot mismatch");

	/* Hook 3: the script threads' own function.  The slot is only turned once all behind it is there for certain. */
	if (old_image) {
		put64(tramp + 0x40, image + MENU_SYM_script_hook); /* the game already goes there */
	} else {
		uint64_t target[2] = {image + MENU_SYM_script_hook, GAME(GAME_SCRIPT_ORIG)};
		if (rd64(GAME(GAME_SCRIPT_SLOT)) != target[1])
			LOG("warn: the script slot is not as expected, most options will do nothing");
		else if (!sure_write("script hook", tramp + 0x40, target, sizeof(target)) ||
		         !sure_write("script hook", tramp, script_stub, sizeof(script_stub)) ||
		         !sure_write("script hook", GAME(GAME_SCRIPT_SLOT), &tramp, sizeof(tramp)))
			LOG("warn: the script hook could not be written, most options will do nothing");
	}
	LOG(old_image ? "menu replaced: L3 + Square" : "menu installed: L3 + Square");
	g_image = image;
	g_ring = reserve_size == 2 * slot ? (image == reserve ? reserve + slot : reserve) : 0;
	g_ring_rest = old_image ? 60 : 0;
	close(g_sock);
	signal(SIGPIPE, SIG_IGN);
	signal(SIGHUP, SIG_IGN);
	cfg_helper(image + MENU_SYM_g_cfg, image + MENU_SYM_g_cars, image + MENU_SYM_g_marks);
	return 0;
}

static int inject(void)
{
	g_radio_stopped = false;
	int result = inject_menu();
	if (result && g_radio_stopped && g_sock >= 0) { /* the old menu stays, and may play on */
		uint32_t zero = 0;
		dbg_write(PID, RADIO_STOP, &zero, sizeof(zero));
	}
	return result;
}

#ifndef AUTO_START
int main(void)
{
	return inject();
}
#else
/*
 * MaliceAutoLoader: sent once, before the game is started.  Every time GTA VI starts it
 * waits until the player really is in the world, and then does what MaliceLoader does.
 */
#define WORLD_STEADY 32 /* quarter seconds the world has to run on: the game still cleans up after loading, and one start
                           * in 11 crashed in that very job seconds after the menu went in (2026-12-27) */
#define LOCK_PORT 7447
#define GAME_LOCAL_PED 0x0dbf8000ul /* the menu's GAME_LOCAL_PED_POINTER */

typedef struct {
	char useless[45];
	char message[3075];
} notify_request_t;
int sceKernelSendNotificationRequest(int, notify_request_t *, size_t, int);

static void notify(const char *text)
{
	static notify_request_t request;
	memset(&request, 0, sizeof(request));
	snprintf(request.message, sizeof(request.message), "%s", text);
	sceKernelSendNotificationRequest(0, &request, sizeof(request), 0);
}

static int gta_pid(void)
{
	int pid = find_eboot_pid();
	return is_gta(pid) ? pid : -1;
}

static void nap(int ms)
{
	usleep((useconds_t)ms * 1000);
	lock_serve();
}

/*
 * The logos are one Bink movie that is opened from memory.  A Bink file has its size - 8 at +4 and its number of
 * frames at +8, so the movie of that size is given a single frame.  The jump at LOGO_CODE is what every movie is
 * opened through; the free bytes around it take the comparison.
 */
#define LOGO_GAP 0x0432c793ul
#define LOGO_CODE 0x0432c7a0ul
static bool skip_logos(void)
{
	static const uint8_t old_gap[13] = {0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc};
	static const uint8_t old_code[16] = {0xe9, 0x4b, 0xe8, 0xff, 0xff, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc};
	static const uint8_t gap[13] = {0x81, 0x7f, 0x04, 0xa4, 0x5f, 0x0e, 0x05, /* cmp dword [rdi + 4], 0x050e5fa4 */
	                                0x75, 0x0d,                               /* jne +0x16: open it */
	                                0xeb, 0x04,                               /* jmp +0x0f: one frame */
	                                0xcc, 0xcc};
	static const uint8_t code[16] = {0xeb, 0xf1,                               /* jmp LOGO_GAP */
	                                 0xc7, 0x47, 0x08, 0x01, 0x00, 0x00, 0x00, /* mov dword [rdi + 8], 1 */
	                                 0xe9, 0x42, 0xe8, 0xff, 0xff,             /* jmp 0x0432aff0, as before */
	                                 0xcc, 0xcc};
	uint8_t now[13], now2[16];
	int locked = 0;
	if (access(LOCKED_TEST, F_OK) == 0) return false;
	for (int i = 0; i < 400 && gta_pid() == PID; ++i, nap(50)) {
		g_game_base = kernel_image_base(PID);
		if (!g_game_base || !peek(GAME(LOGO_GAP), now, 13) || !peek(GAME(LOGO_CODE), now2, 16)) continue;
		if (memcmp(now, old_gap, 13) || memcmp(now2, old_code, 16)) {
			/* All zero: not loaded yet. */
			bool empty = true;
			for (int b = 0; b < 16; ++b) empty = empty && !now2[b];
			if (empty && data_known() && ++locked > 60) { /* everything else is there for three seconds */
				LOG("intro logos: the game's code is locked, not skipped");
				return false;
			}
			if (empty) continue;
			LOG("intro logos: another game version or already changed, left alone");
			return false;
		}
		if (!dbg_connect()) {
			LOG("intro logos: ps5debug is not running, not skipped");
			return false;
		}
		if (gta_pid() == PID) {
			dbg_write(PID, GAME(LOGO_GAP), gap, sizeof(gap));
			if (peek(GAME(LOGO_GAP), now, 13) && !memcmp(now, gap, 13)) dbg_write(PID, GAME(LOGO_CODE), code, sizeof(code));
		}
		close(g_sock);
		g_sock = -1;
		bool ok = peek(GAME(LOGO_CODE), now2, 16) && !memcmp(now2, code, 16);
		char text[0x80];
		snprintf(text, sizeof(text), "intro logos: %s after %d ms", ok ? "skipped" : "could NOT be skipped", i * 50);
		LOG(text);
		return ok;
	}
	LOG("intro logos: the game's code did not appear in time");
	return false;
}

/* Is this the version the menu was made for?  While the game starts, its pointers are not in place yet. */
static bool known_version(void)
{
	g_game_base = kernel_image_base(PID);
	return g_game_base && data_known();
}

/* 1 in the world, 0 the game closed, -1 not a game this menu knows, -2 a menu runs already.
   All of it is looked up through the kernel: ps5debug gets nothing to do while the game is loading. */
static int wait_world(void)
{
	bool told = false;
	while (!dbg_connect()) {
		if (!told) notify("Malice Menu needs ps5debug.\nLoad it now, the menu follows by itself.");
		told = true;
		for (int i = 0; i < 5; ++i) nap(1000);
		if (gta_pid() != PID) return 0;
	}
	close(g_sock);
	g_sock = -1;
	uint64_t word = 0;
	if (peek(CTRL_ADDR, &word, 8) && word == CTRL_MAGIC) return -2;
	int64_t begin = now_ms();
	while (!known_version()) {
		nap(250);
		if (gta_pid() != PID) return 0;
		if (now_ms() - begin > 60000) return -1;
	}
	/* Each check that finds the clock moving counts double: the timer alone may run while the game still loads. */
	uint32_t clock[2] = {0}, timer[2] = {0};
	for (int steady = 0, still = 0; steady < 2 * WORLD_STEADY;) {
		nap(250);
		if (gta_pid() != PID) return 0;
		uint64_t ped = 0;
		uint32_t paused = 1;
		bool good = peek(GAME(GAME_CLOCK_SECOND), &clock[1], 4) && peek(GAME(GAME_TIMER), &timer[1], 4) && peek(GAME(GAME_PAUSED), &paused, 4) &&
		            !(paused & 0xffff) && timer[1] != timer[0] && peek(GAME(GAME_LOCAL_PED), &ped, 8) && ped && find_hud();
		bool ticks = clock[1] != clock[0];
		clock[0] = clock[1];
		timer[0] = timer[1];
		if (good && !steady) LOG("auto loader: the world is there");
		if (good && !ticks && ++still == WORLD_STEADY) LOG("auto loader: the clock stands still here (a mission?), going by the timer");
		steady = good ? steady + 1 + ticks : 0;
		if (!steady) still = 0;
	}
	return 1;
}

/* True once this one has the place; one that has it already is asked to leave. */
static bool take_place(void)
{
	struct sockaddr_in sa = {0};
	sa.sin_family = AF_INET;
	sa.sin_port = htons(LOCK_PORT);
	sa.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
	for (int i = 0; i < 20; ++i) {
		int yes = 1, s = socket(AF_INET, SOCK_STREAM, 0);
		if (s < 0) return false;
		setsockopt(s, SOL_SOCKET, SO_REUSEADDR, &yes, sizeof(yes));
		if (bind(s, (struct sockaddr *)&sa, sizeof(sa)) == 0 && listen(s, 1) == 0 && fcntl(s, F_SETFL, O_NONBLOCK) == 0) {
			g_lock = s;
			return true;
		}
		close(s);
		if (i == 0 && (s = socket(AF_INET, SOCK_STREAM, 0)) >= 0) {
			(void)connect(s, (struct sockaddr *)&sa, sizeof(sa));
			close(s);
		}
		usleep(300000);
	}
	return false;
}

int main(void)
{
	signal(SIGPIPE, SIG_IGN);
	signal(SIGHUP, SIG_IGN);
	if (!take_place()) {
		notify("Malice Menu is already waiting for GTA VI.");
		return 0;
	}
	PID = gta_pid();
	bool running = PID > 0; /* started before this was sent: no wait, and too late for the logos */
	if (!running) notify("Malice Menu is ready.\nStart GTA VI, the menu loads by itself.");
	LOG("auto loader: waiting for the game");
	while (g_lock >= 0) {
		if (PID < 0) {
			nap(50);
			PID = gta_pid();
			continue;
		}
		g_started = now_ms();
		LOG("auto loader: game found");
		if (!running && access(SKIP_LOGOS, F_OK) == 0) skip_logos();
		/* Never let ps5debug stop the game here: the PS5's age check then fails, the game is not made the
		   active app and stands still in the world (3 of 3 starts, 2026-12-27). */
		running = false;
		int world = gta_pid() == PID ? wait_world() : 0;
		if (world == -1) {
			LOG("auto loader: this game version is not supported");
			notify("Malice Menu: this version of GTA VI is not supported.\nIt needs 01.003.001.");
			return 1;
		}
		if (world == -2) LOG("auto loader: a menu is running already");
		if (world == 1) {
			LOG("auto loader: in the world, loading the menu");
			int result = inject(); /* stays as the settings helper until the game closes */
			if (g_sock >= 0) close(g_sock);
			g_sock = -1;
			if (result == 9) { /* paused in this very moment */
				running = true;
				continue;
			}
			if (result) {
				char text[0x180];
				snprintf(text, sizeof(text), "Malice Menu could not be loaded.\n%s", g_last);
				notify(text);
			}
		}
		while (gta_pid() == PID && g_lock >= 0) nap(1000);
		PID = -1;
		g_started = 0;
		LOG("auto loader: waiting for the game");
	}
	LOG("auto loader: a newer one took over");
	return 0;
}
#endif
