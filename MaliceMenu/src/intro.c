/* The opening "Wanted", played the first time the menu is opened: police lights, six stars, the
 * MALICE stamp, the case file, and the stamp flying into the menu's header.
 * Everything sits in one sprite.  Each picture is worked out from the time alone, and only what
 * changed is sent.  pad.c starts it, skips it and opens the menu when g_introOpen says so. */
#include "gfx.h"
#include "globals.h"
#include "intro_times.h"
#include "items.h"
#include "layout.h"
#include "malice.h"

#define SET ((UiMemberFn)(uintptr_t)GAME_UI_SET_MEMBER)
#define GET ((UiMemberFn)(uintptr_t)GAME_UI_GET_MEMBER)
#define CREATE ((UiCreateFn)(uintptr_t)GAME_UI_CREATE_OBJECT)
#define INVOKE ((UiInvokeFn)(uintptr_t)GAME_UI_INVOKE_METHOD)

#define MID_X 1920.0f
#define MID_Y 1000.0f
#define HEAD_X 3206.5f /* the middle of the menu's header */
#define HEAD_Y 453.5f
#define HEAD_SIZE 104
#define STAMP_SIZE 400
#define STAR_R 104.0f
#define STAR_GAP 262.0f
#define FLECKS 16
#define PIECES 3

typedef struct Part {
	UiValue ui;
	float x, y, scale, turn, alpha; /* as last sent */
} Part;
enum { DIM, RED, BLUE, RING, STAR = RING + 6, SHARD = STAR + 6, STAMP = SHARD + 6 * PIECES, FRAME, WORD, FLASH,
	   FLECK, RULE = FLECK + FLECKS, MENU, STATUS, PARTS };
static Part s_part[PARTS];
static UiValue s_box;
static int s_built, s_typed, s_line, s_sound; /* s_built: 0 no, 1..4 under way, 5 ready, -1 failed */
static float s_menu_x, s_status_x, s_frame_w;
static int64_t s_start, s_last;
static bool s_music; /* our own sound plays; if not, the game's small ones stand in */
static bool s_shown;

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
static void show(void* movie, bool on)
{
	if (!s_box.type || on == s_shown) return;
	UiValue v = make(2, on);
	SET(movie, s_box.value, "visible", &v, 0, 0);
	s_shown = on;
}
static double get(void* movie, UiValue* object, const char* name)
{
	union {
		uint64_t u;
		double d;
	} bits;
	UiValue v = make(0, 0);
	if (!GET(movie, object->value, name, &v, 0, 0) || v.type != 5) return 0;
	bits.u = v.value;
	return bits.d;
}

/* ---- small maths ---- */
static float unit(float v)
{
	return v < 0 ? 0 : v > 1 ? 1 : v;
}
static float ramp(float t, float from, float to)
{
	return unit((t - from) / (to - from));
}
static float ease(float v)
{
	v = unit(v);
	return v * v * (3.0f - 2.0f * v);
}
/* sin(2 pi v), close enough for lights and shaking */
static float wave(float v)
{
	v -= (float)(int)v;
	if (v < 0) v += 1.0f;
	float sign = 1.0f;
	if (v >= 0.5f) v -= 0.5f, sign = -1.0f;
	float p = v * (0.5f - v);
	return sign * 16.0f * p / (1.25f - 4.0f * p);
}
static uint32_t s_seed;
static float chance(float lo, float hi)
{
	s_seed = s_seed * 1664525u + 1013904223u;
	return lo + (hi - lo) * (float)(s_seed >> 16) / 65535.0f;
}

