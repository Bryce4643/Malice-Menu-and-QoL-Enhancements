/* The speedometer: two texts on the stage, changed only when the number does. */
#include "gfx.h"
#include "globals.h"
#include "items.h"
#include "layout.h"
#include "../../MalicePlugins/src/host.h"

static UiValue s_number, s_unit, s_fps;
static int s_drawn = -1;
static bool s_fpsShown;
#define EDGE 8 /* black ones all around it are the outline */
static uintptr_t s_text[PLUGIN_TEXTS][EDGE + 1]; /* the fields, 0 not made; the last one is the text itself */
static UiValue s_texts; /* they are all in here, so the stage has one thing to remember */
static uint32_t s_seen[PLUGIN_TEXTS], s_look[PLUGIN_TEXTS];
static float s_down[PLUGIN_TEXTS];
static bool s_on[PLUGIN_TEXTS];
static uint8_t s_edge[PLUGIN_TEXTS]; /* the glow it has */
static int s_glow = -1; /* the game makes glows: not tried, no, yes */
static UiValue s_boxes, s_pen; /* all panels are one drawing */
static uint32_t s_boxSeen;
static bool s_boxOn;

static void veh_stats_init(void* movie);
static void show(void* movie, UiValue* field, bool on)
{
	UiValue v = {UINT64_MAX, UINT64_MAX, 0, 2, 0, on, 0};
	((UiMemberFn)(uintptr_t)GAME_UI_SET_MEMBER)(movie, field->value, "visible", &v, 0, 0);
}

void speedo_init(void* movie)
{
	veh_stats_init(movie);
	s_drawn = -1;
	new_field(movie, &s_number);
	new_field(movie, &s_unit);
	new_field(movie, &s_fps);
	s_fpsShown = false;
	s_boxes.type = 0;
	s_texts.type = 0;
	s_boxOn = false;
	for (int i = 0; i < PLUGIN_TEXTS; ++i) {
		s_text[i][EDGE] = 0; /* made when a plugin first uses it */
		s_seen[i] = s_on[i] = s_edge[i] = 0;
	}
}

