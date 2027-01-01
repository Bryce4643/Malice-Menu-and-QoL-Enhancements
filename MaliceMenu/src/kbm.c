/* Keyboard and mouse: keys become controller buttons, the mouse turns the camera itself (or the right stick, where the
 * game's code cannot be changed).
 *
 * The places in the game's code, how the camera is turned and held there, the scale of the mouse and the first key
 * layout come from PS5-KBM-Bridge in ps5-gta6-rawaim (https://github.com/soldsawn/ps5-gta6-rawaim, GPL-3.0-or-later);
 * written anew for this menu, 2027-01-01. */
#include "kbm.h"

#include "globals.h"
#include "mission.h"
#include "offsets.h"
#include "visual.h"
#include "visual_sites.h"

#define PN(rva) (MALICE_GAME_BASE + UINT64_C(rva))
#define AT(type, rva) (*(volatile type*)(uintptr_t)PN(rva))

int32_t g_kmOn, g_kmSpeed = 8, g_kmAimSpeed = 100, g_kmInvert, g_kmRide, g_kmUsed;
KbmMail g_kmMail;
char g_kmText[24] = "not connected";
uint32_t g_kmHits, g_kmClock, g_kmHold;
uint64_t g_kmTurn, g_kmFrame;
uintptr_t g_goClock, g_goTime, g_goFollow, g_goFollowEnd;

/* What a key does: a button of the controller by its bit, or one of these. */
enum { NO = 0, L3 = 1, R3, MENU, UP, RIGHT, DOWN, LEFT, L2, R2, L1, R1, TRI, CIR, CRO, SQU, PAD = 20, FORWARD = 24, BACK, TO_LEFT, TO_RIGHT, FOCUS, OURS };
#define BIT(n) (1u << (n))
static const uint8_t kLayout[][4] = { /* key, on foot, in a vehicle, in the air */
    {0x1a, FORWARD, R2, R2},     /* W */
    {0x16, BACK, L2, L2},        /* S */
    {0x04, TO_LEFT, TO_LEFT, SQU}, /* A */
    {0x07, TO_RIGHT, TO_RIGHT, CIR}, /* D */
    {0x2c, CRO, CRO, CRO},       /* space */
    {0xe1, L3, FORWARD, L3},     /* shift: run, lean forward, landing gear */
    {0xe0, CIR, BACK, NO},       /* ctrl: crouch, lean back */
    {0x15, SQU, SQU, NO},        /* R */
    {0x08, TRI, L3, NO},         /* E: use; horn */
    {0x09, TRI, TRI, TRI},       /* F */
    {0x14, R1, LEFT, LEFT},      /* Q: cover; radio */
    {0x2b, L1, L1, L1},          /* tab */
    {0x1b, LEFT, LEFT, LEFT},    /* X: other shoulder */
    {0x0b, NO, CIR, NO},         /* H: lights */
    {0x0a, RIGHT, RIGHT, RIGHT}, /* G */
    {0x17, UP, UP, UP},          /* T: phone */
    {0x1d, DOWN, DOWN, DOWN},    /* Z */
    {0x06, R3, R3, R3},          /* C: look behind */
    {0x19, FOCUS, FOCUS, FOCUS}, /* V */
    {0x10, PAD, PAD, PAD},       /* M: map */
    {0x29, MENU, MENU, MENU},    /* esc */
    {0x13, MENU, MENU, MENU},    /* P */
    {0x28, CRO, CRO, CRO},       /* enter */
    {0x2a, CIR, CIR, CIR},       /* backspace */
    {0x52, UP, UP, UP},
    {0x51, DOWN, DOWN, DOWN},
    {0x50, LEFT, LEFT, LEFT},
    {0x4f, RIGHT, RIGHT, RIGHT},
    {0x3d, OURS, OURS, OURS},    /* F4 */
    {0x49, OURS, OURS, OURS},    /* insert */
    {0x60, NO, NO, FORWARD},     /* number block 8 4 5 6: the aircraft's nose and roll */
    {0x5d, NO, NO, BACK},
    {0x5c, NO, NO, TO_LEFT},
    {0x5e, NO, NO, TO_RIGHT},
    {KEY_MOUSE, R2, R1, R1},
    {KEY_MOUSE + 1, L2, L1, L1},
    {KEY_MOUSE + 2, R3, R3, R3},
};

void kbm_init(void)
{
	g_goClock = PN(0xe6b5d30);
	g_goTime = PN(0xe684f60);
	g_goFollow = PN(0x975173);
	g_goFollowEnd = PN(0x97592c);
}

