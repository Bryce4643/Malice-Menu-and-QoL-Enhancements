/* Keyboard and mouse: keys become controller buttons, the mouse turns the camera itself (or the right stick, where the
 * game's code cannot be changed).
 *
 * The places in the game's code, how the camera is turned and held there, the scale of the mouse and the first key
 * layout come from PS5-KBM-Bridge in ps5-gta6-rawaim (https://github.com/soldsawn/ps5-gta6-rawaim, GPL-3.0-or-later);
 * written anew for this menu, 2027-01-01. */
#include "kbm.h"

#include "finder.h"
#include "globals.h"
#include "keyart.h"
#include "mission.h"
#include "offsets.h"
#include "pointer.h"
#include "visual.h"
#include "visual_sites.h"

#define PN(rva) (MALICE_GAME_BASE + UINT64_C(rva))
#define AT(type, rva) (*(volatile type*)(uintptr_t)PN(rva))

int32_t g_kmPoint; /* the speed of the pointer and on the map, 0: as the mouse */
int32_t g_kmOn, g_kmSpeed = 8, g_kmAimSpeed = 100, g_kmInvert, g_kmRide, g_kmUsed;
_Alignas(16) KbmMail g_kmMail;
char g_kmText[24] = "not connected";
uint32_t g_kmHits, g_kmClock, g_kmHold;
uint64_t g_kmTurn, g_kmFrame;
uintptr_t g_goClock, g_goTime, g_goFollow, g_goFollowEnd;

/* What a key does: a button of the controller by its bit, or one of these. */
enum { NO = 0, L3 = 1, R3, MENU, UP, RIGHT, DOWN, LEFT, L2, R2, L1, R1, TRI, CIR, CRO, SQU, PAD = 20, FORWARD = 24, BACK, TO_LEFT, TO_RIGHT, FOCUS, OURS, POINTED = 31 };
#define BIT(n) (1u << (n))
static const uint8_t kLayout[][3] = { /* on foot, in a vehicle, in the air; the key is in g_kmKey */
    {FORWARD, R2, R2}, /* W */
    {BACK, L2, L2}, /* S */
    {TO_LEFT, TO_LEFT, SQU}, /* A */
    {TO_RIGHT, TO_RIGHT, CIR}, /* D */
    {CRO, CRO, CRO}, /* 0x2c space */
    {L3, FORWARD, L3}, /* 0xe1 shift: run, lean forward, landing gear */
    {CIR, BACK, NO}, /* 0xe0 ctrl: crouch, lean back */
    {SQU, SQU, NO}, /* 0x15 R */
    {TRI, L3, NO}, /* 0x08 E: use; horn */
    {TRI, TRI, TRI}, /* 0x09 F */
    {R1, LEFT, LEFT}, /* 0x14 Q: cover; radio */
    {L1, L1, L1}, /* 0x2b tab */
    {LEFT, LEFT, LEFT}, /* 0x1b X: other shoulder */
    {NO, CIR, NO}, /* 0x0b H: lights */
    {RIGHT, RIGHT, RIGHT}, /* 0x0a G */
    {UP, UP, UP}, /* 0x17 T: phone */
    {DOWN, DOWN, DOWN}, /* 0x1d Z */
    {R3, R3, R3}, /* 0x06 C: look behind */
    {FOCUS, FOCUS, FOCUS}, /* 0x19 V */
    {PAD, PAD, PAD}, /* 0x10 M: map */
    {MENU, MENU, MENU}, /* 0x29 esc */
    {MENU, MENU, MENU}, /* 0x13 P */
    {CRO, CRO, CRO}, /* 0x28 enter */
    {CIR, CIR, CIR}, /* 0x2a backspace */
    {UP, UP, UP}, /* 0x52 */
    {DOWN, DOWN, DOWN}, /* 0x51 */
    {LEFT, LEFT, LEFT}, /* 0x50 */
    {RIGHT, RIGHT, RIGHT}, /* 0x4f */
    {OURS, OURS, OURS}, /* 0x3d F4 */
    {OURS, OURS, OURS}, /* 0x49 insert */
    {NO, NO, FORWARD}, /* 0x60 number block 8 4 5 6: the aircraft's nose and roll */
    {NO, NO, BACK}, /* 0x5d */
    {NO, NO, TO_LEFT}, /* 0x5c */
    {NO, NO, TO_RIGHT}, /* 0x5e */
    {R2, R1, R1}, /* KEY_MOUSE */
    {L2, L1, L1}, /* KEY_MOUSE + 1 */
    {R3, R3, R3}, /* KEY_MOUSE + 2 */
};
#define ROWS (sizeof kLayout / sizeof kLayout[0])
static const uint8_t kKeyFirstSet[KBM_KEYS] = {0x1a, 0x16, 0x04, 0x07, 0x2c, 0xe1, 0xe0, 0x15, 0x08, 0x09, 0x14, 0x2b, 0x1b, 0x0b, 0x0a, 0x17, 0x1d, 0x06, 0x19, 0x10, 0x29, 0x13, 0x28, 0x2a, 0x52, 0x51, 0x50, 0x4f, 0x3d, 0x49, 0x60, 0x5d, 0x5c, 0x5e, KEY_MOUSE, KEY_MOUSE + 1, KEY_MOUSE + 2};
_Static_assert(ROWS <= KBM_KEYS, "room for every key");
uint8_t g_kmKey[KBM_KEYS] = {0x1a, 0x16, 0x04, 0x07, 0x2c, 0xe1, 0xe0, 0x15, 0x08, 0x09, 0x14, 0x2b, 0x1b, 0x0b, 0x0a, 0x17, 0x1d, 0x06, 0x19, 0x10, 0x29, 0x13, 0x28, 0x2a, 0x52, 0x51, 0x50, 0x4f, 0x3d, 0x49, 0x60, 0x5d, 0x5c, 0x5e, KEY_MOUSE, KEY_MOUSE + 1, KEY_MOUSE + 2};
int32_t g_kmSaved[KBM_KEYS / 2];

