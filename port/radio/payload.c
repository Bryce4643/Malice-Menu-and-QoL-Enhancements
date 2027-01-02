
/* ---- Malice Radio's payload: puts the station's module beside the running menu, then decodes its songs. ---- */
extern const uint8_t module_start[], module_end[];
#define MENU_ADDR 0x9200400000ull
#define SETTINGS "/data/malice/config/radio-settings"

typedef struct {
	char text[32], more[8];
	unsigned short pad[20];
} NotifyBox;
static void notify(const char *text)
{
	static char box[0xc30];
	memset(box, 0, sizeof(box));
	snprintf(box + 0x2d, sizeof(box) - 0x2d, "%s", text);
	sceKernelSendNotificationRequest(0, box, sizeof(box), 0);
}

static struct RadioModule g_mod; /* the payload's copy of the module's head */

#define KEPT 8
static int32_t *settings_at[KEPT];
static int32_t g_saved[KEPT];
static void settings_list(void)
{
	settings_at[0] = g_mod.on, settings_at[1] = g_mod.shuffle, settings_at[2] = g_mod.even;
	settings_at[3] = g_mod.ads, settings_at[4] = g_mod.news, settings_at[5] = g_mod.every;
	settings_at[6] = g_mod.volume;
	settings_at[7] = g_mod.plugins_on;
}
static void settings_load(void)
{
	FILE *f = fopen(SETTINGS, "r");
	for (int i = 0; i < KEPT; ++i) {
		int v;
		if (!f || fscanf(f, "%d", &v) != 1) break;
		dbg_write(PID, (uint64_t)settings_at[i], &v, 4);
	}
	if (f) fclose(f);
	for (int i = 0; i < KEPT; ++i) peek((uint64_t)settings_at[i], &g_saved[i], 4);
}
static void settings_keep(void)
{
	int32_t now[KEPT];
	for (int i = 0; i < KEPT; ++i)
		if (!peek((uint64_t)settings_at[i], &now[i], 4)) return;
	if (!memcmp(now, g_saved, sizeof(now))) return;
	FILE *f = fopen(SETTINGS, "w");
	if (!f) return;
	for (int i = 0; i < KEPT; ++i) fprintf(f, "%d\n", now[i]);
	fclose(f);
	memcpy(g_saved, now, sizeof(now));
}

/* The wheel and its buttons, as the station sees them: a line whenever that changes while one of them is in use. */
static void wheel_note(void)
{
	static uint32_t before[DIAG];
	static int lines;
	uint32_t now[DIAG];
	if (lines >= 300 || !g_mod.diag || !peek((uint64_t)g_mod.diag, now, sizeof(now))) return;
	bool used = now[3] & 4 || now[6] || (now[2] & 0xffff) > 0x4040;
	bool changed = (now[1] & 0x302) != (before[1] & 0x302) || (now[2] != 0) != (before[2] != 0);
	for (int i = 3; i < DIAG; ++i) changed |= now[i] != before[i];
	if (!used || !changed) return;
	char msg[220];
	snprintf(msg, sizeof(msg), "wheel: reads %u buttons %x triggers %x time %x listeners %u ours %u open %u r2 %u l2 %u skips %u",
	         now[0], now[1], now[2], now[3], now[4], now[5], now[6], now[7], now[8], now[9]);
	LOG(msg);
	memcpy(before, now, sizeof(now));
	++lines;
}

static bool open_pages(uint64_t at, uint64_t size)
{
	uint64_t first = at & ~0x3fffull, last = (at + size - 1) & ~0x3fffull;
	for (uint64_t page = first; page <= last; page += 0x4000) {
		bool open = false;
		for (int tries = 0; tries < 5 && !open; ++tries) {
			if (tries) usleep(100000);
			open = dbg_protect(PID, page, 0x4000);
		}
		if (!open) return false;
	}
	return true;
}

/* the module's memory: the module with its sound ring, the plugin host after it, and the rest for the plugins */
#define ROOM 0x800000ull