/* ---- drawing, once ---- */
static UiValue s_pen;
static bool part_shape(void* movie, int index, UiValue* parent)
{
	UiValue* ui = &s_part[index].ui;
	*ui = s_pen = make(0, 0);
	if (!CREATE(movie, ui, "flash.display.Shape", 0, 0, 0) || !GET(movie, ui->value, "graphics", &s_pen, 0, 0) ||
	    !s_pen.type)
		return false;
	put(movie, ui, "alpha", 0);
	INVOKE(movie, parent->value, 0, "addChild", ui, 1);
	return true;
}
static void pen_fill(void* movie, int color, double alpha)
{
	UiValue fill[2] = {num(color), num(alpha)};
	INVOKE(movie, s_pen.value, 0, "beginFill", fill, 2);
}
static void pen_poly(void* movie, int color, const float (*p)[2], int count, float scale)
{
	pen_fill(movie, color, 1);
	for (int i = 0; i <= count; ++i) {
		UiValue at[2] = {num(p[i % count][0] * scale), num(p[i % count][1] * scale)};
		INVOKE(movie, s_pen.value, 0, i ? "lineTo" : "moveTo", at, 2);
	}
	INVOKE(movie, s_pen.value, 0, "endFill", 0, 0);
}
/* round = 0 a plain box, else how wide and high its corners are */
static void pen_box(void* movie, int color, double alpha, double x, double y, double w, double h, double rx, double ry)
{
	UiValue box[6] = {num(x), num(y), num(w), num(h), num(rx), num(ry)};
	pen_fill(movie, color, alpha);
	INVOKE(movie, s_pen.value, 0, "drawRoundRect", box, 6);
	INVOKE(movie, s_pen.value, 0, "endFill", 0, 0);
}
static bool part_text(void* movie, int index, UiValue* parent)
{
	UiValue *ui = &s_part[index].ui, yes = make(2, 1);
	*ui = make(0, 0);
	if (!CREATE(movie, ui, "flash.text.TextField", 0, 0, 0)) return false;
	SET(movie, ui->value, "embedFonts", &yes, 0, 0);
	put(movie, ui, "alpha", 0);
	INVOKE(movie, parent->value, 0, "addChild", ui, 1);
	return true;
}
static char* add(char* out, const char* text)
{
	while (*text) *out++ = *text++;
	*out = 0;
	return out;
}
static void text_html(char* out, const char* align, int font, int size, const char* color, const char* text)
{
	out = add(add(add(out, "<p align=\""), align), "\"><font face=\"$font");
	out = add(layout_iapp(out, font), "\" size=\"");
	out = add(layout_iapp(out, size), "\" color=\"");
	add(add(add(add(out, color), "\">"), text), "</font></p>");
}

/* The star's ten corners, point up. */
static const float kStar[10][2] = {{0, -1},           {.2351f, -.3236f}, {.9511f, -.3090f}, {.3804f, .1236f},
                                   {.5878f, .8090f},  {0, .4f},          {-.5878f, .8090f}, {-.3804f, .1236f},
                                   {-.9511f, -.3090f}, {-.2351f, -.3236f}};

