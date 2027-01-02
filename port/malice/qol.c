/* Malice on the 0.8 base: quality of life on the touchpad (game 01.003.001 only).  GPL-3.
 *
 * First person as one more step of the game's own camera cycle: with the touchpad set to "camera" in the game's
 * settings every press goes to the next of three distances.  The press after the last one is kept from the game and
 * switches first person on; the one after that switches it off, and the game gets a press of ours for its first
 * distance.  Each on foot and in a vehicle, as the game does it.
 * Holding the touchpad opens the map, the way the game's own setting "touchpad: map" does.
 *
 * No variable here has a start value: they live in the zeroed room behind the menu. */
#include <stdbool.h>
#include <stdint.h>

#define TOUCHPAD 0x100000u
#define LAST 2
#define HOLD 36 /* frames */
#define PAUSED 0xAD0E3DD    /* time stands still */
#define PAGES 0xE68BC48     /* -> the game's pages: +0x20 list of {name, page}, +0x28 u16 how many */
#define OPEN_PAGE 0x8B86C70 /* (pages, name, 28 bytes of parameters) */
#define PAGE_MAP 0x8646B488u /* joaat("map") */
#define VIEWS 0xd7431a0     /* the table of camera views: count, then the groups */

/* from the menu */
extern uint8_t* loader_arguments;
extern int32_t is_menu_open;
extern uint32_t main_loop_int_300018; /* buttons the menu presses for the player */
int64_t get_player_ped(uint64_t* handle);
int64_t is_entity_in_vehicle(uint64_t* handle);
int64_t write_log_line(const char* fmt, ...);
void malice_feats(uint64_t game, uint8_t* mine);
const char* get_protected_string(uint32_t at);
int64_t build_settings_row(int64_t page, uint32_t row, uint8_t* item, int64_t text);
int64_t read_file_or_shared_copy(int64_t root, const char* path, void* into, uint32_t size);
int64_t save_file_or_queue(int64_t root, const char* path, const void* from, uint32_t size);

static uint32_t s_frame;
volatile int32_t malice_ring;                     /* how full the ring of the held touchpad is, for draw.c */
int32_t s_camOn, s_mapOn;                  /* the two switches in Settings */
static volatile int32_t s_mapAsk, s_car;
/* the controller side logs nothing itself: it runs where registers must be left alone */
static volatile int32_t s_on[2];                  /* first person: on foot, in a vehicle */
static volatile int32_t s_mode1, s_at1;           /* the game's view and distance, plus one; 0 unknown */
static int s_fpHeld;                              /* 0 the game's, 1 ours, more: frames until the game's value goes back */

static uint64_t game_base(void)
{
	return loader_arguments ? *(volatile uint64_t*)(loader_arguments + 16) : 0;
}

static bool heap(uint64_t p)
{
	return p > 0x10000 && p < 0x800000000000ull && !(p & 7);
}

static uint64_t view_find(uint64_t game)
{
	const uint32_t key = 0x2b95ea5e;
	uint32_t groups = *(volatile uint32_t*)(game + VIEWS), group = key >> 7;
	uint64_t table = *(volatile uint64_t*)(game + VIEWS + 8);
	if (!groups || groups > 0x100000 || (groups & (groups - 1)) || !table) return 0;
	for (int tries = 0; tries < 8; ++tries, ++group) {
		const uint8_t* g = (const uint8_t*)(table + (uint64_t)(group & (groups - 1)) * 0x110);
		bool room = false;
		for (int i = 0; i < 16; ++i) {
			room |= g[i] == 0x80;
			if (g[i] != (key & 127) || *(const uint32_t*)(g + 0x10 + i * 16) != key) continue;
			uint64_t view = *(const uint64_t*)(g + 0x18 + i * 16);
			if (!heap(view)) return 0;
			int32_t mode = *(volatile int32_t*)(view + 0x98), asked = *(volatile int32_t*)(view + 0xa8);
			return mode >= 0 && mode <= 2 && asked >= -1 && asked <= 2 ? view : 0;
		}
		if (room) return 0;
	}
	return 0;
}