static void names(void);
void kbm_init(void)
{
	g_goClock = PN(0xe6b5d30);
	g_goTime = PN(0xe684f60);
	g_goFollow = PN(0x975173);
	g_goFollowEnd = PN(0x97592c);
	names();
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

/* The mouse's newest place, and how far a step of it turns (0: it does not turn now).  The controller is read early in a
 * picture and the camera is turned later: what the mouse did in between is added then, not a picture later. */
static uint64_t s_turned;
static float s_left, s_up;
static void turn_newest(float left, float up)
{
	union {
		uint64_t both;
		int32_t at[2];
	} now, was;
	now.both = *(const volatile uint64_t*)&g_kmMail.x /* both in one piece */;
	was.both = __atomic_exchange_n(&s_turned, now.both, __ATOMIC_ACQ_REL);
	int32_t x = now.at[0] - was.at[0], y = now.at[1] - was.at[1];
	if ((x || y) && (left != 0 || up != 0)) turn((float)x * left, (float)y * up);
}
void kbm_late(void) /* stub_aim, once a picture */
{
	float left = s_left, up = s_up;
	if (left != 0) turn_newest(left, up);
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

/* ---- other keys ---- */
int32_t g_kmAsk; /* the row that waits for a key, counted from 1 */
int32_t g_kmType;
char g_kmName[KBM_KEYS][20];
static const uint32_t kFixed = 1u << 20 | 1u << 21 | 1u << 22 | 1u << 23; /* esc, P, enter, backspace: the way out of everything */

static void names(void)
{
	for (unsigned i = 0; i < ROWS; ++i) {
		const char* from = (unsigned)g_kmAsk == i + 1 ? "press a key" : key_name(g_kmKey[i]);
		unsigned n = 0;
		for (; from[n] && n < 19; ++n) g_kmName[i][n] = from[n];
		g_kmName[i][n] = 0;
	}
	for (int i = 0; i < KBM_KEYS / 2; ++i) g_kmSaved[i] = g_kmKey[2 * i] | g_kmKey[2 * i + 1] << 8;
	++g_rev;
}

void kbm_ask(int row)
{
	if (row == 0) /* all as they were */
		for (unsigned i = 0; i < ROWS; ++i) g_kmKey[i] = kKeyFirstSet[i];
	if (row < 0) /* from the settings file */
		for (unsigned i = 0; i < ROWS; ++i) {
			unsigned key = (unsigned)g_kmSaved[i / 2] >> (i & 1) * 8 & 255;
			if (*key_name(key)) g_kmKey[i] = (uint8_t)key;
		}
	g_kmAsk = row > 0 && g_kmUsed ? row : 0;
	if (row > 0 && !g_kmAsk) finder_say("Press Enter on the keyboard to change a key");
	names();
}

/* true: a key is being chosen, nothing goes to the game */
static bool choose(const KbmMail* m, bool theirs)
{
	static int32_t asked;
	static bool free;
	if (asked != g_kmAsk) asked = g_kmAsk, free = false;
	if (!g_kmAsk) return false;
	unsigned key = 0;
	for (unsigned i = 4; i < 256 && !key; ++i)
		if (down(m, i)) key = i;
	if (!key) free = true;
	if (theirs || (free && key)) {
		unsigned row = (unsigned)g_kmAsk - 1, other = 0;
		bool taken = false;
		for (; other < ROWS; ++other)
			if (g_kmKey[other] == key && other != row && key) {
				taken = kFixed >> (other & 31) & 1 && other < 32;
				break;
			}
		if (key && key != 0x29 && !theirs && !taken && *key_name(key)) {
			if (other < ROWS) g_kmKey[other] = g_kmKey[row]; /* they change places */
			g_kmKey[row] = (uint8_t)key;
		} else if (taken && key != 0x29)
			finder_say("That key always stays as it is");
		g_kmAsk = 0;
		names();
		free = false;
	}
	return true;
}

static unsigned key_for(unsigned what, unsigned ride)
{
	for (unsigned i = 0; i < ROWS; ++i)
		if (kLayout[i][ride] == what) return g_kmKey[i];
	return 0;
}
unsigned kbm_move_key(int way)
{
	static const uint8_t what[4] = {FORWARD, TO_RIGHT, BACK, TO_LEFT};
	return key_for(what[way & 3], 0);
}

/* What to show for one of the game's pictures of a button; 0: leave it. */
unsigned kbm_picture(uint32_t icon, bool menu)
{
	static const uint8_t what[36] = {UP, DOWN, LEFT, RIGHT, 0, 0, 0, 0, FORWARD, BACK, TO_LEFT, TO_RIGHT, L3, 0, 0, 0, 0, 0,
	                                 0, 0, 0, R3, 0, 0, 0, 0, CRO, CIR, SQU, TRI, L1, L2, R1, R2, MENU, PAD};
	if (icon >= 8 && icon <= 11) return KEYS_ARROWS;
	if ((icon >= 17 && icon <= 20) || icon == 58) return KEYS_MOVE;
	if ((icon >= 21 && icon <= 29 && icon != 25) || icon == 59) return MOUSE_MOVE;
	if (icon < 4 || icon > 39) return 0;
	unsigned button = what[icon - 4], ride = (uint32_t)g_kmRide < 3 && g_spIn ? (unsigned)g_kmRide : 0;
	if (menu) switch (button) {
		case UP: return 0x52;
		case DOWN: return 0x51;
		case LEFT: return 0x50;
		case RIGHT: return 0x4f;
		case CRO: return 0x28;
		case CIR: return 0x2a;
		case L1: return 0x14; /* Q and E turn the pages */
		case R1: return 0x08;
		case TRI: ride = 1; /* and so E is not triangle */
		}
	unsigned key = key_for(button, ride);
	return key ? key : key_for(button, 0);
}

/* Typing in the search of the menu. */
static uint32_t typing(const KbmMail* m, bool first)
{
	static uint32_t before[8];
	uint32_t mask = 0;
	for (unsigned key = 4; key < 0x60; ++key) {
		if (first || !down(m, key) || before[key >> 5] >> (key & 31) & 1) continue;
		if (key == 0x28 || key == 0x29) mask = BIT(CIR);
		else if (key == 0x2a) g_kmType = 8;
		else if (key == 0x2c) g_kmType = ' ';
		else if (key < 0x28 || key == 0x2d) g_kmType = *key_name(key);
	}
	for (int i = 0; i < 8; ++i) before[i] = m->keys[i];
	return mask;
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
		s_left = 0;
		turn_newest(0, 0);
		g_kmHold = 0;
		steps = 0;
		if (!on) g_kmUsed = 0;
		return;
	}
	bool paused = pause_menu(), ours = g_open && !g_ui_active;
	if (g_ptLive > 0) --g_ptLive;
	if (g_mapLive > 0) --g_mapLive;
	int screen = paused && !ours && g_ptLive > 0 ? g_ptState : POINTER_NO;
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

	static bool mute, typed; /* the key that ended it does nothing else until it is let go */
	if (!g_kbOpen) typed = false;
	if (choose(&m, theirs)) {
		s_left = 0;
		turn_newest(0, 0);
		mute = true;
		return;
	}
	if (g_kbOpen) {
		s_left = 0;
		turn_newest(0, 0);
		static uint32_t held;
		static int left;
		uint32_t now_down = typing(&m, !typed);
		typed = mute = true;
		if (now_down) held = now_down, left = 3;
		if (left) --left, pad[0] |= held;
		return;
	}
	if (mute) {
		s_left = 0;
		turn_newest(0, 0);
		mute = any != 0;
		return;
	}

	/* A key pressed in a menu keeps what it means there until it is let go: closing a menu with it must not aim or
	 * open the next one. */
	static uint8_t in_menu[ROWS];
	static uint32_t before[8];
	for (unsigned i = 0; i < ROWS; ++i) {
		unsigned key = g_kmKey[i];
		if (!down(&m, key)) {
			in_menu[i] = 0;
			continue;
		}
		if (!(before[key >> 5] >> (key & 31) & 1) && (paused || ours)) {
			if (key == KEY_MOUSE) {
				in_menu[i] = screen == POINTER_ARROW ? POINTED : CRO;
				if (screen == POINTER_ARROW) ++g_ptClicks;
			}
			if (key == KEY_MOUSE + 1 || (key == 0x29 && !paused)) in_menu[i] = CIR;
			if (key == 0x14 && paused) in_menu[i] = L1; /* Q and E turn the pages */
			if (key == 0x08 && paused) in_menu[i] = R1;
		}
		uint8_t to = in_menu[i] ? in_menu[i] : kLayout[i][ride];
		if (to) mask |= BIT(to);
	}
	for (int i = 0; i < 8; ++i) before[i] = m.keys[i];
	if (mask & BIT(FOCUS)) mask |= BIT(L3) | BIT(R3);
	if (mask & BIT(OURS)) pad[0] |= open_combo(); /* Insert: whatever opens the menu */

	/* The wheel: up and down in a menu, nearer and further through a sight.  Each notch is a press of its own. */
	bool aim = mask & BIT(L2) && !ride;
	if (paused || ours || aim) {
		steps += dw;
		if (steps > 6) steps = 6;
		if (steps < -6) steps = -6;
	} else
		steps = 0;
	unsigned notch = screen == POINTER_MAP ? 8 : 4; /* the map: nearer and further, for a little longer */
	if (!steps) step = notch - 1; /* the next one starts from the beginning, whatever the last screen was */
	if (steps && ++step % notch < notch / 2) mask |= screen == POINTER_MAP ? (steps > 0 ? BIT(R2) : BIT(L2)) : steps > 0 ? BIT(UP) : BIT(DOWN);
	if (steps && step % notch == notch - 1) steps += steps > 0 ? -1 : 1;

	/* what the pointer asks for: one press, then let go */
	static int pressed;
	if (!g_ptAsk || !screen) pressed = 0, g_ptAsk = 0;
	else if (++pressed < 4) mask |= BIT(g_ptAsk);
	else if (pressed > 6) pressed = 0, g_ptAsk = 0;

	int side = !!(mask & BIT(TO_RIGHT)) - !!(mask & BIT(TO_LEFT)), ahead = !!(mask & BIT(BACK)) - !!(mask & BIT(FORWARD));
	float full = down(&m, 0xe2) ? 60.0f : side && ahead ? 90.0f : 127.0f; /* alt: walk */
	if (side) sticks = (sticks & ~0xffu) | stick((float)side * full);
	if (ahead) sticks = (sticks & ~0xff00u) | stick((float)ahead * full) << 8;

	/* the mouse */
	uint32_t seen = __atomic_load_n(&g_kmHits, __ATOMIC_RELAXED);
	still = seen == hits ? still + 1 : 0;
	hits = seen;
	float speed = (float)(paused && g_kmPoint ? g_kmPoint : g_kmSpeed) * (aim ? (float)g_kmAimSpeed * 0.01f : 1.0f), mx = (float)dx, my = g_kmInvert ? (float)-dy : (float)dy;
	bool wheel_menu = (mask | pad[0]) & BIT(L1) && !ride, place = wheel_menu || (!paused && !looking());
	bool turns = false;
	if (!place) held_x = held_y = 0;
	if (place) { /* where the stick is, not how fast: for the weapon wheel and the small games */
		held_x = between(held_x + mx * speed * 0.04f, 127.0f);
		held_y = between(held_y + (float)dy * speed * 0.04f, 127.0f);
		if (held_x != 0 || held_y != 0) sticks = (sticks & 0xffffu) | stick(held_x) << 16 | stick(held_y) << 24;
	} else if (!paused && visual_on(OPT_AIM) && still < 20) {
		s_up = g_kmInvert ? speed * 0.00035f : speed * -0.00035f;
		s_left = speed * -0.00035f;
		turns = true;
		turn_newest(s_left, s_up);
	} else if (!paused || (screen == POINTER_MAP && !g_mapLive)) { /* the map takes it itself, if it can */
		float vx = mx / ms, vy = my / ms, sx = (vx + was_x) * speed * 8.0f, sy = (vy + was_y) * speed * 8.0f;
		was_x = vx, was_y = vy;
		float most = sx * sx > sy * sy ? sx : sy;
		if (most < 0) most = -most;
		if (most >= 1.0f) { /* over the part in the middle where the game does not move */
			float more = (most > 105.0f ? 105.0f : most) / most + 22.0f / most;
			if (paused) sticks = (sticks & ~0xffffu) | stick(sx * more) | stick(sy * more) << 8; /* the map is moved with the left one */
			else sticks = (sticks & 0xffffu) | stick(sx * more) << 16 | stick(sy * more) << 24;
		}
	}
	if (!turns) { /* what the mouse does for something else is not for the camera */
		s_left = 0;
		turn_newest(0, 0);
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