static bool build_step(void* movie)
{
	bool good = true;
	char html[512];
	switch (s_built) {
	case 0:
		s_box = make(0, 0);
		if (!CREATE(movie, &s_box, "flash.display.Sprite", 0, 0, 0)) return false;
		s_shown = true;
		show(movie, false);
		INVOKE(movie, UI_ROOT, 0, "addChild", &s_box, 1);
		stage_note(UI_ROOT, &s_box);
		good &= part_shape(movie, DIM, &s_box);
		if (good) pen_box(movie, 0x05060E, 1, -200, -200, 4240, 2560, 0, 0);
		for (int side = RED; side <= BLUE && good; ++side) {
			good &= part_shape(movie, side, &s_box);
			/* A soft glow: many faint ovals, one inside the other, centred on the screen's edge. */
			for (int i = 0; i < 26 && good; ++i) {
				double w = 3300 - i * 122, h = 3000 - i * 108;
				pen_box(movie, side == RED ? 0xFF1424 : 0x1840FF, 0.031, -w / 2, -h / 2, w, h, w, h);
			}
		}
		break;
	case 1:
		for (int i = 0; i < 12 && good; ++i) {
			good &= part_shape(movie, RING + i, &s_box);
			if (!good) break;
			if (i < 6) {
				pen_poly(movie, 0x8C93A8, kStar, 10, STAR_R);
				pen_poly(movie, 0x0B0D18, kStar, 10, STAR_R * 0.80f);
			} else
				pen_poly(movie, 0xFFFFFF, kStar, 10, STAR_R);
		}
		break;
	case 2:
		for (int i = 0; i < 6 * PIECES && good; ++i) {
			static const uint8_t cut[PIECES][5] = {{0, 1, 2, 3, 4}, {4, 5, 6, 7, 0}, {7, 8, 9, 0, 0}};
			static const uint8_t corners[PIECES] = {5, 4, 4};
			float p[6][2] = {{0, 0}};
			int kind = i % PIECES;
			for (int k = 0; k < corners[kind]; ++k)
				for (int a = 0; a < 2; ++a) p[k + 1][a] = kStar[cut[kind][k]][a];
			good &= part_shape(movie, SHARD + i, &s_box);
			if (good) pen_poly(movie, 0xF2F4FF, p, corners[kind] + 1, STAR_R);
		}
		break;
	case 3: {
		UiValue* stamp = &s_part[STAMP].ui;
		*stamp = make(0, 0);
		if (!CREATE(movie, stamp, "flash.display.Sprite", 0, 0, 0)) return false;
		put(movie, stamp, "alpha", 0);
		INVOKE(movie, s_box.value, 0, "addChild", stamp, 1);
		if (!part_shape(movie, FRAME, stamp)) return false;
		UiValue pen = s_pen;
		for (int i = WORD; i <= FLASH; ++i) {
			if (!part_text(movie, i, stamp)) return false;
			text_html(html, "center", g_font[0], STAMP_SIZE, i == WORD ? "#E0242F" : "#FFFFFF", "MALICE");
			center_text(movie, &s_part[i].ui, html, -1700, 3400, -320, 640);
		}
		double width = get(movie, &s_part[WORD].ui, "textWidth");
		if (width < 600 || width > 2600) width = 1500;
		s_frame_w = (float)width + 200;
		double w = s_frame_w, h = 470, thick = 20;
		s_pen = pen;
		pen_box(movie, MALICE_RED, 1, -w / 2, -h / 2, w, thick, 0, 0);
		pen_box(movie, MALICE_RED, 1, -w / 2, h / 2 - thick, w, thick, 0, 0);
		pen_box(movie, MALICE_RED, 1, -w / 2, -h / 2 + thick, thick, h - 2 * thick, 0, 0);
		pen_box(movie, MALICE_RED, 1, w / 2 - thick, -h / 2 + thick, thick, h - 2 * thick, 0, 0);
		break;
	}
	case 4:
		s_seed = 6;
		for (int i = 0; i < FLECKS && good; ++i) {
			float r = chance(9, 26), p[5][2];
			for (int k = 0; k < 5; ++k)
				for (int a = 0; a < 2; ++a) p[k][a] = kStar[k * 2][a] * chance(0.6f, 1.2f);
			good &= part_shape(movie, FLECK + i, &s_box);
			if (good) pen_poly(movie, MALICE_RED, p, 5, r);
		}
		if (!good || !part_shape(movie, RULE, &s_box)) return false;
		pen_box(movie, 0xFFFFFF, 1, -620, -2, 1240, 4, 0, 0);
		if (!part_text(movie, MENU, &s_box) || !part_text(movie, STATUS, &s_box)) return false;
		/* Measure the finished lines, so the typing starts where it has to. */
		text_html(html, "left", g_font[2], 170, "#FFFFFF", "M E N U");
		center_text(movie, &s_part[MENU].ui, html, 0, 1600, 1436, 210);
		double wide = get(movie, &s_part[MENU].ui, "textWidth");
		s_menu_x = MID_X - (float)(wide > 0 && wide < 1500 ? wide : 460) / 2;
		text_html(html, "left", g_font[2], 76, "#FFFFFF", "STATUS:  UNTOUCHABLE");
		center_text(movie, &s_part[STATUS].ui, html, 0, 1600, 1640, 110);
		wide = get(movie, &s_part[STATUS].ui, "textWidth");
		s_status_x = MID_X - (float)(wide > 0 && wide < 1500 ? wide : 650) / 2;
		break;
	}
	if (good) ++s_built;
	return good;
}