static void pen(void* movie, const char* method, const double* values, int count)
{
	UiValue args[6];
	for (int i = 0; i < count; ++i) {
		union {
			double d;
			uint64_t u;
		} bits = {.d = values[i]};
		args[i] = (UiValue){UINT64_MAX, UINT64_MAX, 0, 5, 0, bits.u, 0};
	}
	((UiInvokeFn)(uintptr_t)GAME_UI_INVOKE_METHOD)(movie, s_pen.value, 0, method, count ? args : 0, count);
}
/* The signs of the buttons, as shapes: nobody knows which signs the game's fonts have. */
static void outline(void* movie, const HostPanel* p, const float (*at)[2], int count)
{
	for (int i = 0; i <= count; ++i) {
		const float* q = at[i % count];
		pen(movie, i ? "lineTo" : "moveTo", (double[]){(p->x + p->wide * (0.5f + q[0])) * 3840.0, (p->y + p->high * (0.5f + q[1])) * 2160.0}, 2);
	}
}
/* The four keys of the D-pad, each pointing at the middle: the one to press is bright. */
static void dpad(void* movie, const HostPanel* p)
{
	static const float key[5][2] = {{-0.15f, -0.48f}, {0.15f, -0.48f}, {0.15f, -0.22f}, {0, -0.07f}, {-0.15f, -0.22f}};
	static const int8_t way[4][2] = {{0, 1}, {0, -1}, {1, 0}, {-1, 0}}; /* up, down, left, right */
	for (int k = 0; k < 4; ++k) {
		bool lit = p->shape == HOST_UP + k || (p->shape == HOST_UP_DOWN && k < 2);
		for (int edge = 1; edge >= 0; --edge) {
			float at[5][2];
			for (int i = 0; i < 5; ++i) {
				float x = key[i][0] * (edge ? 1.4f : 1), y = edge ? (key[i][1] + 0.29f) * 1.3f - 0.29f : key[i][1];
				at[i][0] = way[k][0] ? y * way[k][0] : x;
				at[i][1] = way[k][0] ? x : y * way[k][1];
			}
			pen(movie, "beginFill", (double[]){edge ? 0 : lit ? p->color : 0x5a5f68, p->alpha * 0.01}, 2);
			outline(movie, p, at, 5);
			pen(movie, "endFill", 0, 0);
		}
	}
}
static void fill(void* movie, const HostPanel* p, uint32_t color, const float (*at)[2], int count)
{
	pen(movie, "beginFill", (double[]){color, p->alpha * 0.01}, 2);
	outline(movie, p, at, count);
	pen(movie, "endFill", 0, 0);
}
static void ring(void* movie, const HostPanel* p, uint32_t color, float out, float in) /* in 0: a full one */
{
	float at[74][2], x = 1, y = 0;
	for (int n = 0; n < 37; ++n) { /* round, and back again along the inside */
		at[n][0] = x * out, at[n][1] = y * out;
		at[73 - n][0] = x * in, at[73 - n][1] = y * in;
		float turned = x * 0.98480775f - y * 0.17364818f;
		y = x * 0.17364818f + y * 0.98480775f;
		x = turned;
	}
	fill(movie, p, color, at, in > 0 ? 74 : 36);
}
static void arc(void* movie, const HostPanel* p, uint32_t color, float out, float in, int steps) /* from the top, 36 are all */
{
	float at[74][2], x = 0, y = -1;
	if (steps < 1) return;
	for (int n = 0; n <= steps; ++n) {
		at[n][0] = x * out, at[n][1] = y * out;
		at[2 * steps + 1 - n][0] = x * in, at[2 * steps + 1 - n][1] = y * in;
		float turned = x * 0.98480775f - y * 0.17364818f;
		y = x * 0.17364818f + y * 0.98480775f;
		x = turned;
	}
	fill(movie, p, color, at, 2 * steps + 2);
}
/* The buttons beside the game's own prompts, measured in a picture of them: a thin black edge, a light disc, a black sign. */
static void key(void* movie, const HostPanel* p)
{
	if (p->shape == HOST_KEY_HELD) {
		int steps = p->round >= 100 ? 36 : p->round * 36 / 100;
		HostPanel empty = *p;
		empty.alpha = (uint8_t)(p->alpha * 45 / 100);
		ring(movie, &empty, 0, 0.5f, 0.345f);
		arc(movie, p, 0, 0.5f, 0.345f, steps);
		arc(movie, p, p->color, 0.470f, 0.379f, steps);
		return;
	}
	if (p->shape == HOST_KEY_CAP) {
		/* L2 as the game draws it, traced from a picture: letters of a font would look different */
		static const float cap[14][2] = {{-0.5f, 0.5f}, {-0.5f, -0.19f}, {-0.481f, -0.28f}, {-0.43f, -0.366f}, {-0.36f, -0.43f}, {-0.27f, -0.48f}, {-0.17f, -0.5f}, {0.17f, -0.5f}, {0.27f, -0.48f}, {0.36f, -0.43f}, {0.43f, -0.366f}, {0.481f, -0.28f}, {0.5f, -0.19f}, {0.5f, 0.5f}};
		static const float ell[6][2] = {{-0.333f, -0.217f}, {-0.235f, -0.217f}, {-0.235f, 0.146f}, {-0.044f, 0.146f}, {-0.044f, 0.217f}, {-0.333f, 0.217f}};
		static const float two[27][2] = {{0.073f, -0.067f}, {-0.01f, -0.1f}, {0.013f, -0.154f}, {0.054f, -0.198f}, {0.108f, -0.221f}, {0.163f, -0.227f}, {0.225f, -0.219f}, {0.277f, -0.192f}, {0.31f, -0.148f}, {0.319f, -0.096f}, {0.31f, -0.044f}, {0.283f, 0.004f}, {0.244f, 0.05f}, {0.146f, 0.146f}, {0.342f, 0.146f}, {0.342f, 0.217f}, {-0.006f, 0.217f}, {-0.006f, 0.16f}, {0.177f, -0.019f}, {0.204f, -0.05f}, {0.219f, -0.079f}, {0.221f, -0.102f}, {0.215f, -0.127f}, {0.196f, -0.144f}, {0.16f, -0.15f}, {0.121f, -0.142f}, {0.094f, -0.117f}};
		float inner[14][2];
		for (int i = 0; i < 14; ++i) inner[i][0] = cap[i][0] * 0.9f, inner[i][1] = cap[i][1] * 0.9f;
		fill(movie, p, p->color, cap, 14);
		fill(movie, p, 0xffffff, inner, 14);
		fill(movie, p, p->color, ell, 6);
		fill(movie, p, p->color, two, 27);
		return;
	}
	ring(movie, p, 0, 0.5f, 0);
	ring(movie, p, p->color, 0.46f, 0);
	if (p->shape == HOST_KEY_CROSS) {
		for (int way = -1; way <= 1; way += 2) {
			const float bar[4][2] = {{way * -0.27f, -0.207f}, {way * -0.207f, -0.27f}, {way * 0.27f, 0.207f}, {way * 0.207f, 0.27f}};
			fill(movie, p, 0, bar, 4);
		}
	} else if (p->shape == HOST_KEY_CIRCLE)
		ring(movie, p, 0, 0.325f, 0.24f);
	else if (p->shape == HOST_KEY_SQUARE) {
		static const float box[10][2] = {{-0.28f, -0.28f}, {0.28f, -0.28f}, {0.28f, 0.28f}, {-0.28f, 0.28f}, {-0.28f, -0.28f},
		                                 {-0.195f, -0.195f}, {-0.195f, 0.195f}, {0.195f, 0.195f}, {0.195f, -0.195f}, {-0.195f, -0.195f}};
		fill(movie, p, 0, box, 10);
	} else {
		static const float tri[8][2] = {{0, -0.33f}, {0.30f, 0.19f}, {-0.30f, 0.19f}, {0, -0.33f}, {0, -0.17f}, {-0.155f, 0.105f}, {0.155f, 0.105f}, {0, -0.17f}};
		fill(movie, p, 0, tri, 8);
	}
}
static void fade(void* movie, const HostPanel* p)
{
	for (int i = 0; i < 24; ++i) {
		pen(movie, "beginFill", (double[]){p->color, p->alpha * 0.01 * (i + 1) / 24}, 2);
		pen(movie, "drawRect", (double[]){(p->x + p->wide * i / 24) * 3840.0, p->y * 2160.0, p->wide * 160.0, p->high * 2160.0}, 4);
		pen(movie, "endFill", 0, 0);
	}
}
static void sign(void* movie, const HostPanel* p)
{
	float at[50][2];
	if (p->shape == HOST_FADE) {
		fade(movie, p);
		return;
	}
	if (p->shape >= HOST_KEY_CROSS) {
		key(movie, p);
		return;
	}
	if (p->shape == HOST_CROSS) {
		for (int way = -1; way <= 1; way += 2) {
			const float bar[4][2] = {{way * -0.36f, -0.26f}, {way * -0.26f, -0.36f}, {way * 0.36f, 0.26f}, {way * 0.26f, 0.36f}};
			pen(movie, "beginFill", (double[]){p->color, p->alpha * 0.01}, 2);
			outline(movie, p, bar, 4);
			pen(movie, "endFill", 0, 0);
		}
		return;
	}
	if (p->shape != HOST_RING) {
		dpad(movie, p);
		return;
	}
	int n = 0;
	{ /* round, and back again along the inside */
		float x = 0.36f, y = 0;
		for (; n < 25; ++n) {
			at[n][0] = x, at[n][1] = y;
			at[49 - n][0] = x * 0.72f, at[49 - n][1] = y * 0.72f;
			float turned = x * 0.9659258f - y * 0.2588190f;
			y = x * 0.2588190f + y * 0.9659258f;
			x = turned;
		}
		n = 50;
	}
	pen(movie, "beginFill", (double[]){p->color, p->alpha * 0.01}, 2);
	outline(movie, p, at, n);
	pen(movie, "endFill", 0, 0);
}
/* The boxes behind them: made before the first text, so that they lie under all of them. */
static void panels_draw(void* movie, bool playing)
{
	uint32_t change;
	const HostPanel* p = plugin_panels(&change);
	bool any = false;
	for (int i = 0; p && i < PLUGIN_PANELS; ++i) any |= p[i].slot >= 0;
	if (!s_boxes.type) {
		s_boxes = s_pen = (UiValue){UINT64_MAX, UINT64_MAX, 0, 0, 0, 0, 0};
		if (!((UiCreateFn)(uintptr_t)GAME_UI_CREATE_OBJECT)(movie, &s_boxes, "flash.display.Shape", 0, 0, 0) ||
		    !((UiMemberFn)(uintptr_t)GAME_UI_GET_MEMBER)(movie, s_boxes.value, "graphics", &s_pen, 0, 0))
			s_pen.type = 0;
		show(movie, &s_boxes, false);
		((UiInvokeFn)(uintptr_t)GAME_UI_INVOKE_METHOD)(movie, UI_ROOT, 0, "addChild", &s_boxes, 1);
		stage_note(UI_ROOT, &s_boxes);
		s_boxSeen = change - 1;
	}
	any &= playing && s_pen.type;
	if (any && change != s_boxSeen) {
		s_boxSeen = change;
		pen(movie, "clear", 0, 0);
		for (int i = 0; i < PLUGIN_PANELS; ++i) {
			if (p[i].slot < 0 || !p[i].alpha || !(p[i].wide > 0) || !(p[i].high > 0)) continue;
			if (p[i].shape) {
				if (p[i].color == 0xffffff && (p[i].shape == HOST_CROSS || p[i].shape == HOST_RING)) { /* a larger black one under it is its edge */
					HostPanel edge = p[i];
					edge.x -= edge.wide * 0.18f, edge.y -= edge.high * 0.18f;
					edge.wide *= 1.36f, edge.high *= 1.36f;
					edge.color = 0;
					sign(movie, &edge);
				}
				sign(movie, &p[i]);
				continue;
			}
			pen(movie, "beginFill", (double[]){p[i].color, p[i].alpha * 0.01}, 2);
			pen(movie, "drawRoundRect", (double[]){p[i].x * 3840.0, p[i].y * 2160.0, p[i].wide * 3840.0, p[i].high * 2160.0, p[i].round, p[i].round}, 6);
			pen(movie, "endFill", 0, 0);
		}
	}
	if (any != s_boxOn) show(movie, &s_boxes, any);
	s_boxOn = any;
}