static void open_map(uint64_t game)
{
	uint64_t pages = *(volatile uint64_t*)(game + PAGES);
	int32_t said = -2;
	if (heap(pages)) {
		uint64_t list = *(volatile uint64_t*)(pages + 0x20);
		uint32_t count = *(volatile uint16_t*)(pages + 0x28), i = 0;
		if (heap(list)) {
			while (i < count && *(volatile uint32_t*)(list + i * 16) != PAGE_MAP) ++i;
			if (i < count && *(volatile uint64_t*)(list + i * 16 + 8)) {
				static const uint32_t none[8];
				said = ((int32_t (*)(uint64_t, uint32_t, const void*))(game + OPEN_PAGE))(pages, PAGE_MAP, none);
			}
		}
	}
	write_log_line("malice: map asked, game said %d", said);
}

static void first_person(uint64_t view)
{
	static uint64_t held;
	if (!view) {
		s_fpHeld = 0;
		return;
	}
	if (view != held) held = view, s_fpHeld = 0;
	volatile int32_t* asked = (volatile int32_t*)(view + 0xa8);
	if (s_on[s_car]) {
		*asked = 2;
		s_fpHeld = 1;
	} else if (s_fpHeld == 1) {
		*asked = 0;
		s_fpHeld = 60;
	} else if (s_fpHeld > 1) {
		bool back = *(volatile int32_t*)(view + 0x98) == 0;
		if (--s_fpHeld == 1 || back) {
			*asked = -1;
			s_fpHeld = 0;
		} else
			*asked = 0;
	}
}

/* ---- the switches: shown as rows at the end of Settings ----
 * The menu's save and read pick the file by their first number and take no notice of the name.  0 is the theme's file
 * (malic.cfg in this build), which nothing else writes since the Theme page is gone, so the switches live there. */
#define CFG "/data/leonida/config/malic.cfg"
#include "../radio/module.h"
#include "extra.h"
extern Extra malice_extra;
extern int32_t malice_dirty;
static struct {
	uint32_t magic, cam, map;
	Extra extra; /* hooks.c's favorites and hotkeys */
} s_file;
static void switches(void)
{
	static int32_t cam, map, loaded;
	if (!loaded) {
		if (s_frame == 1) s_camOn = s_mapOn = cam = map = 1;
		if (s_frame < 120) return; /* the helper that reads files needs a moment */
		loaded = 1;
		int64_t got = read_file_or_shared_copy(0, CFG, &s_file, sizeof s_file);
		if (got >= (int64_t)(sizeof s_file - sizeof s_file.extra.qol) && s_file.magic == 0x314C414Du && s_file.extra.magic == EXTRA_MAGIC &&
		    s_file.extra.favs <= FAVS)
			malice_extra = s_file.extra;
		if (got >= 12 && s_file.magic == 0x314C414Du) {
			s_camOn = cam = s_file.cam != 0;
			s_mapOn = map = s_file.map != 0;
		}
		write_log_line("malice: touchpad camera %d, map %d", s_camOn, s_mapOn);
	}
	/* the menu flips the Quality of Life switches in place: notice it */
	static uint32_t kept, station;
	uint32_t flags = 0;
	for (int i = 0; i < Q_STATION; ++i) flags |= (uint32_t)(malice_extra.qol[i] != 0) << i;
	if (s_camOn == cam && s_mapOn == map && flags == kept && (uint32_t)malice_extra.qol[Q_STATION] == station && !malice_dirty) return;
	kept = flags, station = (uint32_t)malice_extra.qol[Q_STATION];
	cam = s_camOn, map = s_mapOn;
	malice_dirty = 0;
	malice_extra.magic = EXTRA_MAGIC;
	s_file.extra = malice_extra;
	s_file.magic = 0x314C414Du, s_file.cam = (uint32_t)cam, s_file.map = (uint32_t)map;
	save_file_or_queue(0, CFG, &s_file, sizeof s_file);
}

/* Every read of the menu's protected text comes here: the first creator asked for his name and site to be gone
 * (the footer joke is the exception, and it is not in this text). */