static bool down(const KbmMail* m, unsigned key)
{
	return m->keys[key >> 5] >> (key & 31) & 1;
}

/* Is the right stick the camera's now?  The game's own list of controls says whether "look" is connected; in a lock
 * picking game and the like it is not. */
#define CONTROLS 0xd6cef2c /* how many, then where */
#define CONTROL_SIZE 0x160
#define LOOK 0xa987235f
static bool looking(void)
{
	static uint32_t index, rest;
	uint32_t count = AT(uint32_t, CONTROLS);
	uintptr_t list = AT(uintptr_t, CONTROLS + 4);
	if (!count || count > 5000 || list < 0x400000 || list >> 47 || list & 7) return true;
	if (index < count) {
		const volatile uint32_t* c = (const volatile uint32_t*)(list + (uint64_t)index * CONTROL_SIZE + 0x128);
		if (c[0] == LOOK) return c[2] & 1 && c[12] & 2;
	}
	if (rest) {
		--rest;
		return true;
	}
	rest = 600;
	for (index = 0; index < count; ++index)
		if (*(const volatile uint32_t*)(list + (uint64_t)index * CONTROL_SIZE + 0x128) == LOOK) break;
	return true;
}

static float between(float v, float most)
{
	return v > most ? most : v < -most ? -most : v;
}
static uint32_t stick(float v)
{
	return (uint32_t)(int)(128.0f + between(v, 127.0f)) & 255;
}

static void turn(float left, float up)
{
	union {
		uint64_t both;
		float f[2];
	} was, now;
	was.both = __atomic_load_n(&g_kmTurn, __ATOMIC_RELAXED);
	do {
		now.f[0] = was.f[0] + left;
		now.f[1] = was.f[1] + up;
	} while (!__atomic_compare_exchange_n(&g_kmTurn, &was.both, now.both, false, __ATOMIC_ACQ_REL, __ATOMIC_RELAXED));
}

static void say(uint32_t have)
{
	static const char* const text[4] = {"not connected", "keyboard", "mouse", "keyboard and mouse"};
	static uint32_t said;
	if (have == said) return;
	said = have;
	const char* from = text[have & 3];
	int i = 0;
	for (; from[i]; ++i) g_kmText[i] = from[i];
	g_kmText[i] = 0;
	++g_valRev;
}