/* ---- playing ---- */
static void pose(void* movie, int index, float x, float y, float scale, float turn, float alpha)
{
	Part* p = &s_part[index];
	if (alpha != p->alpha) put(movie, &p->ui, "alpha", p->alpha = alpha);
	if (alpha <= 0) return;
	if (x != p->x) put(movie, &p->ui, "x", p->x = x);
	if (y != p->y) put(movie, &p->ui, "y", p->y = y);
	if (scale != p->scale) {
		put(movie, &p->ui, "scaleX", p->scale = scale);
		put(movie, &p->ui, "scaleY", scale);
	}
	if (turn != p->turn) put(movie, &p->ui, "rotation", p->turn = turn);
}
static void glow(void* movie, int index, float alpha)
{
	Part* p = &s_part[index];
	if (alpha != p->alpha) put(movie, &p->ui, "alpha", p->alpha = alpha);
}

static void begin(void)
{
	for (int i = 0; i < PARTS; ++i) {
		s_part[i].x = s_part[i].y = s_part[i].scale = s_part[i].turn = -99999.0f; /* send everything once */
		s_part[i].alpha = -1;
	}
	s_typed = s_line = -1;
	s_sound = 0;
	s_last = 0;
}

/* Only into a free place: this is not the thread that may play one itself. */
static void cue(uint32_t hash)
{
	for (int i = 0; i < 4; ++i)
		if (!g_sndQueue[i]) {
			g_sndDue[i] = (uint32_t)g_frame + 1;
			g_sndQueue[i] = hash;
			return;
		}
}
void plugin_sound(uint32_t hash)
{
	cue(hash);
}
static void cues(float t)
{
	static const struct {
		float at;
		uint32_t hash;
	} list[] = {
	    {0.40f, (uint32_t)-0x85245fe},                                                        /* threat_indicator */
	    {1.30f, 0x643f918e}, {1.54f, 0x643f918e}, {1.75f, 0x643f918e},                        /* health_increment */
	    {1.92f, 0x643f918e}, {2.06f, 0x643f918e}, {2.18f, 0x643f918e},
	    {2.32f, (uint32_t)-0x85245fe},
	    {T_HIT - 0.03f, (uint32_t)-0x4fa0d418},                                               /* area_stinger */
	    {T_TYPE, (uint32_t)-0x5c9fb74c}, {T_TYPE + .08f, (uint32_t)-0x5c9fb74c},              /* up_down */
	    {T_TYPE + .16f, (uint32_t)-0x5c9fb74c}, {T_TYPE + .24f, (uint32_t)-0x5c9fb74c},
	    {T_FREE, 0x2c84219d},                                                                 /* notification_positive */
	    {T_FLY, 0x45021b6f},                                                                  /* select */
	};
	while (s_sound < (int)(sizeof list / sizeof list[0]) && t >= list[s_sound].at) cue(list[s_sound++].hash);
}