static bool game_alive(void)
{
	uint64_t module = 0;
	return find_eboot_pid() == PID && peek(MENU_ADDR + MENU_MODULE, &module, 8) && module == MODULE_ADDR;
}

/* what the old menu's loader handed to it: the time, and the system's sound and thread functions */
static void hand_over(void)
{
	static const char *const out[] = {"JfEPXVxhFqA", "ekNvsT22rsY", "QOQtbeDqsT4", "s1--uE9mBFw"};
	static const char *const threads[] = {"6UgtwV+0zb4", "nsYoNRywwNg", "-Wreprtu0Qs", "W0Hpm2X0uPE"};
	uint32_t handle = 0;
	bool found = kernel_dynlib_handle(PID, "libSceAudioOut.sprx", &handle) == 0;
	for (int i = 0; i < 8; ++i)
		put64(g_mod.sound_fns + (unsigned)i * 8, (uint64_t)(i >= 4 ? resolve(threads[i - 4]) : found ? kernel_dynlib_resolve(PID, handle, out[i]) : 0));
	put64(g_mod.time_fn, (uint64_t)resolve("ejekcaNQNq0"));
}

/* the places in the game the station changes (glue.c), and its two function pointers (radio.c) */
static const uint32_t places[] = {0x1e19c40, 0xf9c0b7, 0x1b0bbe4, 0x1fe7499, 0x37154d6, 0xa2f1688, 0xa2ad0b0};

/* Is there memory at this address?  Reading does not say: it "succeeds" with zeros where there is none. */
static int mapped(uint64_t at)
{
	struct cmd_packet hdr = {PACKET_MAGIC, CMD_PROC_MAPS, sizeof(uint32_t)};
	uint32_t pid32 = (uint32_t)PID, count = 0;
	if (!send_all(&hdr, sizeof(hdr)) || !send_all(&pid32, sizeof(pid32)) || !recv_status_ok() || !recv_all(&count, 4)) return -1;
	int found = 0;
	for (uint32_t i = 0; i < count; ++i) {
		struct cmd_proc_maps_entry e;
		if (!recv_all(&e, sizeof(e))) return -1;
		if (e.start <= at && at < e.end) found = 1;
	}
	return found;
}

