/* Malice on the 0.8 base: live search.  A grid of letters beside the menu; every letter typed runs the menu's own
 * search over all its pages at once.  The grid takes the buttons away from the menu while it is open.  Game
 * 01.003.001 only.  GPL-3.  Grid as in Malice's finder_ui.c. */
#include <stdbool.h>
#include <stdint.h>

typedef struct UiValue {
	uint64_t reserved0, reserved1, reserved2;
	uint32_t type, padding;
	uint64_t value, extra;
} UiValue;
typedef bool (*UiMemberFn)(void* movie, uintptr_t object, const char* name, UiValue* value, int zero, int zero2);
typedef bool (*UiCreateFn)(void* movie, UiValue* out, const char* class_name, UiValue* args, int count, int zero);
typedef bool (*UiInvokeFn)(void* movie, uintptr_t object, void* reserved, const char* method, UiValue* args, int count);

extern uint8_t* loader_arguments;
extern int32_t is_menu_open, int_2f37f8, int_2f3800;
extern char typed_name_text[];
int64_t handle_menu_frame(uint64_t bits, uint64_t other, double amount);
int32_t g_typing; /* the letter grid is open */
int64_t malice_menu_keys(uint64_t bits, uint64_t other, double amount);
extern int32_t int_2f37f4; /* the menu sets it after a tap of R3: it wanted the PS5 keyboard */

static uint64_t s_game;
#define GET ((UiMemberFn)(s_game + 0x0335fd0))
#define SET ((UiMemberFn)(s_game + 0x1e6a0c0))
#define CREATE ((UiCreateFn)(s_game + 0x1e7b2b0))
#define INVOKE ((UiInvokeFn)(s_game + 0x239d040))
#define FIND ((UiCreateFn)(s_game + 0x8d43eb0))

/* The game keeps every object it hands out in a list through the UiValue itself: leave it before the value is reused. */
static void ui_drop(UiValue* v)
{
	if (!(v->type & 0x40) || v->reserved0 == UINT64_MAX || v->reserved1 == UINT64_MAX || !v->reserved0 || !v->reserved1) return;
	((uint64_t*)(uintptr_t)v->reserved1)[0] = v->reserved0;
	((uint64_t*)(uintptr_t)v->reserved0)[1] = v->reserved1;
	v->reserved0 = v->reserved1 = UINT64_MAX;
	v->type = 0;
}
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
	SET(movie, object->value, name, &v, 0, 0);
}

static UiValue s_root, s_panel, s_mark, s_pen, s_query, s_one;

static bool object(void* movie, UiValue* out, UiValue* parent, const char* class_name)
{
	*out = make(0, 0);
	if (!CREATE(movie, out, class_name, 0, 0, 0) || !out->type) return false;
	INVOKE(movie, parent->value, 0, "addChild", out, 1);
	return true;
}
static bool shape(void* movie, UiValue* out, UiValue* parent, UiValue* pen)
{
	ui_drop(pen);
	*pen = make(0, 0);
	return object(movie, out, parent, "flash.display.Shape") && GET(movie, out->value, "graphics", pen, 0, 0) && pen->type;
}
static void say(void* movie, UiValue* field, const char* text)
{
	static char html[160];
	char* o = html;
	for (const char* p = "<p align=\"center\"><font face=\"$font30\" size=\"44\" color=\"#FFFFFF\">"; *p;) *o++ = *p++;
	for (const char* p = text; *p && o < html + 140; ++p) {
		if (*p == '&')
			for (const char* a = "&amp;"; *a;) *o++ = *a++;
		else
			*o++ = *p;
	}
	for (const char* p = "</font></p>"; *p;) *o++ = *p++;
	*o = 0;
	UiValue v = make(6, (uint64_t)(uintptr_t)html);
	SET(movie, field->value, "htmlText", &v, 0, 0);
}
static void shown(void* movie, UiValue* object, bool on)
{
	UiValue v = make(2, on);
	if (object->type) SET(movie, object->value, "visible", &v, 0, 0);
}

#define KEY 80.0
#define X 1936.0
#define Y 367.0
#define W 820.0
#define KEYS_Y (Y + 160)
static const char kKeys[41] = "1234567890QWERTYUIOPASDFGHJKL'ZXCVBNM-&.";
static int32_t s_key, s_length, s_changed;
static char s_text[28];

