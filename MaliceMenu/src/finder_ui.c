/* What finder.c shows: the bar with the three buttons under the menu, the stars of the favorites, the
 * keyboard of the search, the window that waits for a hotkey, the note when a hotkey was used, and the ring that fills
 * while the touchpad is held for the map. */
#include "finder.h"
#include "gfx.h"
#include "globals.h"
#include "items.h"
#include "kbm.h"
#include "keyart.h"
#include "layout.h"
#include "malice.h"
#include "pad.h"

#define SET ((UiMemberFn)(uintptr_t)GAME_UI_SET_MEMBER)
#define GET ((UiMemberFn)(uintptr_t)GAME_UI_GET_MEMBER)
#define CREATE ((UiCreateFn)(uintptr_t)GAME_UI_CREATE_OBJECT)
#define INVOKE ((UiInvokeFn)(uintptr_t)GAME_UI_INVOKE_METHOD)

#define MENU_X 2804.0
#define MENU_W 805.0
#define BAR_H 72.0
#define DARK 0x0A0A0A
#define DISC 0x2B2B33
#define GOLD 0xF5C542
#define GREEN 0x2EBD59
#define GREY 0x5C5C66

#define KEY 80.0
#define KB_X 1936.0
#define KB_Y 367.0
#define KB_W 820.0
#define KEYS_Y (KB_Y + 64 + 96)

#define HK_X 1320.0
#define HK_Y 800.0
#define HK_W 1200.0
#define TOAST_Y 1800.0
#define RING_X 3560.0 /* the middle of the ring */
#define RING_Y 540.0
#define RING_STEPS 60

typedef struct Pen {
	UiValue shape, graphics;
} Pen;
enum { BAR, ICON, ICON_LAST = ICON + 2, BOARD, CURSOR, WINDOW, TOAST, HOLD_BACK, HOLD_RING, STAR, PENS = STAR + 18 };
enum { NAME, NAME_LAST = NAME + 2, R3_TEXT, KB_TITLE, KB_QUERY, KB_HELP, HK_TITLE, HK_ROW, HK_BIG, HK_HELP, TOAST_TEXT, HOLD_TEXT,
	   LETTER, TEXTS = LETTER + 40 };
static Pen s_pen[PENS];
static UiValue s_text[TEXTS];
static int s_built; /* 0 no, 1..PENS+TEXTS under way, -1 failed */
static bool s_star[18];
/* What is on the screen now, so that only changes are drawn. */
static bool s_barOn, s_boardOn, s_toastOn, s_holdOn;
static int s_window;

static UiValue make(uint32_t type, uint64_t bits)
{
	return (UiValue){UINT64_MAX, UINT64_MAX, 0, type, 0, bits, 0};
}
static UiValue num(double d)
{
	union {
		double d;
		uint64_t u;
	} bits = {.d = d};
	return make(5, bits.u);
}
static void put(void* movie, UiValue* object, const char* name, double d)
{
	UiValue v = num(d);
	if (object->type) SET(movie, object->value, name, &v, 0, 0);
}
static void show(void* movie, UiValue* object, bool on)
{
	UiValue v = make(2, on);
	if (object->type) SET(movie, object->value, "visible", &v, 0, 0);
}
static double width_of(void* movie, UiValue* field)
{
	union {
		uint64_t u;
		double d;
	} bits;
	UiValue v = make(0, 0);
	if (!GET(movie, field->value, "textWidth", &v, 0, 0) || v.type != 5) return 0;
	bits.u = v.value;
	return bits.d;
}

