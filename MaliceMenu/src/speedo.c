/* The speedometer: two texts on the stage, changed only when the number does. */
#include "gfx.h"
#include "globals.h"
#include "items.h"
#include "layout.h"

static UiValue s_number, s_unit, s_fps;
static int s_drawn = -1;
static bool s_fpsShown;

static void show(void* movie, UiValue* field, bool on)
{
	UiValue v = {UINT64_MAX, UINT64_MAX, 0, 2, 0, on, 0};
	((UiMemberFn)(uintptr_t)GAME_UI_SET_MEMBER)(movie, field->value, "visible", &v, 0, 0);
}

void speedo_init(void* movie)
{
	s_drawn = -1;
	new_field(movie, &s_number);
	new_field(movie, &s_unit);
	new_field(movie, &s_fps);
	s_fpsShown = false;
}

void speedo_draw(void* movie)
{
	static const double x[3] = {2804, 1517, 1517}, y[3] = {1880, 1880, 60};
	if (!s_number.type || !s_unit.type) return;
	bool on = g_spOn && g_spIn && !g_ui_active;
	int place = (unsigned)g_spPlace < 3 ? g_spPlace : 0;
	int now = on ? g_spNow * 16 + place * 2 + (g_spUnit & 1) : -2;
	if (now == s_drawn) return;
	if (on) {
		char html[512], text[16];
		layout_iapp(text, g_spNow);
		html_c(html, "center", g_font[2], 104, text);
		center_text(movie, &s_number, html, x[place], 805, y[place], 130);
		html_c(html, "center", g_font[2], 39, g_spUnit & 1 ? "MPH" : "KM/H");
		center_text(movie, &s_unit, html, x[place], 805, y[place] + 125, 64);
	}
	if (on != (s_drawn >= 0) || s_drawn == -1) {
		show(movie, &s_number, on);
		show(movie, &s_unit, on);
	}
	s_drawn = now;
}

/* Frames per second over each half second.  This runs many times per picture; the game's clock
 * moves once per picture (and stands still while paused: the last number stays). */
void fps_draw(void* movie)
{
	static int64_t since;
	static int frames;
	static uint32_t clock;
	if (!s_fps.type) return;
	if (!g_fpsOn) {
		if (s_fpsShown) show(movie, &s_fps, false);
		s_fpsShown = false;
		since = 0;
		return;
	}
	int64_t tv[2] = {0};
	if (!g_fnGettimeofday || ((int (*)(int64_t*, void*))g_fnGettimeofday)(tv, 0)) return;
	int64_t now = tv[0] * 1000000 + tv[1], past = now - since;
	uint32_t ms = *(volatile uint32_t*)(uintptr_t)(MALICE_GAME_BASE + UINT64_C(0xe6b5d30));
	if (ms == clock) return; /* only at the start of a picture, so that whole ones are counted */
	clock = ms;
	++frames;
	if (past >= 0 && past < 500000) return;
	if (since && past > 0 && past < 2000000) {
		char html[512], text[24];
		int tenths = (int)(((int64_t)frames * 10000000 + past / 2) / past);
		char* end = layout_iapp(text, tenths / 10);
		*end++ = '.';
		end = layout_iapp(end, tenths % 10);
		*end++ = ' ', *end++ = 'F', *end++ = 'P', *end++ = 'S', *end = 0;
		html_c(html, "left", g_font[2], 39, text);
		center_text(movie, &s_fps, html, 60, 500, 40, 64);
		if (!s_fpsShown) show(movie, &s_fps, true);
		s_fpsShown = true;
		g_lkLog[10] = tenths;
	}
	since = now;
	frames = 0;
}
