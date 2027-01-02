/* Malice on the 0.8 base: the bar under the menu, as in Malice: what Square does on this row, and R3 for the search.
 * Game 01.003.001 only.  GPL-3. */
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
extern int32_t is_menu_open, menu_page_number, selected_menu_row;
extern double menu_first_row_position, menu_row_height[2];
extern const uint64_t pointer_2381d0[];
int64_t get_drawn_row_count(void);
int64_t get_menu_row(int64_t page, int32_t index, uint8_t* row, uint8_t* text);
int64_t is_row_bindable(uint8_t* row);
extern double menu_right_edge;
const char* malice_popup(void);

/* what can be done with the row that is picked, as the menu itself decides it */
int32_t malice_row_kind(void)
{
	static uint8_t row[64], text[256];
	if (!get_menu_row(menu_page_number, selected_menu_row, row, text)) return 0;
	if ((uint32_t)menu_page_number <= 0xFF && (pointer_2381d0[3 * menu_page_number] || menu_page_number == 79) &&
	    (int32_t)is_row_bindable(row))
		return 1;
	return row[2] == 16 || (row[2] == 25 && (menu_page_number == 39 || menu_page_number == 113)) ? 2 : 0;
}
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

static UiValue s_root, s_bar, s_shape, s_pen, s_hint[4], s_pop, s_popText;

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
static void shown(void* movie, UiValue* object, bool on)
{
	UiValue v = make(2, on);
	if (object->type) SET(movie, object->value, "visible", &v, 0, 0);
}
static void fill(void* movie, int color, double alpha, double x, double y, double w, double h, double round)
{
	UiValue paint[2] = {num(color), num(alpha)}, box[6] = {num(x), num(y), num(w), num(h), num(round), num(round)};
	INVOKE(movie, s_pen.value, 0, "beginFill", paint, 2);
	INVOKE(movie, s_pen.value, 0, "drawRoundRect", box, 6);
	INVOKE(movie, s_pen.value, 0, "endFill", 0, 0);
}
static void write(void* movie, UiValue* field, const char* text, int size, const char* align)
{
	static char html[160];
	char* o = html;
	const char* parts[] = {"<p align=\"", align, "\"><font face=\"$font30\" size=\"", size == 36 ? "36" : "24",
	                       "\" color=\"#FFFFFF\">", text, "</font></p>"};
	for (int i = 0; i < 7; ++i)
		for (const char* p = parts[i]; *p;) *o++ = *p++;
	*o = 0;
	UiValue v = make(6, (uint64_t)(uintptr_t)html);
	SET(movie, field->value, "htmlText", &v, 0, 0);
}
#define TALL 72.0
static void triangle(void* movie, int color, double x, double y, double r)
{
	UiValue paint[2] = {num(color), num(1)};
	INVOKE(movie, s_pen.value, 0, "beginFill", paint, 2);
	for (int i = 0; i < 4; ++i) {
		UiValue at[2] = {num(x + (i % 3 == 1 ? r : i % 3 == 2 ? -r : 0)), num(y + (i % 3 ? r * 0.77 : -r))};
		INVOKE(movie, s_pen.value, 0, i ? "lineTo" : "moveTo", at, 2);
	}
	INVOKE(movie, s_pen.value, 0, "endFill", 0, 0);
}
static bool build(void* movie, double width)
{
	ui_drop(&s_root);
	s_root = make(0, 0);
	if (!FIND(movie, &s_root, "root", 0, 0, 0) || !s_root.type) return false;
	ui_drop(&s_bar);
	if (!object(movie, &s_bar, &s_root, "flash.display.Sprite") || !shape(movie, &s_shape, &s_bar, &s_pen)) return false;
	double first = 52, second = width * 0.36, third = width * 0.72;
	fill(movie, 0x0C0C10, 0.92, 0, 0, width, TALL, 24);
	fill(movie, 0x2C2C36, 1, first, 12, 48, 48, 48);
	fill(movie, 0xE58FC1, 1, first + 13, 25, 22, 22, 3); /* square */
	fill(movie, 0x2C2C36, 1, first + 17, 29, 14, 14, 1);
	fill(movie, 0x2C2C36, 1, second, 12, 48, 48, 48);
	triangle(movie, 0x45CFB0, second + 24, 36, 13);
	triangle(movie, 0x2C2C36, second + 24, 37, 7);
	fill(movie, 0x2C2C36, 1, third, 12, 48, 48, 48);
	ui_drop(&s_pen);
	const double x[4] = {first + 60, third + 60, third - 6, second + 60}, y[4] = {13, 13, 21, 13}, w[4] = {190, 180, 60, 220};
	for (int i = 0; i < 4; ++i) {
		ui_drop(&s_hint[i]);
		if (!object(movie, &s_hint[i], &s_bar, "flash.text.TextField")) return false;
		UiValue yes = make(2, 1);
		SET(movie, s_hint[i].value, "embedFonts", &yes, 0, 0);
		put(movie, &s_hint[i], "x", x[i]);
		put(movie, &s_hint[i], "y", y[i]);
		put(movie, &s_hint[i], "width", w[i]);
		put(movie, &s_hint[i], "height", 56);
	}
	write(movie, &s_hint[0], "Hotkey", 36, "left");
	write(movie, &s_hint[3], "Favorite", 36, "left");
	write(movie, &s_hint[1], "Search", 36, "left");
	write(movie, &s_hint[2], "R3", 24, "center");
	/* the window that waits for a hotkey */
	ui_drop(&s_pop);
	if (!object(movie, &s_pop, &s_root, "flash.display.Sprite") || !shape(movie, &s_shape, &s_pop, &s_pen)) return false;
	fill(movie, 0x0C0C10, 0.96, 1320, 900, 1200, 220, 32);
	fill(movie, 0xD61F3A, 1, 1320, 900, 1200, 70, 32);
	ui_drop(&s_pen);
	for (int i = 0; i < 2; ++i) {
		UiValue* field = i ? &s_popText : &s_shape;
		ui_drop(field);
		if (!object(movie, field, &s_pop, "flash.text.TextField")) return false;
		UiValue yes = make(2, 1);
		SET(movie, field->value, "embedFonts", &yes, 0, 0);
		put(movie, field, "x", 1320);
		put(movie, field, "y", i ? 1005 : 912);
		put(movie, field, "width", 1200);
		put(movie, field, "height", 70);
		if (!i) write(movie, field, "Set hotkey", 36, "center");
	}
	shown(movie, &s_pop, false);
	return true;
}