static void call(void* movie, Pen* pen, const char* method, const double* values, int count)
{
	UiValue args[6];
	for (int i = 0; i < count; ++i) args[i] = num(values[i]);
	INVOKE(movie, pen->graphics.value, 0, method, count ? args : 0, count);
}
static void fill(void* movie, Pen* pen, int color, double alpha)
{
	call(movie, pen, "beginFill", (double[]){color, alpha}, 2);
}
static void done(void* movie, Pen* pen)
{
	call(movie, pen, "endFill", 0, 0);
}
static void box(void* movie, Pen* pen, int color, double alpha, double x, double y, double w, double h, double round)
{
	fill(movie, pen, color, alpha);
	call(movie, pen, "drawRoundRect", (double[]){x, y, w, h, round, round}, 6);
	done(movie, pen);
}
static void poly(void* movie, Pen* pen, int color, const float (*p)[2], int count)
{
	fill(movie, pen, color, 1);
	call(movie, pen, "moveTo", (double[]){p[0][0], p[0][1]}, 2);
	for (int i = 1; i < count; ++i) call(movie, pen, "lineTo", (double[]){p[i][0], p[i][1]}, 2);
	call(movie, pen, "lineTo", (double[]){p[0][0], p[0][1]}, 2);
	done(movie, pen);
}
static void write(void* movie, int which, const char* align, int size, const char* text, double x, double w, double y, double h)
{
	char html[512];
	html_c(html, align, g_font[2], (unsigned)size, text);
	center_text(movie, &s_text[which], html, x, w, y, h);
	show(movie, &s_text[which], true);
}

/* The movie went away, and everything on it. */
void finder_init(void)
{
	s_built = 0;
	for (int i = 0; i < PENS; ++i) s_pen[i].shape = s_pen[i].graphics = make(0, 0);
	for (int i = 0; i < TEXTS; ++i) s_text[i] = make(0, 0);
	for (int i = 0; i < 18; ++i) s_star[i] = false;
	s_barOn = s_boardOn = s_toastOn = s_holdOn = false;
	s_window = 0;
}

static int s_keys; /* the bar shows keys, not buttons */
static void paint(void* movie, int i)
{
	Pen* pen = &s_pen[i];
	if (s_keys && i >= ICON && i <= ICON_LAST) { /* hotkey, favorite, search: square, triangle, R3 */
		static const uint8_t icon[3] = {32, 33, 25};
		key_draw(movie, &pen->graphics, kbm_picture(icon[i - ICON], false), 48);
		return;
	}
	static const float tri[3][2] = {{0, -13}, {13, 10}, {-13, 10}}, tri_in[3][2] = {{0, -5.5f}, {7, 6.5f}, {-7, 6.5f}};
	static const float star[10][2] = {{0, -15},          {3.7f, -5.1f},  {14.3f, -4.6f}, {6, 1.95f},      {8.8f, 12.1f},
	                                  {0, 6.3f},         {-8.8f, 12.1f}, {-6, 1.95f},    {-14.3f, -4.6f}, {-3.7f, -5.1f}};
	if (i == BAR) box(movie, pen, DARK, 0.92, 0, 0, MENU_W, BAR_H, 24);
	if (i >= ICON && i <= ICON_LAST) box(movie, pen, DISC, 1, -24, -24, 48, 48, 48);
	if (i == ICON) {
		box(movie, pen, 0xE58FC1, 1, -11.5, -11.5, 23, 23, 3);
		box(movie, pen, DISC, 1, -7.5, -7.5, 15, 15, 0.1);
	}
	if (i == ICON + 1) {
		poly(movie, pen, 0x45CFB0, tri, 3);
		poly(movie, pen, DISC, tri_in, 3);
	}
	if (i == BOARD) {
		box(movie, pen, DARK, 0.95, KB_X, KB_Y, KB_W, 64 + 96 + 4 * KEY + 74, 24);
		box(movie, pen, MALICE_RED, 1, KB_X, KB_Y, KB_W, 64, 24);
		box(movie, pen, 0x1C1C22, 1, KB_X + 14, KB_Y + 78, KB_W - 28, 70, 16);
		for (int k = 0; k < 40; ++k)
			box(movie, pen, DISC, 1, KB_X + 10 + k % 10 * KEY + 4, KEYS_Y + k / 10 * KEY + 4, KEY - 8, KEY - 8, 16);
	}
	if (i == CURSOR) box(movie, pen, MALICE_RED, 1, 0, 0, KEY - 8, KEY - 8, 16);
	if (i == WINDOW) {
		box(movie, pen, DARK, 0.95, HK_X, HK_Y, HK_W, 440, 32);
		box(movie, pen, MALICE_RED, 1, HK_X, HK_Y, HK_W, 84, 32);
	}
	if (i == HOLD_BACK) {
		box(movie, pen, DARK, 0.75, RING_X - 236, RING_Y - 70, 306, 140, 140);
		box(movie, pen, GREY, 1, RING_X - 56, RING_Y - 56, 112, 112, 112);
		box(movie, pen, 0x1C1C22, 1, RING_X - 46, RING_Y - 46, 92, 92, 92);
		box(movie, pen, 0xFFFFFF, 1, RING_X - 30, RING_Y - 19, 60, 38, 14); /* the touchpad, a finger on it */
		box(movie, pen, 0x1C1C22, 1, RING_X - 26, RING_Y - 15, 52, 30, 10);
		box(movie, pen, 0xFFFFFF, 1, RING_X - 7, RING_Y - 7, 14, 14, 14);
	}
	if (i >= STAR) poly(movie, pen, GOLD, star, 10);
}

