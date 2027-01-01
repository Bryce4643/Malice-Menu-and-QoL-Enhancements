/* Plugins: brings the plugin host into the game once the menu wants it, and does the menu's file work for it.
 * Included by main.c, and by the PC test with its own game. */
#include <dirent.h>
#include <sys/stat.h>
#include "mail.h"

extern const uint8_t plugins_elf_start[];
#define PLUGIN_SWITCHES CFG_DIR "/plugins-on"
#define PLUGIN_LOG PLUGIN_DIR "/log.txt"
#define PLUGIN_SAVED PLUGIN_DIR "/saved"
#define PLUGIN_PLACE (RADIO_FRAMES * 4ull) /* in the slot no menu is in, after the radio's ring */

static void plugins_begin(void)
{
	mkdir(PLUGIN_DIR, 0777);
	mkdir(PLUGIN_SAVED, 0777);
	rename(PLUGIN_LOG, PLUGIN_DIR "/log-before.txt");
}

/* A plugin is NAME.lua, or a folder NAME with a main.lua in it. */
static bool plugin_name_ok(const char *name)
{
	size_t n = strlen(name);
	if (n < 1 || n > 31 || name[0] == '.') return false;
	for (size_t i = 0; i < n; ++i)
		if ((unsigned char)name[i] < 32 || strchr("/\\<>&\"~%", name[i])) return false;
	return true;
}
static bool plugin_path(char *out, size_t size, const char *name, struct stat *st)
{
	if (!plugin_name_ok(name)) return false;
	snprintf(out, size, PLUGIN_DIR "/%s.lua", name);
	if (stat(out, st) == 0 && S_ISREG(st->st_mode)) return true;
	snprintf(out, size, PLUGIN_DIR "/%s/main.lua", name);
	return stat(out, st) == 0 && S_ISREG(st->st_mode);
}
/* Another file of a plugin that is a folder: every step of the path has to be a plain name, so it cannot leave it. */
static bool plugin_part(char *out, size_t size, const char *name, const char *part, struct stat *st)
{
	if (!plugin_name_ok(name)) return false;
	for (const char *p = part;; ++p) {
		char step[33];
		size_t n = strcspn(p, "/");
		if (n >= sizeof(step)) return false;
		memcpy(step, p, n);
		step[n] = 0;
		if (!plugin_name_ok(step)) return false;
		p += n;
		if (!*p) break;
	}
	snprintf(out, size, PLUGIN_DIR "/%s/%s", name, part);
	return stat(out, st) == 0 && S_ISREG(st->st_mode);
}
/* The names that are switched on, one on each line. */
static int plugins_on(char on[PLUGIN_FOUND][32])
{
	int n = 0;
	char line[80];
	FILE *f = fopen(PLUGIN_SWITCHES, "r");
	while (f && n < PLUGIN_FOUND && fgets(line, sizeof(line), f)) {
		line[strcspn(line, "\r\n")] = 0;
		if (plugin_name_ok(line)) strcpy(on[n++], line);
	}
	if (f) fclose(f);
	return n;
}
static int plugin_order(const void *a, const void *b)
{
	return strcasecmp(a, b);
}
static int plugins_scan(PluginMail *m)
{
	static char name[128][32];
	char on[PLUGIN_FOUND][32], path[256];
	struct stat st;
	int n = 0, switched = plugins_on(on);
	DIR *d = opendir(PLUGIN_DIR);
	if (!d) return MAIL_FAILED;
	for (struct dirent *e; n < 128 && (e = readdir(d));) {
		char one[256];
		snprintf(one, sizeof(one), "%s", e->d_name);
		size_t len = strlen(one);
		if (len > 4 && !strcasecmp(one + len - 4, ".lua")) one[len - 4] = 0;
		if (!plugin_path(path, sizeof(path), one, &st)) continue;
		bool twice = false;
		for (int i = 0; i < n; ++i) twice |= !strcmp(name[i], one);
		if (!twice) strcpy(name[n++], one);
	}
	closedir(d);
	qsort(name, (size_t)n, sizeof(name[0]), plugin_order);
	m->found = 0;
	memset(m->file, 0, sizeof(m->file));
	for (int i = 0; i < n && m->found < PLUGIN_FOUND; ++i) {
		if (!plugin_path(path, sizeof(path), name[i], &st)) continue;
		int k = (int)m->found++;
		strcpy(m->file[k].name, name[i]);
		m->file[k].size = st.st_size > 0x7fffffff ? 0x7fffffff : (int32_t)st.st_size;
		for (int j = 0; j < switched; ++j) m->file[k].on |= !strcmp(on[j], name[i]);
	}
	if (n > PLUGIN_FOUND) LOG("plugins: only the first 16 are used");
	return MAIL_DONE;
}
static int plugins_switch(const char *name, bool now)
{
	char on[PLUGIN_FOUND][32], text[PLUGIN_FOUND * 33 + 34] = "";
	int n = plugins_on(on);
	for (int i = 0; i < n; ++i)
		if (strcmp(on[i], name)) strcat(strcat(text, on[i]), "\n");
	if (now) strcat(strcat(text, name), "\n");
	return file_write(PLUGIN_SWITCHES, PLUGIN_SWITCHES ".tmp", text, (int)strlen(text)) ? MAIL_DONE : MAIL_FAILED;
}