static void box(void* movie, int color, double alpha, double x, double y, double w, double h)
{
	UiValue fill[2] = {num(color), num(alpha)}, round[6] = {num(x), num(y), num(w), num(h), num(16), num(16)};
	INVOKE(movie, s_pen.value, 0, "beginFill", fill, 2);
	INVOKE(movie, s_pen.value, 0, "drawRoundRect", round, 6);
	INVOKE(movie, s_pen.value, 0, "endFill", 0, 0);
}
static bool build(void* movie)
{
	ui_drop(&s_root);
	s_root = make(0, 0);
	if (!FIND(movie, &s_root, "root", 0, 0, 0) || !s_root.type) return false;
	ui_drop(&s_panel);
	if (!object(movie, &s_panel, &s_root, "flash.display.Sprite") || !shape(movie, &s_one, &s_panel, &s_pen)) return false;
	box(movie, 0x0C0C10, 0.92, X, Y, W, 500);
	box(movie, 0x1C1C22, 1, X + 14, Y + 70, W - 28, 74);
	for (int k = 0; k < 40; ++k) box(movie, 0x26262E, 1, X + 14 + k % 10 * KEY, KEYS_Y + k / 10 * KEY + 4, KEY - 8, KEY - 8);
	ui_drop(&s_one);
	if (!shape(movie, &s_mark, &s_panel, &s_pen)) return false;
	box(movie, 0xD61F3A, 1, 0, 0, KEY - 8, KEY - 8);
	ui_drop(&s_pen);
	for (int i = 0; i < 41; ++i) {
		UiValue* field = i < 40 ? &s_one : &s_query;
		ui_drop(field);
		if (!object(movie, field, &s_panel, "flash.text.TextField")) return false;
		UiValue yes = make(2, 1);
		SET(movie, field->value, "embedFonts", &yes, 0, 0);
		put(movie, field, "x", i < 40 ? X + 10 + i % 10 * KEY : X + 24);
		put(movie, field, "y", i < 40 ? KEYS_Y + i / 10 * KEY + 14 : Y + 78);
		put(movie, field, "width", i < 40 ? KEY : W - 48);
		put(movie, field, "height", 64);
		const char letter[2] = {i < 40 ? kKeys[i] : 0, 0};
		say(movie, field, letter);
	}
	ui_drop(&s_one);
	return true;
}

/* Called where the menu draws. */
void malice_grid(uint8_t* hud)
{
	static void* known;
	static int32_t built, on, key;
	uint8_t* holder = hud ? *(uint8_t**)(hud + 0xc0) : 0;
	void* movie = holder ? *(void**)(holder + 0x18) : 0;
	if (!loader_arguments || !movie) return;
	s_game = *(volatile uint64_t*)(loader_arguments + 16);
	if (movie != known) known = movie, built = on = 0;
	int32_t want = g_typing && is_menu_open;
	if (!want && !on) return;
	if (want && !built) {
		if (!build(movie)) {
			g_typing = 0;
			return;
		}
		built = 1, on = 0;
	}
	if (want != on) {
		on = want, key = -1, s_changed = 1;
		shown(movie, &s_panel, on);
		if (!on) return;
	}
	if (key != s_key) {
		key = s_key;
		put(movie, &s_mark, "x", X + 14 + key % 10 * KEY);
		put(movie, &s_mark, "y", KEYS_Y + key / 10 * KEY + 4);
	}
	if (s_changed) s_changed = 0, say(movie, &s_query, s_length ? s_text : "type to search");
}

/* In place of the menu's handling of its buttons (one call goes here). */
int64_t malice_buttons(uint64_t bits, uint64_t other, double amount)
{
	static uint64_t before;
	static int32_t was, closed;
	uint64_t now = bits | other, press = now & ~before;
	before = now;
	if (closed) { /* the button that closed the grid is not for the menu: wait until it is let go */
		if (now & 0xFFFF) return handle_menu_frame(0, 0, amount);
		closed = 0;
	}
	if (!g_typing || !is_menu_open) {
		was = 0;
		if (!is_menu_open) g_typing = 0;
		int64_t out = malice_menu_keys(bits, other, amount);
		if (int_2f37f4) int_2f37f4 = 0, g_typing = 1;
		return out;
	}
	if (!was) { /* just opened: a fresh text */
		was = 1, s_length = 0, s_text[0] = 0, s_key = 10, s_changed = 1;
		return handle_menu_frame(0, 0, amount);
	}
	int typed = 0;
	if (press & 0x80) s_key = s_key % 10 ? s_key - 1 : s_key + 9;
	if (press & 0x20) s_key = s_key % 10 == 9 ? s_key - 9 : s_key + 1;
	if (press & 0x10) s_key = (s_key + 30) % 40;
	if (press & 0x40) s_key = (s_key + 10) % 40;
	if (press & 0x4000 && s_length < 24) s_text[s_length++] = kKeys[s_key], typed = 1;
	if (press & 0x1000 && s_length && s_length < 24) s_text[s_length++] = ' ', typed = 1;
	if (press & 0x8000 && s_length) --s_length, typed = 1;
	if (press & 0x2004) g_typing = 0, was = 0, closed = 1; /* Circle or R3 */
	if (typed) {
		s_text[s_length] = 0;
		s_changed = 1;
		if (s_length) { /* the menu's own search over everything, as if the text had just been entered */
			for (int i = 0; i <= s_length; ++i) typed_name_text[i] = s_text[i];
			int_2f3800 = 0;
			int_2f37f8 = 1;
		}
	}
	return handle_menu_frame(0, 0, amount);
}