/* 1: the module stands and runs; 0: try again later; -1: cannot, and why is in the log */
static int module_place(void)
{
	uint32_t size = 0, magic = 0;
	uint8_t jump = 0;
	if (!peek(MENU_ADDR + MENU_TICK, &jump, 1) || jump != 0xe9) return 0; /* this menu is not running yet */
	static int settle, settle_pid;
	if (settle_pid != PID) settle_pid = PID, settle = 0;
	if (++settle < 5) return 0; /* it may still be going in */
	memcpy(&size, module_start + 4, 4);
	uint64_t room = ROOM, host = (size + 0xffffull) & ~0xffffull;
	if (!dbg_connect()) return 0;
	g_game_base = dbg_image_base(PID);
	if (!g_game_base) return 0;
	uint64_t tramp = 0;
	int have = mapped(MODULE_ADDR); /* memory from an earlier run of this payload */
	if (have < 0) return 0;
	bool there = have != 0;
	if (there && mapped(MODULE_ADDR + room - 1) != 1) {
		LOG("stopped: an older radio is in this game - restart the game");
		return -1;
	}
	if (there) peek(MODULE_ADDR, &magic, 4);
	if (there && magic == MODULE_MAGIC) { /* everything goes back before the code under it changes */
		struct RadioModule old;
		if (!peek(MODULE_ADDR, &old, sizeof(old))) return 0;
		tramp = old.tramp;
		uint32_t one = 1;
		dbg_write(PID, (uint64_t)old.stop, &one, 4);
		usleep(1000000);
		uint8_t first = 0;
		uint64_t render = 0;
		if (!peek(g_game_base + places[0], &first, 1) || !peek(g_game_base + places[5], &render, 8) || first != 0x55 || render != g_game_base + 0x5cc5e0) {
			LOG("the old station has not let go yet (game paused?), trying again");
			one = 0;
			dbg_write(PID, (uint64_t)old.stop, &one, 4);
			return 0;
		}
		magic = 0;
		dbg_write(PID, MODULE_ADDR, &magic, 4);
		usleep(300000);
	}
	if (!there) {
		struct memory_mail mail = {0};
		mail.block[0].hint = MODULE_ADDR;
		mail.block[0].size = room;
		mail.fn_system = (uint64_t)resolve("kc+LEEIYakc");
		mail.system_size = room;
		mail.system_got = MODULE_ADDR;
		mail.system_result = ~0ull;
		mail.block[1].hint = (g_game_base + 0x10400000ull) & ~0x3fffull; /* next to the game */
		mail.block[1].size = 0x4000;
		int refused = ask_memory(&mail);
		if (refused) return refused == 9 ? 0 : -1;
		if (mapped(MODULE_ADDR) != 1) {
			char msg[160];
			snprintf(msg, sizeof(msg), "stopped: no memory at the module's place (system 0x%lx at 0x%lx, game 0x%lx)", mail.system_result, mail.system_got, mail.block[0].got);
			LOG(msg);
			return -1;
		}
		tramp = mail.block[1].got;
		LOG("memory for the module is there");
		uint64_t got = mail.system_result ? mail.block[0].got : mail.system_got;
		if (got != MODULE_ADDR) {
			char msg[128];
			snprintf(msg, sizeof(msg), "stopped: memory came at 0x%lx, not where the module must stand (system 0x%lx)", got, mail.system_result);
			LOG(msg);
			return -1;
		}
	}
	int64_t apart = (int64_t)(tramp - g_game_base);
	if (!tramp || mapped(tramp) != 1 || apart < -0x60000000ll || apart > 0x60000000ll) {
		char msg[128];
		snprintf(msg, sizeof(msg), "stopped: no memory next to the game (0x%lx, game 0x%lx) - restart the game", tramp, g_game_base);
		LOG(msg);
		return -1;
	}
	if (!open_pages(tramp, 0x4000)) {
		LOG("stopped: the memory next to the game could not be opened");
		return -1;
	}
	if (!open_pages(MODULE_ADDR, size)) {
		LOG("stopped: the module's memory could not be opened");
		return -1;
	}
	for (unsigned i = 0; i < sizeof(places) / sizeof(places[0]); ++i)
		if (!open_pages(g_game_base + places[i], 16)) {
			LOG("stopped: a place in the game could not be opened (a store copy with locked code?)");
			return -1;
		}
	/* the module with its variables at zero, the head last and the magic after it */
	uint32_t length = (uint32_t)(module_end - module_start);
	static uint8_t zero[0x8000];
	for (uint32_t at = 0; at < size; at += sizeof(zero))
		dbg_write(PID, MODULE_ADDR + at, zero, (int)(size - at < sizeof(zero) ? size - at : sizeof(zero)));
	memcpy(&g_mod, module_start, sizeof(g_mod));
	for (uint32_t at = 4; at < length; at += 0x8000)
		dbg_write(PID, MODULE_ADDR + at, module_start + at, (int)(length - at < 0x8000 ? length - at : 0x8000));
	static uint8_t back[0x80000];
	if (length > sizeof(back) || !peek(MODULE_ADDR + 4, back, length - 4) || memcmp(back, module_start + 4, length - 4)) {
		LOG("stopped: the module did not arrive as sent");
		return -1;
	}
	put64(MODULE_ADDR + offsetof(struct RadioModule, game_base), g_game_base);
	/* one jump per hook: jmp [rip+0]; the address */
	uint8_t hops[HOOKS * HOP] = {0}, now[HOOKS * HOP];
	for (int i = 0; i < HOOKS; ++i) {
		uint64_t to = (uint64_t)g_mod.stub[i];
		hops[i * HOP] = 0xff, hops[i * HOP + 1] = 0x25;
		memcpy(hops + i * HOP + 6, &to, 8);
	}
	dbg_write(PID, tramp, hops, sizeof(hops));
	if (!peek(tramp, now, sizeof(now)) || memcmp(now, hops, sizeof(hops))) {
		LOG("stopped: the jumps did not arrive as sent");
		return -1;
	}
	put64(MODULE_ADDR + offsetof(struct RadioModule, tramp), tramp);
	hand_over();
	settings_list();
	settings_load();
	g_mod.magic = MODULE_MAGIC;
	dbg_write(PID, MODULE_ADDR, &g_mod.magic, 4);
	put64(MENU_ADDR + MENU_MODULE, MODULE_ADDR);
	close(g_sock);
	g_sock = -1;
	g_ring = g_mod.ring;
	g_ring_rest = 1; /* the decoder starts over */
	g_radio_stop = (uint64_t)g_mod.stop;
	g_area = MODULE_ADDR + host;
	g_area_size = room - host;
	g_area_rest = 0;
	return 1;
}

