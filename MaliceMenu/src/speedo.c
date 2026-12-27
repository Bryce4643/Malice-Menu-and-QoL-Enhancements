/* The speedometer: two texts on the stage, changed only when the number does. */
#include "gfx.h"
#include "globals.h"
#include "items.h"
#include "layout.h"
#include "../../MalicePlugins/src/host.h"

static UiValue s_number, s_unit, s_fps;
static int s_drawn = -1;
static bool s_fpsShown;
static UiValue s_text[PLUGIN_TEXTS];
static uint32_t s_seen[PLUGIN_TEXTS];
static bool s_on[PLUGIN_TEXTS];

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
	for (int i = 0; i < PLUGIN_TEXTS; ++i) {
		s_text[i].type = 0; /* made when a plugin first uses it */
		s_seen[i] = s_on[i] = 0;
	}
}

/* The texts plugins put on the screen. x and y go from 0 to 1, the text's middle is at y. */
void texts_draw(void* movie)
{
	const HostText* text = plugin_texts();
	bool playing = text && !g_ui_active;
	for (int i = 0; i < PLUGIN_TEXTS; ++i) {
		const HostText* t = text + i;
		uint32_t change = text ? __atomic_load_n(&t->change, __ATOMIC_ACQUIRE) : 0;
		bool on = playing && t->slot >= 0 && t->text[0];
		if (on && (change != s_seen[i] || !s_text[i].type)) {
			static const char hex[] = "0123456789ABCDEF";
			static const char* const align[3] = {"left", "center", "right"};
			char html[512], colored[176] = "<font color=\"#";
			int n = 14, a = t->align < 3 ? t->align : 0;
			for (int k = 20; k >= 0; k -= 4) colored[n++] = hex[t->color >> k & 15];
			colored[n++] = '"', colored[n++] = '>';
			for (int k = 0; k < (int)sizeof t->text - 1 && t->text[k]; ++k) colored[n++] = t->text[k];
			for (const char* end = "</font>"; *end;) colored[n++] = *end++;
			colored[n] = 0;
			if (!s_text[i].type) new_field(movie, &s_text[i]);
			if (!s_text[i].type) continue;
			html_c(html, align[a], g_font[2], t->size, colored);
			double high = t->size * 1.7;
			center_text(movie, &s_text[i], html, t->x * 3840.0 - a * 1600.0, 3200, t->y * 2160.0 - high * 0.5, high);
			s_seen[i] = change;
		}
		if (on != s_on[i]) show(movie, &s_text[i], on);
		s_on[i] = on;
	}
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