/* Kernel reads need no ps5debug; what goes into the game goes through it in small pieces and is read back once. */
static bool plugins_put(uint64_t at, const void *data, uint32_t size)
{
	static uint8_t back[0x4000];
	if (!game_alive() || !dbg_connect()) return false;
	for (uint32_t i = 0; i < size; i += 0x4000) dbg_write(PID, at + i, (const uint8_t *)data + i, size - i < 0x4000 ? (int)(size - i) : 0x4000);
	close(g_sock);
	g_sock = -1;
	for (uint32_t i = 0; i < size; i += 0x4000) {
		uint32_t n = size - i < 0x4000 ? size - i : 0x4000;
		if (mdbg_copyout(PID, at + i, back, n) != 0 || memcmp(back, (const uint8_t *)data + i, n)) return false;
	}
	return true;
}

static bool plugins_host(uint64_t mail)
{
	uint64_t at = g_ring + PLUGIN_PLACE;
	uint32_t size = elf_size(plugins_elf_start);
	if (PLUGIN_PLACE + size + 0x20000 > SLOT_SIZE) {
		LOG("plugins: the host is too big for its place");
		return false;
	}
	uint8_t *local = calloc(1, size);
	if (!local) return false;
	elf_place(plugins_elf_start, at, local);
	bool ok = game_alive() && dbg_connect();
	if (ok) {
		ok = dbg_protect(PID, at, (uint32_t)(SLOT_SIZE - PLUGIN_PLACE));
		close(g_sock);
		g_sock = -1;
	}
	ok = ok && plugins_put(at, local, size);
	free(local);
	struct {
		uint64_t entry, heap;
		uint32_t heap_size;
	} __attribute__((packed)) there = {0, at + size, (uint32_t)(SLOT_SIZE - PLUGIN_PLACE - size)};
	uint64_t entry = at + ((const Elf64_Ehdr *)plugins_elf_start)->e_entry;
	/* the entry last: the menu starts it as soon as it sees one */
	ok = ok && game_put(mail + offsetof(PluginMail, entry), &there, sizeof(there)) && game_put(mail + offsetof(PluginMail, entry), &entry, 8);
	LOG(ok ? "plugins: the host is in the game" : "plugins: the host could not be put into the game");
	return ok;
}