static void picture(void* movie, float t)
{
	float hit = t - T_HIT, fly = ease(ramp(t, T_FLY, T_OPEN)), away = 1.0f - ramp(t, T_FLY - .05f, T_FLY + .12f);
	char html[512], line[128];

	float quake = hit > 0 && hit < 0.35f ? (1.0f - hit / 0.35f) * (1.0f - hit / 0.35f) * 36.0f : 0;
	static float shaken;
	if (quake > 0 || shaken > 0) {
		put(movie, &s_box, "x", quake * wave(hit * 15.0f));
		put(movie, &s_box, "y", quake * wave(hit * 12.0f + 0.25f));
		shaken = quake;
	}

	pose(movie, DIM, 0, 0, 1, 0, 0.88f * ease(t / 0.4f) * (1.0f - fly));

	/* The lights take turns, a little faster each time, and never blink more than about three
	   times a second.  They go out for the freeze, then a low red stays behind the stamp. */
	float red = 0, blue = 0, on = t - 0.4f;
	if (on > 0 && t < T_FREEZE) {
		float swing = 0.5f + 0.5f * wave(0.25f + 0.8f * on + 0.16f * on * on), in = ease(on / 0.3f);
		red = in * swing * swing;
		blue = in * (1.0f - swing) * (1.0f - swing);
	} else if (hit > 0)
		red = 0.30f * unit(hit / 0.1f) * away;
	if (t > T_FLY) {
		red += 0.7f * wave(0.5f * ramp(t, T_FLY, T_FLY + 0.24f));
		blue += 0.7f * wave(0.5f * ramp(t, T_FLY + 0.16f, T_OPEN));
	}
	float sweep = 700.0f * (1.0f - ease(on / 0.8f));
	pose(movie, RED, -sweep, 1080, 1, 0, unit(red));
	pose(movie, BLUE, 3840 + sweep, 1080, 1, 0, unit(blue));

	s_seed = 77;
	for (int i = 0; i < 6; ++i) {
		float x = MID_X + ((float)i - 2.5f) * STAR_GAP;
		pose(movie, RING + i, x, MID_Y, 1, 0, hit < 0 ? 0.9f * ramp(t, 1.0f + 0.04f * i, 1.15f + 0.04f * i) : 0);
		float in = ramp(t, kFill[i], kFill[i] + 0.15f), alpha = hit < 0 ? unit(in * 2.5f) : 0;
		if (t > 2.36f && t < T_FREEZE && wave((t - 2.36f) / 0.13f) > 0) alpha = 0.25f;
		pose(movie, STAR + i, x, MID_Y, 1.0f + 0.9f * (1.0f - in) * (1.0f - in), 0, alpha);
		for (int k = 0; k < PIECES; ++k) {
			static const float side[PIECES] = {1, -0.2f, -1};
			float vx = side[k] * chance(150, 420) + ((float)i - 2.5f) * 90, vy = chance(-620, -120), spin = chance(-420, 420);
			float gone = ramp(hit, 0.35f, 0.9f);
			pose(movie, SHARD + i * PIECES + k, x + vx * hit, MID_Y + vy * hit + 1700 * hit * hit, 1, spin * hit,
			     hit > 0 ? 1.0f - gone : 0);
		}
	}

	float drop = ramp(t, T_STAMP, T_HIT), size = 3.2f - 2.2f * drop * drop;
	if (hit > 0) size = 1.0f + 0.05f * (1.0f - unit(hit / 0.15f));
	float small = (float)HEAD_SIZE / STAMP_SIZE;
	pose(movie, STAMP, MID_X + (HEAD_X - MID_X) * fly, MID_Y + (HEAD_Y - MID_Y) * fly, size + (small - 1.0f) * fly,
	     (-14.0f + 6.0f * drop) * (1.0f - fly), drop);
	glow(movie, WORD, 1);
	glow(movie, FRAME, 1.0f - unit(fly * 2.5f));
	float flash = hit > 0 ? 1.0f - unit(hit / 0.3f) : 0;
	glow(movie, FLASH, flash > fly ? flash : fly);

	s_seed = 4242;
	for (int i = 0; i < FLECKS; ++i) {
		float along = chance(-0.5f, 0.5f) * s_frame_w, edge = i & 1 ? 235.0f : -235.0f;
		float vx = along * 1.3f + chance(-250, 250), vy = (i & 1 ? 1.0f : -1.0f) * chance(300, 1000), spin = chance(-500, 500);
		pose(movie, FLECK + i, MID_X + along + vx * hit, MID_Y + edge - along * 0.14f + vy * hit + 1300 * hit * hit, 1,
		     spin * hit, hit > 0 ? 1.0f - ramp(hit, 0.25f, 0.8f) : 0);
	}

	float grow = ease(ramp(t, T_LINE, T_LINE + 0.22f));
	pose(movie, RULE, MID_X, 1420, 1, 0, grow > 0 ? 0.9f * away : 0);
	if (grow > 0 && t < T_LINE + 0.4f) put(movie, &s_part[RULE].ui, "scaleX", grow);

	int typed = t < T_TYPE ? 0 : 1 + (int)((t - T_TYPE) / 0.08f);
	if (typed > 4) typed = 4;
	if (typed != s_typed) {
		static const char* const word[5] = {"", "M", "M E", "M E N", "M E N U"};
		s_typed = typed;
		text_html(html, "left", g_font[2], 170, "#FFFFFF", word[typed]);
		center_text(movie, &s_part[MENU].ui, html, s_menu_x, 1600, 1436, 210);
	}
	glow(movie, MENU, typed ? away : 0);

	int status = t < T_STATUS ? 0 : t >= T_FREE ? 3 : wave((t - T_STATUS) / 0.23f) >= 0 ? 1 : 2;
	if (status != s_line) {
		static const char* const last[4] = {"", "<font color=\"#E0242F\">WANTED</font>", "", "UNTOUCHABLE"};
		s_line = status;
		add(add(line, status ? "<font color=\"#9AA0B4\">STATUS:</font>  " : ""), last[status]);
		text_html(html, "left", g_font[2], 76, "#FFFFFF", line);
		center_text(movie, &s_part[STATUS].ui, html, s_status_x, 1600, 1640, 110);
	}
	glow(movie, STATUS, status ? away : 0);
}