/* A few objects per picture.  The order is the order they lie on each other: shapes, then texts. */
static bool build(void* movie)
{
	if (s_built < 0) return false;
	for (int n = 0; n < 8 && s_built < PENS + TEXTS; ++n, ++s_built) {
		if (s_built >= PENS) {
			new_field(movie, &s_text[s_built - PENS]);
			if (!s_text[s_built - PENS].type) {
				s_built = -1;
				return false;
			}
			continue;
		}
		Pen* pen = &s_pen[s_built];
		if (!CREATE(movie, &pen->shape, "flash.display.Shape", 0, 0, 0) ||
		    !GET(movie, pen->shape.value, "graphics", &pen->graphics, 0, 0) || !pen->graphics.type) {
			s_built = -1;
			return false;
		}
		show(movie, &pen->shape, false);
		INVOKE(movie, UI_ROOT, 0, "addChild", &pen->shape, 1);
		stage_note(UI_ROOT, &pen->shape);
		paint(movie, s_built);
	}
	if (s_built < PENS + TEXTS) return false;
	return true;
}

bool finder_star(void* movie, int row, bool on)
{
	if (s_built != PENS + TEXTS || (unsigned)row >= 18) return false;
	if (on != s_star[row]) {
		put(movie, &s_pen[STAR + row].shape, "x", 2838);
		put(movie, &s_pen[STAR + row].shape, "y", 604 + row * 64.0 + 32);
		show(movie, &s_pen[STAR + row].shape, on);
		s_star[row] = on;
	}
	return on;
}

static void draw_bar(void* movie, bool visible)
{
	static int rev, value, page, sel;
	int keys = g_kmUsed ? 1 + (g_spIn ? g_kmRide : 0) : 0; /* it keeps its value after getting out */
	if (visible == s_barOn && (!visible || (keys == s_keys && rev == g_rev && value == g_valRev && page == g_page && sel == g_sel))) return;
	rev = g_rev, value = g_valRev, page = g_page, sel = g_sel;
	s_barOn = visible;
	show(movie, &s_pen[BAR].shape, visible);
	show(movie, &s_text[R3_TEXT], visible);
	for (int i = 0; i < 3; ++i) {
		show(movie, &s_pen[ICON + i].shape, visible);
		show(movie, &s_text[NAME + i], visible);
	}
	if (!visible) return;
	static int keys_rev;
	if (keys != s_keys || (keys && keys_rev != g_rev)) {
		s_keys = keys;
		keys_rev = g_rev;
		for (int i = ICON; i <= ICON_LAST; ++i) {
			call(movie, &s_pen[i], "clear", 0, 0);
			paint(movie, i);
		}
	}
	show(movie, &s_text[R3_TEXT], !s_keys);
	int rows = page_items(page);
	double y = 604 + (rows < 18 ? rows : 18) * 64.0 + 75 + 18, wide[3], total = 0;
	bool able[3] = {finder_can_hotkey(page, sel), finder_can(page, sel), true};
	const char* name[3] = {"Hotkey", row_favorite(page, sel) ? "Unfavorite" : "Favorite", "Search"};
	put(movie, &s_pen[BAR].shape, "x", MENU_X);
	put(movie, &s_pen[BAR].shape, "y", y);
	for (int i = 0; i < 3; ++i) {
		write(movie, NAME + i, "left", 36, name[i], MENU_X, 260, y, BAR_H);
		wide[i] = width_of(movie, &s_text[NAME + i]);
		if (wide[i] < 40 || wide[i] > 250) wide[i] = 170;
		total += 48 + 12 + wide[i];
	}
	double gap = (MENU_W - total) / 4, x = MENU_X + gap;
	for (int i = 0; i < 3; ++i) {
		put(movie, &s_pen[ICON + i].shape, "x", x + 24);
		put(movie, &s_pen[ICON + i].shape, "y", y + BAR_H / 2);
		put(movie, &s_pen[ICON + i].shape, "alpha", able[i] ? 1 : 0.35);
		if (i == 2 && !s_keys) write(movie, R3_TEXT, "center", 25, "R3", x - 6, 60, y, BAR_H);
		put(movie, &s_text[NAME + i], "x", x + 48 + 12);
		put(movie, &s_text[NAME + i], "alpha", able[i] ? 1 : 0.35);
		x += 48 + 12 + wide[i] + gap;
	}
}