void kbm_pad(uint32_t* pad)
{
	static uint32_t beat, quiet, hits, still, step, hold_for;
	static int32_t x, y, wheel, steps;
	static uint64_t last;
	static float was_x, was_y, held_x, held_y;
	uint64_t now = *(const uint64_t*)(pad + 20);
	KbmMail m = g_kmMail;
	bool fresh = m.beat != beat;
	quiet = fresh ? 0 : quiet + 1;
	beat = m.beat;
	float ms = (float)(int64_t)(now - last) * 0.001f;
	last = now;
	if (!(ms > 1.0f && ms < 100.0f)) ms = 17.0f;
	int32_t dx = m.x - x, dy = m.y - y, dw = m.wheel - wheel;
	x = m.x, y = m.y, wheel = m.wheel;
	static bool on;
	bool was_on = on;
	on = g_kmOn && m.beat && quiet < 90; /* the loader is gone: nothing stays pressed */
	say(on ? m.have : 0);
	if (!on || !was_on) {
		g_kmHold = 0;
		steps = 0;
		if (!on) g_kmUsed = 0;
		return;
	}
	bool paused = pause_menu(), ours = g_open && !g_ui_active;
	uint32_t ride = (uint32_t)g_kmRide < 3 && g_spIn ? (uint32_t)g_kmRide : 0, mask = 0, any = 0;
	for (int i = 0; i < 8; ++i) any |= m.keys[i];
	/* the controller, before anything is added */
	uint32_t sticks = pad[1];
	bool theirs = pad[0] != 0;
	for (int i = 0; i < 4; ++i) {
		int v = (int)(sticks >> (8 * i) & 255) - 128;
		theirs |= v > 50 || v < -50;
	}
	if (any || dx || dy || dw) g_kmUsed = 1;
	else if (theirs) g_kmUsed = 0;
	if (!((uint8_t*)pad)[0x4c]) { /* no controller: its sticks are not to be trusted */
		((uint8_t*)pad)[0x4c] = 1;
		pad[0] = pad[2] = 0;
		sticks = 0x80808080u;
	}

	/* A key pressed in a menu keeps what it means there until it is let go: closing a menu with it must not aim or
	 * open the next one. */
	static uint8_t in_menu[sizeof kLayout / sizeof kLayout[0]];
	static uint32_t before[8];
	for (unsigned i = 0; i < sizeof kLayout / sizeof kLayout[0]; ++i) {
		unsigned key = kLayout[i][0];
		if (!down(&m, key)) {
			in_menu[i] = 0;
			continue;
		}
		if (!(before[key >> 5] >> (key & 31) & 1) && (paused || ours)) {
			if (key == KEY_MOUSE) in_menu[i] = CRO;
			if (key == KEY_MOUSE + 1 || (key == 0x29 && !paused)) in_menu[i] = CIR;
			if (key == 0x14 && paused) in_menu[i] = L1; /* Q and E turn the pages */
			if (key == 0x08 && paused) in_menu[i] = R1;
		}
		uint8_t to = in_menu[i] ? in_menu[i] : kLayout[i][1 + ride];
		if (to) mask |= BIT(to);
	}
	for (int i = 0; i < 8; ++i) before[i] = m.keys[i];
	if (mask & BIT(FOCUS)) mask |= BIT(L3) | BIT(R3);
	if (mask & BIT(OURS)) mask |= BIT(L3) | BIT(SQU);

	/* The wheel: up and down in a menu, nearer and further through a sight.  Each notch is a press of its own. */
	bool aim = mask & BIT(L2) && !ride;
	if (paused || ours || aim) {
		steps += dw;
		if (steps > 6) steps = 6;
		if (steps < -6) steps = -6;
	} else
		steps = 0;
	if (steps && ++step % 4 < 2) mask |= steps > 0 ? BIT(UP) : BIT(DOWN);
	if (steps && step % 4 == 3) steps += steps > 0 ? -1 : 1;

	int side = !!(mask & BIT(TO_RIGHT)) - !!(mask & BIT(TO_LEFT)), ahead = !!(mask & BIT(BACK)) - !!(mask & BIT(FORWARD));
	float full = down(&m, 0xe2) ? 60.0f : side && ahead ? 90.0f : 127.0f; /* alt: walk */
	if (side) sticks = (sticks & ~0xffu) | stick((float)side * full);
	if (ahead) sticks = (sticks & ~0xff00u) | stick((float)ahead * full) << 8;

	/* the mouse */
	uint32_t seen = __atomic_load_n(&g_kmHits, __ATOMIC_RELAXED);
	still = seen == hits ? still + 1 : 0;
	hits = seen;
	float speed = (float)g_kmSpeed * (aim ? (float)g_kmAimSpeed * 0.01f : 1.0f), mx = (float)dx, my = g_kmInvert ? (float)-dy : (float)dy;
	bool wheel_menu = (mask | pad[0]) & BIT(L1) && !ride, place = wheel_menu || (!paused && !looking());
	if (!place) held_x = held_y = 0;
	if (place) { /* where the stick is, not how fast: for the weapon wheel and the small games */
		held_x = between(held_x + mx * speed * 0.04f, 127.0f);
		held_y = between(held_y + (float)dy * speed * 0.04f, 127.0f);
		if (held_x != 0 || held_y != 0) sticks = (sticks & 0xffffu) | stick(held_x) << 16 | stick(held_y) << 24;
	} else if (!paused && visual_on(OPT_AIM) && still < 20) {
		if (dx || dy) turn(-mx * speed * 0.00035f, -my * speed * 0.00035f);
	} else if (!paused) {
		float vx = mx / ms, vy = my / ms, sx = (vx + was_x) * speed * 8.0f, sy = (vy + was_y) * speed * 8.0f;
		was_x = vx, was_y = vy;
		float most = sx * sx > sy * sy ? sx : sy;
		if (most < 0) most = -most;
		if (most >= 1.0f) { /* over the part in the middle where the game does not move */
			float more = (most > 105.0f ? 105.0f : most) / most + 22.0f / most;
			sticks = (sticks & 0xffffu) | stick(sx * more) << 16 | stick(sy * more) << 24;
		}
	}
	/* In a vehicle the camera turns back behind it by itself; not while the mouse is in use. */
	if (dx || dy) hold_for = 2500;
	else hold_for = hold_for > (uint32_t)ms ? hold_for - (uint32_t)ms : 0;
	g_kmHold = ride && hold_for && visual_on(OPT_AIM);

	pad[0] |= mask & 0x1fffffu;
	pad[1] = sticks;
	if (mask & BIT(L2)) pad[2] |= 0xff;
	if (mask & BIT(R2)) pad[2] |= 0xff00;
}