/* A new stage: what was drawn on the old one went with it. */
void intro_init(void)
{
	s_box = make(0, 0);
	s_built = 0;
	s_shown = false;
	intro_sound_stop();
	if (g_introPlay) {
		g_introPlay = 0;
		g_introOpen = 1;
	}
}

static int64_t clock_us(void)
{
	int64_t tv[2] = {0};
	if (!g_fnGettimeofday || ((int (*)(int64_t*, void*))g_fnGettimeofday)(tv, 0)) return 0;
	return tv[0] * 1000000 + tv[1];
}

/* g_introPlay: 0 nothing, 1 asked for, 2 running, 3 skip.  Whatever goes wrong, the menu opens. */
void intro_tick(void* movie)
{
	int state = g_introPlay;
	if (!state) {
		show(movie, false);
		return;
	}
	int64_t now = clock_us();
	if (state == 3 || !now || s_built < 0) goto finish;
	if (s_built < 5) {
		if (!build_step(movie)) {
			s_built = -1;
			goto finish;
		}
		return;
	}
	if (state == 1) {
		begin();
		s_start = now;
		s_music = intro_sound_start(now);
		picture(movie, 0);
		show(movie, true);
		g_introPlay = 2;
		return;
	}
	if (now - s_last >= 0 && now - s_last < 10000) return;
	s_last = now;
	float t = (float)(now - s_start) / 1000000.0f;
	if (t < 0 || t >= T_END) goto over;
	if (t >= T_OPEN && !g_open) g_introOpen = 1;
	if (!s_music) cues(t);
	picture(movie, t);
	return;
finish:
	intro_sound_stop(); /* cut short: it must not go on alone */
over:
	show(movie, false);
	if (!g_open) g_introOpen = 1;
	g_introPlay = 0;
}