static void draw_keyboard(void* movie, bool visible)
{
	static int key, rev;
	if (visible == s_boardOn && (!visible || (key == g_kbKey && rev == g_rev))) return;
	bool fresh = visible != s_boardOn;
	s_boardOn = visible;
	if (fresh) {
		show(movie, &s_pen[BOARD].shape, visible);
		show(movie, &s_pen[CURSOR].shape, visible);
		for (int i = KB_TITLE; i <= KB_HELP; ++i) show(movie, &s_text[i], visible);
		for (int i = 0; i < 40; ++i) {
			if (!visible) {
				show(movie, &s_text[LETTER + i], false);
				continue;
			}
			const char* text = kKeys[i] == '&' ? "&amp;" : (const char[2]){kKeys[i], 0};
			write(movie, LETTER + i, "center", 42, text, KB_X + 10 + i % 10 * KEY, KEY, KEYS_Y + i / 10 * KEY, KEY);
		}
		if (visible) {
			write(movie, KB_TITLE, "center", 39, "Search", KB_X, KB_W, KB_Y, 64);
			write(movie, KB_HELP, "center", 32, g_kmUsed ? "Type on the keyboard     Enter  done" : "X  type     Square  delete     Triangle  space     Circle  done", KB_X, KB_W,
			      KEYS_Y + 4 * KEY, 70);
		}
	}
	if (!visible) return;
	key = g_kbKey;
	rev = g_rev;
	put(movie, &s_pen[CURSOR].shape, "x", KB_X + 14 + key % 10 * KEY);
	put(movie, &s_pen[CURSOR].shape, "y", KEYS_Y + 4 + key / 10 * KEY);
	char query[160], *out = query;
	for (const char* in = g_kbText; *in; ++in) {
		const char* piece = *in == '&' ? "&amp;" : (const char[2]){*in, 0};
		while (*piece) *out++ = *piece++;
	}
	*out++ = '_';
	*out = 0;
	write(movie, KB_QUERY, "left", 44, query, KB_X + 34, KB_W - 68, KB_Y + 78, 70);
}

static void draw_window(void* movie)
{
	if (s_window == g_hkShown) return;
	s_window = g_hkShown;
	int state = g_hkState;
	show(movie, &s_pen[WINDOW].shape, state != HK_OFF);
	for (int i = HK_TITLE; i <= HK_HELP; ++i) show(movie, &s_text[i], state != HK_OFF);
	if (state == HK_OFF) return;
	char held[160], help[160] = "Touchpad: cancel";
	write(movie, HK_TITLE, "center", 46, g_hkOpen ? "Menu buttons" : "Hotkey", HK_X, HK_W, HK_Y, 84);
	write(movie, HK_ROW, "center", 44, g_hkName, HK_X, HK_W, HK_Y + 104, 72);
	buttons_text(held, g_hkHeld);
	write(movie, HK_BIG, "center", 58, *held ? held : state == HK_DONE ? " " : "Press a button or a combination", HK_X, HK_W, HK_Y + 190, 110);
	if (g_hkOpen) {
		static const char usual[] = "Touchpad: back to L3 + Square";
		for (unsigned i = 0; i < sizeof usual; ++i) help[i] = usual[i];
	} else if (g_hkOld) {
		static const char lead[] = "Touchpad: remove ";
		for (unsigned i = 0; i < sizeof lead; ++i) help[i] = lead[i];
		buttons_text(help + sizeof lead - 1, g_hkOld);
	}
	write(movie, HK_HELP, "center", 38, g_hkNote[0] ? g_hkNote : help, HK_X, HK_W, HK_Y + 330, 80);
}