/* Called where the menu draws. */
void malice_bar(uint8_t* hud)
{
	static void* known;
	static int32_t built, on, kind, failed, asking, said;
	static double at_x, at_y;
	uint8_t* holder = hud ? *(uint8_t**)(hud + 0xc0) : 0;
	void* movie = holder ? *(void**)(holder + 0x18) : 0;
	if (!loader_arguments || !movie) return;
	s_game = *(volatile uint64_t*)(loader_arguments + 16);
	if (movie != known) known = movie, built = on = failed = asking = 0;
	int32_t want = is_menu_open && !failed;
	if (!want && !on && !asking) return;
	if (want && !built) {
		if (!build(movie, 805)) {
			failed = 1;
			return;
		}
		built = 1, on = 0, kind = -1, at_x = at_y = -1;
	}
	const char* popup = want ? malice_popup() : 0;
	if ((popup != 0) != asking) asking = popup != 0, said = 0, shown(movie, &s_pop, asking);
	if (popup) { /* the text changes as buttons join: write it when its sum does */
		int32_t sum = 1;
		for (const char* p = popup; *p; ++p) sum = sum * 31 + *p;
		if (sum != said) said = sum, write(movie, &s_popText, popup, 36, "center");
	}
	if (want != on) {
		on = want;
		shown(movie, &s_bar, on);
	}
	if (!on) return;
	/* under the menu: its right edge moves as it slides in, and its footer is 75 points high */
	double x = menu_right_edge - 787;
	double y = menu_first_row_position + menu_row_height[1] * (double)(int32_t)get_drawn_row_count() + 75 + 18;
	if (x != at_x) at_x = x, put(movie, &s_bar, "x", x);
	if (y != at_y) at_y = y, put(movie, &s_bar, "y", y);
	int32_t now = malice_row_kind();
	if (now != kind) { /* the one that does nothing on this row is faint */
		kind = now;
		put(movie, &s_hint[0], "alpha", now == 1 ? 1 : 0.35);
		put(movie, &s_hint[3], "alpha", now ? 1 : 0.35);
	}
}