/* One of these at a time: a new one tells the old one to leave. */
#define ONE_PORT 19531
static int only_one(void)
{
	struct sockaddr_in at = {0};
	at.sin_family = AF_INET;
	at.sin_port = htons(ONE_PORT);
	at.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
	for (int tries = 0; tries < 10; ++tries) {
		int s = socket(AF_INET, SOCK_STREAM, 0), yes = 1;
		setsockopt(s, SOL_SOCKET, SO_REUSEADDR, &yes, sizeof(yes));
		if (bind(s, (struct sockaddr *)&at, sizeof(at)) == 0 && listen(s, 1) == 0) {
			fcntl(s, F_SETFL, O_NONBLOCK);
			return s;
		}
		close(s);
		int old = socket(AF_INET, SOCK_STREAM, 0);
		if (connect(old, (struct sockaddr *)&at, sizeof(at)) == 0) usleep(500000);
		close(old);
		usleep(500000);
	}
	return -1;
}
static int asked_to_leave(int s)
{
	int other = accept(s, NULL, NULL);
	if (other < 0) return 0;
	close(other);
	close(s);
	return 1;
}

int main(void)
{
	signal(SIGPIPE, SIG_IGN);
	mkdir("/data/malice", 0777);
	mkdir("/data/malice/config", 0777);
	mkdir(RADIO_DIR, 0777);
	plugins_begin();
	int one = only_one();
	remove(LOG_PATH);
	LOG("Malice Radio payload: waiting for the game with the menu");
	int placed = -1; /* the pid the module is in */
	for (;;) {
		if (one >= 0 && asked_to_leave(one)) return 0;
		PID = find_eboot_pid();
		if (PID <= 0 || !is_gta(PID)) {
			placed = -1;
			sleep(2);
			continue;
		}
		if (placed != PID) {
			int done = module_place();
			if (done < 0) {
				notify("Malice Radio could not start, see /data/malice/radio.log");
				return 1;
			}
			if (!done) {
				if (g_sock >= 0) close(g_sock);
				g_sock = -1;
				sleep(2);
				continue;
			}
			placed = PID;
			LOG("the station is ready");
			notify("Malice Radio ready");
		}
		uint64_t module = 0;
		if (!peek(MENU_ADDR + MENU_MODULE, &module, 8) || module != MODULE_ADDR) { /* the game or the menu went */
			placed = -1;
			sleep(2);
			continue;
		}
		wheel_note();
		radio_serve(g_mod.mail);
		for (int i = 0; i < 30 && plugins_serve(g_mod.plugins_mail); ++i) usleep(2000);
		static int n;
		if (++n >= 40 && dbg_connect()) {
			n = 0;
			settings_keep();
			close(g_sock);
			g_sock = -1;
		}
		usleep(50000);
	}
}