static void draw_toast(void* movie)
{
	static int seen;
	static int64_t end;
	int64_t now;
	if (seen != g_toastN) {
		seen = g_toastN;
		bool value = g_toastOn == 1;
		char text[128], *out = text;
		for (const char* in = g_toastText; *in; ++in) *out++ = *in;
		for (const char* in = g_toastOn == 2 ? "" : value ? "   on" : "   off"; *in; ++in) *out++ = *in;
		*out = 0;
		write(movie, TOAST_TEXT, "center", 42, text, 1220, 1400, TOAST_Y, 80);
		double w = width_of(movie, &s_text[TOAST_TEXT]);
		if (w < 40 || w > 1390) w = 700;
		Pen* pen = &s_pen[TOAST];
		call(movie, pen, "clear", 0, 0);
		box(movie, pen, DARK, 0.92, 1920 - w / 2 - 80, TOAST_Y, w + 120, 80, 80);
		box(movie, pen, value ? GREEN : GREY, 1, 1920 - w / 2 - 54, TOAST_Y + 26, 28, 28, 28);
		show(movie, &pen->shape, true);
		end = finder_ms() + 1600;
		s_toastOn = true;
	} else if (s_toastOn && ((now = finder_ms()) >= end || end - now > 5000)) {
		show(movie, &s_pen[TOAST].shape, false);
		show(movie, &s_text[TOAST_TEXT], false);
		s_toastOn = false;
	}
}

/* "Map" and a ring that fills while the touchpad is held.  Each step adds its piece of the ring. */
static void draw_hold(void* movie)
{
	static int drawn = -1; /* pieces of the ring; -1 nothing is shown */
	int now = g_tpRing > 0 ? (g_tpRing < 100 ? g_tpRing : 100) * RING_STEPS / 100 : -1;
	if (!s_holdOn) drawn = -1;
	if (now == drawn) return;
	Pen* ring = &s_pen[HOLD_RING];
	if (now < 0 || drawn < 0 || now < drawn) {
		call(movie, ring, "clear", 0, 0);
		drawn = 0;
	}
	if (now < 0 || !s_holdOn) {
		if (now >= 0) write(movie, HOLD_TEXT, "center", 56, "Map", RING_X - 216, 150, RING_Y - 45, 90);
		else show(movie, &s_text[HOLD_TEXT], false);
		show(movie, &s_pen[HOLD_BACK].shape, now >= 0);
		show(movie, &ring->shape, now >= 0);
		s_holdOn = now >= 0;
	}
	for (; drawn < now; ++drawn) {
		/* from the top, clockwise, 6 degrees each; reaches 1.8 under the next one, so that no seam shows */
		float a = 0, b = -1;
		for (int i = 0; i < drawn; ++i) {
			float turned = a * 0.99452190f - b * 0.10452846f;
			b = a * 0.10452846f + b * 0.99452190f;
			a = turned;
		}
		float c = a * 0.99074784f - b * 0.13571557f, d = a * 0.13571557f + b * 0.99074784f;
		const float x = (float)RING_X, y = (float)RING_Y;
		const float piece[4][2] = {{x + 56 * a, y + 56 * b}, {x + 56 * c, y + 56 * d}, {x + 46 * c, y + 46 * d}, {x + 46 * a, y + 46 * b}};
		poly(movie, ring, 0xFFFFFF, piece, 4);
	}
	if (now < 0) drawn = -1;
}

void finder_draw(void* movie, bool visible)
{
	if (s_built != PENS + TEXTS) {
		if (!build(movie)) return;
		++g_rev; /* the rows make room for their stars */
	}
	bool window = g_hkState != HK_OFF;
	draw_bar(movie, visible);
	draw_keyboard(movie, visible && g_kbOpen && !window);
	draw_window(movie);
	draw_toast(movie);
	draw_hold(movie);
}