static void number(void* movie, uintptr_t field, const char* name, double value)
{
	union {
		double d;
		uint64_t u;
	} bits = {.d = value};
	UiValue v = {UINT64_MAX, UINT64_MAX, 0, 5, 0, bits.u, 0};
	((UiMemberFn)(uintptr_t)GAME_UI_SET_MEMBER)(movie, field, name, &v, 0, 0);
}
static void show_text(void* movie, uintptr_t field, bool on)
{
	UiValue v = {.value = field};
	if (field) show(movie, &v, on);
}
static void put_text(void* movie, uintptr_t field, const char* html, double x, double y, double high)
{
	UiValue v = {.value = field};
	if (field) center_text(movie, &v, html, x, 3200, y, high);
}
static void text_field(void* movie, UiValue* field)
{
	UiValue yes = {UINT64_MAX, UINT64_MAX, 0, 2, 0, 1, 0};
	if (!s_texts.type) {
		s_texts = (UiValue){UINT64_MAX, UINT64_MAX, 0, 0, 0, 0, 0};
		if (((UiCreateFn)(uintptr_t)GAME_UI_CREATE_OBJECT)(movie, &s_texts, "flash.display.Sprite", 0, 0, 0)) {
			((UiInvokeFn)(uintptr_t)GAME_UI_INVOKE_METHOD)(movie, UI_ROOT, 0, "addChild", &s_texts, 1);
			stage_note(UI_ROOT, &s_texts);
		}
	}
	*field = (UiValue){UINT64_MAX, UINT64_MAX, 0, 0, 0, 0, 0};
	if (!s_texts.type || !((UiCreateFn)(uintptr_t)GAME_UI_CREATE_OBJECT)(movie, field, "flash.text.TextField", 0, 0, 0)) return;
	((UiMemberFn)(uintptr_t)GAME_UI_SET_MEMBER)(movie, field->value, "embedFonts", &yes, 0, 0);
	show(movie, field, false);
	((UiInvokeFn)(uintptr_t)GAME_UI_INVOKE_METHOD)(movie, s_texts.value, 0, "addChild", field, 1);
}
/* A thin black edge as the game's own prompts have it: a glow so strong that it is solid. */
static bool edge_glow(void* movie, uintptr_t field, int thick)
{
	const double v[6] = {0, 1, thick, thick, 16, 2}; /* color, alpha, blur, blur, strength, quality */
	UiValue list = {UINT64_MAX, UINT64_MAX, 0, 0, 0, 0, 0}, glow = list, args[6];
	if (!((UiCreateFn)(uintptr_t)GAME_UI_CREATE_OBJECT)(movie, &list, "Array", 0, 0, 0)) return false;
	bool good = true;
	if (thick) {
		for (int i = 0; i < 6; ++i) {
			union {
				double d;
				uint64_t u;
			} bits = {.d = v[i]};
			args[i] = (UiValue){UINT64_MAX, UINT64_MAX, 0, 5, 0, bits.u, 0};
		}
		good = ((UiCreateFn)(uintptr_t)GAME_UI_CREATE_OBJECT)(movie, &glow, "flash.filters.GlowFilter", args, 6, 0) &&
		       ((UiInvokeFn)(uintptr_t)GAME_UI_INVOKE_METHOD)(movie, list.value, 0, "push", &glow, 1);
		ui_drop(&glow);
	}
	good = good && ((UiMemberFn)(uintptr_t)GAME_UI_SET_MEMBER)(movie, field, "filters", &list, 0, 0);
	ui_drop(&list);
	return good;
}
/* The texts plugins put on the screen. x and y go from 0 to 1, the text's middle is at y. */
void texts_draw(void* movie)
{
	static const double kAside[EDGE + 1] = {-4, 0, 4, -5, 5, -4, 0, 4, 0}, kDown[EDGE + 1] = {-4, -5, -4, 0, 0, 4, 5, 4, 0};
	const HostText* text = plugin_texts();
	bool playing = text && !g_ui_active;
	if (text || s_boxOn) panels_draw(movie, playing);
	for (int i = 0; i < PLUGIN_TEXTS; ++i) {
		const HostText* t = text + i;
		uint32_t change = text ? __atomic_load_n(&t->change, __ATOMIC_ACQUIRE) : 0;
		bool on = playing && t->slot >= 0 && t->text[0];
		if (on && (change != s_seen[i] || !s_text[i][EDGE])) {
			static const char hex[] = "0123456789ABCDEF";
			static const char* const align[3] = {"left", "center", "right"};
			uint32_t look = t->look;
			if (s_glow < 0) {
				UiValue trial;
				text_field(movie, &trial);
				if (!trial.type) continue;
				s_glow = edge_glow(movie, trial.value, 6);
				ui_drop(&trial);
			}
			int first = t->outline && !s_glow ? 0 : EDGE, font = t->font ? t->font : g_font[2];
			double thick = t->outline * 0.1;
			double left = t->x * 3840.0 - (t->align < 3 ? t->align : 0) * 1600.0, high = t->size * 1.7, top = t->y * 2160.0 - high * 0.5;
			if (s_text[i][EDGE] && s_seen[i] && look == s_look[i]) { /* it only moved */
				for (int k = first; k <= EDGE; ++k) {
					number(movie, s_text[i][k], "x", left + kAside[k] * thick);
					number(movie, s_text[i][k], "y", top + s_down[i] + kDown[k] * thick);
				}
				goto placed;
			}
			char html[512], colored[176] = "<font color=\"#";
			int n = 14, a = t->align < 3 ? t->align : 0;
			for (int k = 20; k >= 0; k -= 4) colored[n++] = hex[t->color >> k & 15];
			colored[n++] = '"', colored[n++] = '>';
			for (int k = 0; k < (int)sizeof t->text - 1 && t->text[k]; ++k) colored[n++] = t->text[k];
			for (const char* end = "</font>"; *end;) colored[n++] = *end++;
			colored[n] = 0;
			for (int k = 0; k <= EDGE && !s_text[i][EDGE]; ++k) {
				UiValue made = {0};
				if (!s_glow || k == EDGE) text_field(movie, &made);
				s_text[i][k] = made.type ? made.value : 0;
				ui_drop(&made);
			} /* the black ones first: they lie under it */
			if (!s_text[i][EDGE]) continue;
			html_c(html, align[a], font, t->size, colored);
			put_text(movie, s_text[i][EDGE], html, left, top, high);
			if (s_glow && s_edge[i] != t->outline && edge_glow(movie, s_text[i][EDGE], t->outline)) s_edge[i] = t->outline;
			UiValue y = {UINT64_MAX, UINT64_MAX, 0, 0, 0, 0, 0};
			union {
				uint64_t u;
				double d;
			} at = {.d = top};
			if (((UiMemberFn)(uintptr_t)GAME_UI_GET_MEMBER)(movie, s_text[i][EDGE], "y", &y, 0, 0) && y.type == 5) at.u = y.value;
			s_down[i] = (float)(at.d - top);
			for (int k = 14; k < 20; ++k) colored[k] = '0';
			html_c(html, align[a], font, t->size, colored);
			for (int k = 0; k < EDGE; ++k) {
				if (!first) put_text(movie, s_text[i][k], html, left + kAside[k] * thick, top + kDown[k] * thick, high);
				show_text(movie, s_text[i][k], !first);
			}
			s_look[i] = look;
			if (!s_on[i]) show_text(movie, s_text[i][EDGE], true);
			s_on[i] = true;
		placed:
			s_seen[i] = change;
		}
		for (int k = on && !t->outline ? EDGE : 0; k <= EDGE && on != s_on[i]; ++k) show_text(movie, s_text[i][k], on);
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

#include "veh_stats.inc"
