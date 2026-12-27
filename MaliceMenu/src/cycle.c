/* First person as one more step of the game's own camera cycle.  With the touchpad set to "camera" in the game's
 * settings every press goes to the next of three distances.  The press after the last one is kept from the game and
 * switches first person on; the one after that switches it off, and the game gets a press of ours for its first
 * distance.  Each on foot and in a vehicle, as the game does it. */
#include "globals.h"
#include "visual.h"

#define TOUCHPAD 0x100000u
#define LAST 2

int32_t g_fpCycle = 1;
int32_t g_cyLog[4]; /* presses that moved the game's camera, switched on, switched off, presses of ours */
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

/* Controller side, every frame. */
void cycle_pad(uint32_t* pad)
{
	static bool held, keep;
	static int32_t was = -1, car, pressed = -1000, ours, wait, idle;
	static bool camera; /* a press does move the game's camera */
	bool now = *pad & TOUCHPAD, press = now && !held;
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
	if (press && free && g_fpCycle) {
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
			pressed = g_frame;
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
