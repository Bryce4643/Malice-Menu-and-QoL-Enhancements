/* Pictures of keys and mouse buttons, drawn as shapes so that they are sharp at any size.  The letters, the signs and
 * the mouse are from Kenney's Input Prompts (https://kenney.nl/assets/input-prompts, CC0). */
#include "keyart.h"

#include "kbm.h"

#define INVOKE ((UiInvokeFn)(uintptr_t)GAME_UI_INVOKE_METHOD)
#define INK 0x16161A
#define WHITE 0xFFFFFF
#define GREY 0x696969

/* The order in tables/keys.c: A to Z, 0 to 9, the signs, then these. */
static const char kOrder[] = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789-=[]\\;'`,./";
enum { ARROW = sizeof kOrder - 1, SHIFT, TAB, SPACE, RETURN, BACKSPACE, BODY, BUTTON_LEFT, BUTTON_RIGHT, WHEEL };

static void call(void* movie, UiValue* g, const char* method, const double* values, int count)
{
	UiValue args[6];
	for (int i = 0; i < count; ++i) {
		union {
			double d;
			uint64_t u;
		} bits = {.d = values[i]};
		args[i] = (UiValue){UINT64_MAX, UINT64_MAX, 0, 5, 0, bits.u, 0};
	}
	INVOKE(movie, g->value, 0, method, count ? args : 0, count);
}

static void box(void* movie, UiValue* g, int color, double x, double y, double w, double h, double round)
{
	call(movie, g, "beginFill", (double[]){color, 1}, 2);
	call(movie, g, "drawRoundRect", (double[]){x - w / 2, y - h / 2, w, h, round, round}, 6);
	call(movie, g, "endFill", 0, 0);
}

/* turn: quarters to the right */
static void glyph(void* movie, UiValue* g, int color, int which, double x, double y, double scale, int turn)
{
	const int8_t* p = kKeyLine + kKeyFirst[which];
	scale *= 0.5;
	call(movie, g, "beginFill", (double[]){color, 1}, 2);
	for (int lines = *p++; lines; --lines) {
		int count = *p++;
		for (int i = 0; i <= count; ++i) {
			const int8_t* at = p + i % count * 2;
			double a = at[0] * scale, b = at[1] * scale;
			for (int t = 0; t < turn; ++t) {
				double was = a;
				a = -b;
				b = was;
			}
			call(movie, g, i ? "lineTo" : "moveTo", (double[]){x + a, y + b}, 2);
		}
		p += count * 2;
	}
	call(movie, g, "endFill", 0, 0);
}

static int find(char c)
{
	if (c >= 'a' && c <= 'z') c = (char)(c - 32);
	for (int i = 0; kOrder[i]; ++i)
		if (kOrder[i] == c) return i;
	return -1;
}
static double width(int which)
{
	const int8_t* p = kKeyLine + kKeyFirst[which];
	int most = 0;
	for (int lines = *p++; lines; --lines) {
		int count = *p++;
		for (int i = 0; i < count; ++i, p += 2)
			if (p[0] > most) most = p[0];
	}
	return most; /* halves, and half of it is left of the middle: this is the width */
}

static void cap(void* movie, UiValue* g, double x, double y, double w, double h, double scale)
{
	box(movie, g, INK, x, y, (w + 12) * scale, (h + 12) * scale, 30 * scale);
	box(movie, g, WHITE, x, y, w * scale, h * scale, 20 * scale);
}

static void word(void* movie, UiValue* g, const char* text, double x, double y, double room, double most)
{
	double wide = -6;
	for (const char* c = text; *c; ++c) wide += width(find(*c)) + 6;
	double scale = room / wide;
	if (scale > most) scale = most;
	x -= wide * scale / 2;
	for (const char* c = text; *c; ++c) {
		int which = find(*c);
		double w = width(which);
		/* signs that sit low on their line */
		glyph(movie, g, INK, which, x + w * scale / 2, y + (*c == ',' || *c == '.' ? 14 * scale : 0), scale, 0);
		x += (w + 6) * scale;
	}
}

static void mouse(void* movie, UiValue* g, int lit, double s)
{
	bool move = lit == MOUSE_MOVE;
	/* the outline: the whole mouse a little bigger, in ink */
	box(movie, g, INK, 0, 0, 80 * s, 102 * s, 76 * s);
	glyph(movie, g, move ? WHITE : GREY, BODY, 0, 0, s, 0);
	glyph(movie, g, move || lit == KEY_MOUSE ? WHITE : GREY, BUTTON_LEFT, 0, 0, s, 0);
	glyph(movie, g, move || lit == KEY_MOUSE + 1 ? WHITE : GREY, BUTTON_RIGHT, 0, 0, s, 0);
	glyph(movie, g, move || lit == KEY_MOUSE + 2 ? WHITE : GREY, WHEEL, 0, 0, s, 0);
	if (!move) return;
	static const int8_t way[4][2] = {{0, -12}, {12, 0}, {0, 12}, {-12, 0}};
	for (int i = 0; i < 4; ++i) {
		double x = way[i][0] * s, y = (18 + way[i][1]) * s;
		glyph(movie, g, INK, SHIFT, x, y, 0.26 * s, i);
	}
}

static const char* const kWords[] = {"Caps", "F1", "F2", "F3", "F4", "F5", "F6", "F7", "F8", "F9", "F10", "F11", "F12",
                                     "Prt", "Scr", "Brk", "Ins", "Home", "PgUp", "Del", "End", "PgDn"}; /* from 0x39 */