/* True when there was something to do. */
static bool plugins_serve(uint64_t mail)
{
	static PluginMail m;
	static uint8_t *text; /* PLUGIN_FILE_MOST, once needed */
	static int tries;
	if (!g_ring || mdbg_copyout(PID, mail, &m, sizeof(m)) != 0) return false;
	if (m.want && !m.entry) {
		if (g_ring_rest > 0 || tries >= 3) return false; /* the menu before this one may still be on its way out of there */
		if (!plugins_host(mail)) ++tries;
		return false;
	}
	if (m.request < MAIL_SCAN || m.request > MAIL_LOG) return false;
	if (!text && !(text = malloc(PLUGIN_FILE_MOST + 1))) return false;
	char path[256], temp[260];
	struct stat st;
	int status = MAIL_FAILED;
	m.name[sizeof(m.name) - 1] = 0;
	m.path[sizeof(m.path) - 1] = 0;
	m.got = 0;
	bool in_plugin_memory = m.buffer >= g_ring + PLUGIN_PLACE && m.buffer < g_ring + SLOT_SIZE && m.room <= g_ring + SLOT_SIZE - m.buffer;
	switch (m.request) {
	case MAIL_SCAN:
		status = plugins_scan(&m);
		if (status == MAIL_DONE && !game_put(mail + offsetof(PluginMail, found), &m.found, sizeof(m) - offsetof(PluginMail, found))) status = MAIL_FAILED;
		break;
	case MAIL_READ: {
		bool there = m.kind == MAIL_DATA ? plugin_name_ok(m.name) && (snprintf(path, sizeof(path), PLUGIN_SAVED "/%s.lua", m.name), stat(path, &st) == 0)
		             : m.kind == MAIL_PART ? plugin_part(path, sizeof(path), m.name, m.path, &st)
		                                   : plugin_path(path, sizeof(path), m.name, &st);
		if (!there) {
			status = MAIL_NONE;
			break;
		}
		FILE *f = fopen(path, "rb");
		size_t most = m.room < PLUGIN_FILE_MOST ? m.room : PLUGIN_FILE_MOST;
		size_t n = f ? fread(text, 1, most + 1, f) : 0;
		if (f) fclose(f);
		if (f && n > most) {
			m.got = st.st_size > 0x7fffffff ? 0x7fffffff : (int32_t)st.st_size;
			status = MAIL_BIG;
		} else if (f && in_plugin_memory && (!n || plugins_put(m.buffer, text, (uint32_t)n))) {
			m.got = (int32_t)n;
			status = MAIL_DONE;
		}
		break;
	}
	case MAIL_WRITE:
		if (plugin_name_ok(m.name) && m.length >= 0 && m.length <= PLUGIN_DATA_MOST && (!m.length || mdbg_copyout(PID, m.buffer, text, (unsigned long)m.length) == 0)) {
			snprintf(path, sizeof(path), PLUGIN_SAVED "/%s.lua", m.name);
			snprintf(temp, sizeof(temp), "%s.tmp", path);
			if (file_write(path, temp, text, m.length)) status = MAIL_DONE;
		}
		break;
	case MAIL_SWITCH:
		if (plugin_name_ok(m.name)) status = plugins_switch(m.name, m.length != 0);
		break;
	case MAIL_LOG:
		if (m.length > 0 && m.length <= 0x4000 && mdbg_copyout(PID, m.buffer, text, (unsigned long)m.length) == 0) {
			bool full = stat(PLUGIN_LOG, &st) == 0 && st.st_size > 1 << 20; /* a plugin that logs every frame */
			FILE *f = full ? NULL : fopen(PLUGIN_LOG, "ab");
			if (f) fwrite(text, 1, (size_t)m.length, f), fclose(f);
			status = MAIL_DONE;
		}
		break;
	}
	int32_t answer[2] = {status, m.got}, none = 0;
	if (!game_put(mail + offsetof(PluginMail, status), answer, sizeof(answer)) || !game_put(mail + offsetof(PluginMail, request), &none, 4))
		LOG("plugins: an answer did not reach the menu");
	return true;
}
