/* On/off rows: a pill with a dial that slides from left (off, grey) to right (on, green).
 * Drawn once per row with the same Scaleform calls the scroll bar uses, then only moved and faded. */
#include "gfx.h"
#include "globals.h"
#include "layout.h"

#define ROWS 18
#define WIDTH 78.0
#define HEIGHT 40.0
#define DIAL 32.0
#define LEFT (3591.0 - WIDTH)
#define FIRST_ROW 604.0
#define SLIDE_US 170000

#define SW_OFF 0x5C5C66
#define SW_ON 0x2EBD59
#define SW_EDGE 0x0A0A0A
#define SW_DIAL 0xFFFFFF

enum { GREY, GREEN, KNOB, PARTS };
static struct {
	UiValue part[PARTS];
	const int32_t* value; /* whose switch this row shows; 0 = hidden */
	bool on;
	float from, at; /* 0 off .. 1 on */
	int64_t begun;  /* 0 = standing still */
} s_row[ROWS];
static bool s_ready;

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
static void put(void* movie, UiValue* object, const char* name, UiValue v)
{
	((UiMemberFn)(uintptr_t)GAME_UI_SET_MEMBER)(movie, object->value, name, &v, 0, 0);
}
static void pill(void* movie, UiValue* graphics, int color, double alpha, double x, double y, double w, double h)
{
	UiInvokeFn invoke = (UiInvokeFn)(uintptr_t)GAME_UI_INVOKE_METHOD;
	UiValue fill[2] = {num(color), num(alpha)};
	UiValue shape[6] = {num(x), num(y), num(w), num(h), num(h), num(h)};
	invoke(movie, graphics->value, 0, "beginFill", fill, 2);
	invoke(movie, graphics->value, 0, "drawRoundRect", shape, 6);
	invoke(movie, graphics->value, 0, "endFill", 0, 0);
}
static int64_t now_us(void)
{
	int64_t tv[2] = {0};
	if (!g_fnGettimeofday || ((int (*)(int64_t*, void*))g_fnGettimeofday)(tv, 0)) return 0;
	return tv[0] * 1000000 + tv[1];
}

void switches_init(void* movie)
{
	s_ready = false;
	bool good = true;
	for (int row = 0; row < ROWS; ++row) {
		s_row[row].value = 0;
		s_row[row].begun = 0;
		for (int i = 0; i < PARTS; ++i) {
			UiValue *part = &s_row[row].part[i], graphics = make(0, 0);
			*part = make(0, 0);
			if (!((UiCreateFn)(uintptr_t)GAME_UI_CREATE_OBJECT)(movie, part, "flash.display.Shape", 0, 0, 0) ||
			    !((UiMemberFn)(uintptr_t)GAME_UI_GET_MEMBER)(movie, part->value, "graphics", &graphics, 0, 0) ||
			    !graphics.type) {
				good = false;
				continue;
			}
			put(movie, part, "visible", make(2, 0));
			if (i == GREY) pill(movie, &graphics, SW_EDGE, 0.45, -2, -2, WIDTH + 4, HEIGHT + 4);
			if (i == KNOB)
				pill(movie, &graphics, SW_DIAL, 1, 0, 0, DIAL, DIAL);
			else
				pill(movie, &graphics, i == GREY ? SW_OFF : SW_ON, 1, 0, 0, WIDTH, HEIGHT);
			ui_drop(&graphics);
			double inset = i == KNOB ? (HEIGHT - DIAL) / 2 : 0;
			put(movie, part, "x", num(LEFT + inset));
			put(movie, part, "y", num(FIRST_ROW + row * 64.0 + (64.0 - HEIGHT) / 2 + inset));
			((UiInvokeFn)(uintptr_t)GAME_UI_INVOKE_METHOD)(movie, UI_ROOT, 0, "addChild", part, 1);
			stage_note(UI_ROOT, part);
		}
	}
	s_ready = good;
}

bool switches_ready(void)
{
	return s_ready;
}

static void pose(void* movie, int row, float at)
{
	s_row[row].at = at;
	put(movie, &s_row[row].part[GREEN], "alpha", num(at));
	put(movie, &s_row[row].part[KNOB], "x", num(LEFT + (HEIGHT - DIAL) / 2 + at * (WIDTH - HEIGHT)));
}

/* value = 0 hides the row's switch.  A change on the same setting slides; anything else just appears. */
void switch_row(void* movie, int row, const int32_t* value)
{
	if (!s_ready || (unsigned)row >= ROWS) return;
	const int32_t* before = s_row[row].value;
	s_row[row].value = value;
	if (!value) {
		if (before)
			for (int i = 0; i < PARTS; ++i) put(movie, &s_row[row].part[i], "visible", make(2, 0));
		return;
	}
	bool on = *value != 0;
	if (before == value) {
		if (on == s_row[row].on) return;
		s_row[row].on = on;
		s_row[row].from = s_row[row].at;
		s_row[row].begun = now_us();
		if (!s_row[row].begun) pose(movie, row, on);
		return;
	}
	s_row[row].on = on;
	s_row[row].begun = 0;
	pose(movie, row, on);
	if (!before)
		for (int i = 0; i < PARTS; ++i) put(movie, &s_row[row].part[i], "visible", make(2, 1));
}

/* This runs many times per picture: move at most every 8 ms, and only what is sliding. */
void switches_tick(void* movie)
{
	static int64_t last;
	bool any = false;
	for (int row = 0; row < ROWS; ++row) any |= s_row[row].begun != 0;
	if (!any || !s_ready) return;
	int64_t now = now_us();
	if (now - last >= 0 && now - last < 8000) return;
	last = now;
	for (int row = 0; row < ROWS; ++row) {
		if (!s_row[row].begun) continue;
		int64_t past = now - s_row[row].begun;
		float to = s_row[row].on;
		if (!s_row[row].value || past < 0 || past >= SLIDE_US) {
			s_row[row].begun = 0;
			pose(movie, row, to);
			continue;
		}
		float t = (float)past / SLIDE_US;
		t = t * t * (3.0f - 2.0f * t);
		pose(movie, row, s_row[row].from + (to - s_row[row].from) * t);
	}
}