const char* key_name(unsigned key)
{
	static char one[2];
	if (key >= 0x04 && key <= 0x1d) one[0] = kOrder[key - 0x04];
	else if (key >= 0x1e && key <= 0x26) one[0] = (char)('1' + key - 0x1e);
	else if (key == 0x27) one[0] = '0';
	else if (key >= 0x2d && key <= 0x38 && key != 0x32) one[0] = kOrder[36 + key - 0x2d - (key > 0x32)];
	else if (key >= 0x59 && key <= 0x61) one[0] = (char)('1' + key - 0x59);
	else if (key == 0x62) one[0] = '0';
	else if (key >= 0x39 && key <= 0x4e) return kWords[key - 0x39];
	else
		switch (key) {
		case 0x28: case 0x58: return "Enter";
		case 0x29: return "Esc";
		case 0x2a: return "Backspace";
		case 0x2b: return "Tab";
		case 0x2c: return "Space";
		case 0x4f: return "Right";
		case 0x50: return "Left";
		case 0x51: return "Down";
		case 0x52: return "Up";
		case 0x53: return "Num";
		case 0xe0: case 0xe4: return "Ctrl";
		case 0xe1: case 0xe5: return "Shift";
		case 0xe2: case 0xe6: return "Alt";
		case 0xe3: case 0xe7: return "Win";
		case KEY_MOUSE: return "Left mouse button";
		case KEY_MOUSE + 1: return "Right mouse button";
		case KEY_MOUSE + 2: return "Mouse wheel";
		case KEY_MOUSE + 3: return "M4";
		case KEY_MOUSE + 4: return "M5";
		default: return "";
		}
	return one;
}

static bool low(unsigned key)
{
	return key == 0x2b || key == 0x2c || key == 0x28 || key == 0x58 || key == 0x2a || key == 0xe1 || key == 0xe5;
}
bool key_wide(unsigned key)
{
	return low(key) || key == KEYS_MOVE || key == KEYS_ARROWS;
}

void key_draw(void* movie, UiValue* g, unsigned key, double size)
{
	double s = size / 108; /* a key is 96 high, its outline 108 */
	if (key == MOUSE_MOVE || (key >= KEY_MOUSE && key <= KEY_MOUSE + 2)) {
		mouse(movie, g, (int)key, s * 1.05);
		return;
	}
	if (key == KEYS_MOVE || key == KEYS_ARROWS) {
		static const int8_t at[4][2] = {{0, -25}, {50, 25}, {0, 25}, {-50, 25}}; /* up, right, down, left */
		for (int i = 0; i < 4; ++i) {
			double x = at[i][0] * s, y = at[i][1] * s;
			cap(movie, g, x, y, 78, 78, s * 0.5);
			if (key == KEYS_ARROWS) glyph(movie, g, INK, ARROW, x, y, s * 0.5, i);
			else word(movie, g, key_name(kbm_move_key(i)), x, y, 64 * 0.5 * s, 0.56 * s);
		}
		return;
	}
	bool wide = low(key);
	/* Kenney's wide keys are as wide as the others and lower; these are in between, as there is a text next to them. */
	if (wide) cap(movie, g, 0, 0, 124, 76, s);
	else cap(movie, g, 0, 0, 96, 96, s);
	switch (key) {
	case 0x2b: /* tab */
		glyph(movie, g, INK, ARROW, -5 * s, 0, s, 1);
		box(movie, g, INK, 22 * s, 0, 7 * s, 38 * s, 1 * s);
		return;
	case 0x2c: glyph(movie, g, INK, SPACE, 0, 4 * s, s * 1.3, 0); return;
	case 0x28: case 0x58: glyph(movie, g, INK, RETURN, 0, 0, s * 1.1, 0); return;
	case 0x2a: glyph(movie, g, INK, BACKSPACE, 0, 0, s * 1.1, 0); return;
	case 0xe1: case 0xe5: /* an empty arrow */
		glyph(movie, g, INK, SHIFT, 0, 0, s * 1.5, 0);
		glyph(movie, g, WHITE, SHIFT, 0, 1 * s, s * 0.85, 0);
		return;
	case 0x52: glyph(movie, g, INK, ARROW, 0, 0, s * 1.2, 0); return;
	case 0x4f: glyph(movie, g, INK, ARROW, 0, 0, s * 1.2, 1); return;
	case 0x51: glyph(movie, g, INK, ARROW, 0, 0, s * 1.2, 2); return;
	case 0x50: glyph(movie, g, INK, ARROW, 0, 0, s * 1.2, 3); return;
	default: word(movie, g, key_name(key), 0, 0, 80 * s, 1.2 * s);
	}
}

void key_arrow(void* movie, UiValue* g)
{
	static const int8_t out[][2] = {{-5, -12}, {-5, 77}, {13, 60}, {22, 82}, {42, 74}, {33, 52}, {57, 52}},
	                    arrow[][2] = {{0, 0}, {0, 65}, {15, 51}, {25, 75}, {35, 71}, {25, 47}, {45, 47}};
	for (int pass = 0; pass < 2; ++pass) {
		call(movie, g, "beginFill", (double[]){pass ? WHITE : INK, 1}, 2);
		for (int i = 0; i < 7; ++i) call(movie, g, i ? "lineTo" : "moveTo", (double[]){pass ? arrow[i][0] : out[i][0], pass ? arrow[i][1] : out[i][1]}, 2);
		call(movie, g, "endFill", 0, 0);
	}
}
