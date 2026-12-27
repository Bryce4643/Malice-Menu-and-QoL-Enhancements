/* First person as one more step of the game's own camera cycle.  With the touchpad set to "camera" in the game's
 * settings every press goes to the next of three distances.  The press after the last one is kept from the game and
 * switches first person on; the one after that switches it off, and the game gets a press of ours for its first
 * distance.  Each on foot and in a vehicle, as the game does it.
 * Holding the touchpad opens the map, the way the game's own setting "touchpad: map" does: the map is a page of its own
 * and the game has a call that opens a page.  The game must not see the start of such a press, so a short one reaches it
 * when the finger is lifted. */
#include "globals.h"
#include "offsets.h"
#include "visual.h"

#define TOUCHPAD 0x100000u
#define LAST 2
#define HOLD 36 /* frames */
#define RING_FROM 7 /* a short press shows no ring */
#define PAUSED 0xAD0E3DD    /* time stands still */
#define PAGES 0xE68BC48     /* -> the game's pages: +0x20 list of {name, page}, +0x28 u16 how many */
#define OPEN_PAGE 0x8B86C70 /* (pages, name, 28 bytes of parameters): 0 opened, 1 will be, more: no */
#define PAGE_MAP 0x8646B488u /* joaat("map") */

int32_t g_fpCycle = 1, g_tpMap = 1;
int32_t g_cyLog[5]; /* presses that moved the game's camera, switched on, switched off, presses of ours, maps asked for */
int32_t g_tpRing;   /* 1 to 100: how full the ring of the prompt is, 0 no prompt */
int32_t g_mapSaid = -1; /* what the game said to the last one; -2 it has no such page */
static volatile int32_t s_mapAsk; /* 1: the script side is to open the map */
static volatile int32_t s_on[2];           /* on foot, in a vehicle */
static volatile int32_t s_mode = -1, s_at = -1; /* the game's view (2 first person) and distance (0 to 2) */

/* Script side, every frame. */
void cycle_seen(int32_t mode, int32_t at)
{
	s_mode = mode;
	s_at = at >= 0 && at <= LAST ? at : -1;
}
bool cycle_first(void)
{
	return g_fpCycle && s_on[g_spIn != 0];
}

/* Script side, every frame. */
void cycle_tick(void)
{
	if (!s_mapAsk) return;
	s_mapAsk = 0;
	uintptr_t game = g_args->game_base, pages = *(volatile uintptr_t*)(game + PAGES);
	g_mapSaid = -2;
	if (pages < 0x10000) return;
	uintptr_t list = *(volatile uintptr_t*)(pages + 0x20);
	uint32_t count = *(volatile uint16_t*)(pages + 0x28), i = 0;
	if (list < 0x10000) return;
	while (i < count && *(volatile uint32_t*)(list + i * 16) != PAGE_MAP) ++i;
	if (i == count || !*(volatile uintptr_t*)(list + i * 16 + 8)) return;
	static const uint32_t none[8];
	g_mapSaid = ((int32_t(*)(uintptr_t, uint32_t, const void*))(game + OPEN_PAGE))(pages, PAGE_MAP, none);
}

/* Controller side, every frame. */
void cycle_pad(uint32_t* pad)
{
	static bool held, keep;
	static int32_t was = -1, car, pressed = -1000, ours, wait, idle;
	static bool camera; /* a press does move the game's camera */
	static int32_t since, full, asked; /* frame of a press that is still waiting, 0 = none; frames the full ring stays; frames the request lives */
	bool now = *pad & TOUCHPAD, press = now && !held, late = false;
	int32_t in = g_spIn != 0, at = s_at;
	held = now;
	if (in != car) {
		car = in;
		was = at;
		pressed = -1000;
		ours = wait = 0;
	}
	if (at != was) {
		if (at >= 0 && was >= 0 && g_frame - pressed < 40) {
			camera = true;
			idle = 0;
			pressed = -1000;
			++g_cyLog[0];
		}
		was = at;
	} else if (pressed > 0 && g_frame - pressed == 60 && ++idle > 1)
		camera = false; /* the button does something else now */
	if (!g_fpCycle) {
		s_on[0] = s_on[1] = 0;
		camera = false;
		ours = wait = 0;
	}
	if (!now) keep = false;
	bool free = !g_open && !g_ui_active && !g_fpOn && !g_pNoclip;
	uintptr_t game = g_args ? g_args->game_base : 0;
	bool paused = game && *(volatile uint8_t*)(game + PAUSED);
	if (!free && !g_fpOn) since = 0;
	if (g_tpMap && !g_open && !g_ui_active && !paused) {
		if (press) {
			since = g_frame ? g_frame : 1;
			press = false;
			keep = true;
		} else if (since && now && g_frame - since >= HOLD) {
			since = 0;
			full = 10;
			asked = 30;
			s_mapAsk = 1;
			++g_cyLog[4];
		} else if (since && !now) {
			since = 0;
			press = late = true;
		}
	} else
		since = 0;
	int32_t past = since ? g_frame - since - RING_FROM : 0;
	g_tpRing = full ? 100 : past > 0 ? 1 + past * 99 / (HOLD - RING_FROM) : 0;
	if (full) --full;
	if (asked && !--asked) s_mapAsk = 0; /* nobody took it: not at some later time */
	bool passes = press;
	if (press && free && g_fpCycle) {
		passes = false;
		if (s_on[in]) {
			s_on[in] = 0;
			keep = true;
			wait = 90;
			++g_cyLog[2];
		} else if (wait || ours)
			keep = true; /* the last one is still under way */
		else if (camera && at == LAST && s_mode == 0) {
			s_on[in] = 1;
			keep = true;
			++g_cyLog[1];
		} else
			pressed = g_frame, passes = true;
	}
	if (late) {
		keep = false;
		if (passes) ours = 6;
	}
	if (keep) *pad &= ~TOUCHPAD;
	if (wait) {
		if (at == 0) wait = 0; /* it went there by itself */
		else if (--wait && s_mode == 0 && wait < 85) {
			wait = 0;
			ours = 6;
			pressed = g_frame;
			idle = 1; /* if even this one moves nothing, the button is not the camera */
			++g_cyLog[3];
		}
	}
	if (ours) {
		--ours;
		*pad |= TOUCHPAD;
	}
}