const char* malice_protected(uint32_t at)
{
	const char* text = get_protected_string(at);
	if (!__builtin_memcmp(text, "Made By ", 8)) return "Made by Bryce4643";
	if (!__builtin_memcmp(text, "https:", 6)) return "";
	return text;
}

extern struct RadioModule* g_module;

/* Script side, every frame: runs where the online session's tick ran. */
void malice_tick(void)
{
	static uint32_t said;
	uint64_t game = game_base();
	++s_frame;
	if (!game) return;
	if (g_module && g_module->magic == MODULE_MAGIC) g_module->tick();
	switches();
	malice_feats((uint64_t)game, 0);
	uint64_t ped[2] = {0, 0};
	s_car = get_player_ped(ped) && is_entity_in_vehicle(ped) ? 1 : 0;
	uint64_t view = view_find(game);
	int32_t at = view ? *(volatile int32_t*)(view + 0xb0) : -1;
	s_mode1 = view ? *(volatile int32_t*)(view + 0x98) + 1 : 0;
	s_at1 = at >= 0 && at <= LAST ? at + 1 : 0;
	first_person(view);
	static int32_t was[2];
	if (was[s_car] != s_on[s_car]) was[s_car] = s_on[s_car], write_log_line("malice: first person %d", was[s_car]);
	if (s_mapAsk) s_mapAsk = 0, open_map(game);
	if (!said && view) said = 1, write_log_line("malice: running, view %d distance %d", s_mode1 - 1, at);
}

/* Controller side: the buttons on their way to the game. */
void malice_pad(uint32_t* pad)
{
	static bool held, keep, camera;
	static int32_t was1, car, pressed, ours, wait, idle, since, full;
	*pad |= main_loop_int_300018;
	bool now = *pad & TOUCHPAD, press = now && !held, late = false;
	int32_t in = s_car, at = s_at1 - 1, frame = (int32_t)s_frame;
	held = now;
	if (in != car) car = in, was1 = at + 1, pressed = 0, ours = wait = 0;
	if (at != was1 - 1) {
		if (at >= 0 && was1 > 0 && pressed && frame - pressed < 40) camera = true, idle = 0, pressed = 0;
		was1 = at + 1;
	} else if (pressed && frame - pressed == 60 && ++idle > 1)
		camera = false; /* the button does something else now */
	if (!now) keep = false;
	bool free = !is_menu_open;
	uint64_t game = game_base();
	bool paused = game && *(volatile uint8_t*)(game + PAUSED);
	if (!s_camOn) s_on[0] = s_on[1] = 0, camera = false, ours = wait = 0;
	if (free && !paused && s_mapOn) {
		if (press) {
			since = frame ? frame : 1;
			press = false;
			keep = true;
		} else if (since && now && frame - since >= HOLD) {
			since = 0;
			s_mapAsk = 1;
			full = 10;
		} else if (since && !now) {
			since = 0;
			press = late = true;
		}
	} else
		since = 0;
	int32_t past = since ? frame - since - 7 : 0; /* a short press shows no ring */
	malice_ring = full ? 100 : past > 0 ? 1 + past * 99 / (HOLD - 7) : 0;
	if (full) --full;
	bool passes = press;
	if (press && free && s_camOn) {
		passes = false;
		if (s_on[in]) {
			s_on[in] = 0;
			keep = true;
			wait = 90;
		} else if (wait || ours)
			keep = true; /* the last one is still under way */
		else if (camera && at == LAST && s_mode1 == 1) {
			s_on[in] = 1;
			keep = true;
		} else
			pressed = frame ? frame : 1, passes = true;
	}
	if (late) {
		keep = false;
		if (passes) ours = 6;
	}
	if (keep) *pad &= ~TOUCHPAD;
	if (wait) {
		if (at == 0) wait = 0; /* it went there by itself */
		else if (--wait && s_mode1 == 1 && wait < 85) {
			wait = 0;
			ours = 6;
			pressed = frame ? frame : 1;
			idle = 1; /* if even this one moves nothing, the button is not the camera */
		}
	}
	if (ours) --ours, *pad |= TOUCHPAD;
}
