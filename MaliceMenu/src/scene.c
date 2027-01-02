/* The header scene and the opening.  Everything is drawn with plain shapes, so no picture file and
 * no code patch is needed.  The still parts are drawn once, a few calls per frame; after that they
 * are only moved, faded, shown and hidden.  The helicopter is a small model in space: it is drawn
 * again every time during the opening, and while it circles only when it has turned visibly.
 *
 * Header drawing space: 1610 x 346, shown at half size where the menu's header is. */
#include "gfx.h"
#include "globals.h"
#include "items.h"
#include "layout.h"
#include "malice.h"
#include "scene.h"

#define SET ((UiMemberFn)(uintptr_t)GAME_UI_SET_MEMBER)
#define GET ((UiMemberFn)(uintptr_t)GAME_UI_GET_MEMBER)
#define CREATE ((UiCreateFn)(uintptr_t)GAME_UI_CREATE_OBJECT)
#define INVOKE ((UiInvokeFn)(uintptr_t)GAME_UI_INVOKE_METHOD)

#define LEFT 2804.0f
#define TOP 367.0f
#define WIDE 1610
#define HIGH 346
#define WATER 268 /* the foot of the city */

/* The opening, in seconds. */
#define T_OPEN 0.55f /* the helicopter covers the screen: the menu comes up behind it */
#define T_END 3.6f   /* it has arrived and circles */
#define T_CITY 2.3f  /* it is past the header: from here on it is part of the picture */
#define LOOP 16.0f   /* one circle */

/* Parts, in the order they are stacked. */
enum {
	BACK, SKY, SUN, FAR, LIGHT, NEAR = LIGHT + 3, SEA, CONE, SPOT, CITY, PALM, NAME_SHADE = PALM + 3, NAME_GLOW, NAME_OFF,
	NAME_ON, BAR, PARTS
};
typedef struct Part {
	UiValue ui;
	float x, y, sx, sy, turn, alpha; /* as last sent */
} Part;
static Part s_part[PARTS], s_head, s_heli, s_rig, s_rotor;
/* drawing handles: the game lists them where they lie, so they never move and are let go of before being used again */
static UiValue s_build_pen, s_heli_pen, s_rotor_pen, *s_pen = &s_build_pen;
static int s_part_at, s_step; /* what is being drawn; s_part_at == PARTS: all of it */
static bool s_failed, s_placed, s_shown, s_flying_shown;
static bool s_in_city; /* the helicopter is among the header's layers, behind the palms and the name */
static int64_t s_start, s_last, s_since; /* the opening began; the last picture; the scene's own clock */
static float s_drawn_yaw, s_drawn_pitch, s_drawn_roll;

/* ---- values and calls ---- */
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
static void flag(void* movie, UiValue* object, const char* name, bool on)
{
	UiValue v = make(2, on);
	SET(movie, object->value, name, &v, 0, 0);
}
static bool object(void* movie, Part* p, UiValue* parent, const char* class_name)
{
	p->ui = make(0, 0);
	p->x = p->y = p->sx = p->sy = p->turn = p->alpha = -99999.0f;
	if (!CREATE(movie, &p->ui, class_name, 0, 0, 0) || !p->ui.type) return false;
	INVOKE(movie, parent->value, 0, "addChild", &p->ui, 1);
	return true;
}
static bool shape(void* movie, Part* p, UiValue* parent, UiValue* pen)
{
	ui_drop(pen);
	*pen = make(0, 0);
	return object(movie, p, parent, "flash.display.Shape") && GET(movie, p->ui.value, "graphics", pen, 0, 0) &&
	       pen->type;
}
static void place(void* movie, Part* p, float x, float y)
{
	if (x != p->x) put(movie, &p->ui, "x", p->x = x);
	if (y != p->y) put(movie, &p->ui, "y", p->y = y);
}
static void size(void* movie, Part* p, float sx, float sy)
{
	if (sx != p->sx) put(movie, &p->ui, "scaleX", p->sx = sx);
	if (sy != p->sy) put(movie, &p->ui, "scaleY", p->sy = sy);
}
static void turn(void* movie, Part* p, float degrees)
{
	if (degrees != p->turn) put(movie, &p->ui, "rotation", p->turn = degrees);
}
static void fade(void* movie, Part* p, float alpha)
{
	if (alpha != p->alpha) put(movie, &p->ui, "alpha", p->alpha = alpha);
}

/* ---- drawing ---- */
static void begin_fill(void* movie, int color, double alpha)
{
	UiValue fill[2] = {num(color), num(alpha)};
	INVOKE(movie, s_pen->value, 0, "beginFill", fill, 2);
}
static void end_fill(void* movie)
{
	INVOKE(movie, s_pen->value, 0, "endFill", 0, 0);
}
static void to(void* movie, const char* method, float x, float y)
{
	UiValue at[2] = {num(x), num(y)};
	INVOKE(movie, s_pen->value, 0, method, at, 2);
}
static void ring(void* movie, const float (*p)[2], int count)
{
	for (int i = 0; i <= count; ++i) to(movie, i ? "lineTo" : "moveTo", p[i % count][0], p[i % count][1]);
}
static void poly(void* movie, int color, double alpha, const float (*p)[2], int count)
{
	begin_fill(movie, color, alpha);
	ring(movie, p, count);
	end_fill(movie);
}
/* a box inside a fill that is already open */
static void sub_box(void* movie, float x, float y, float w, float h)
{
	const float p[4][2] = {{x, y}, {x + w, y}, {x + w, y + h}, {x, y + h}};
	ring(movie, p, 4);
}
static void block(void* movie, int color, double alpha, float x, float y, float w, float h)
{
	begin_fill(movie, color, alpha);
	sub_box(movie, x, y, w, h);
	end_fill(movie);
}

/* ---- small maths ---- */
static float unit(float v)
{
	return v < 0 ? 0 : v > 1 ? 1 : v;
}
static float ramp(float t, float from, float to_)
{
	return unit((t - from) / (to_ - from));
}
static float ease(float v)
{
	v = unit(v);
	return v * v * (3.0f - 2.0f * v);
}
/* sin(2 pi v) */
static float wave(float v)
{
	v -= (float)(int)v;
	if (v < 0) v += 1.0f;
	float sign = 1.0f;
	if (v >= 0.5f) v -= 0.5f, sign = -1.0f;
	float p = v * (0.5f - v);
	return sign * 16.0f * p / (1.25f - 4.0f * p);
}
static float root(float v)
{
	__asm__("sqrtss %0, %0" : "+x"(v));
	return v;
}
/* 0 to 1 with one bounce past it */
static float spring(float v)
{
	v = unit(v) - 1.0f;
	return 1.0f + v * v * (3.6f * v + 2.6f);
}
static uint32_t s_seed;
static float chance(float lo, float hi)
{
	s_seed = s_seed * 1664525u + 1013904223u;
	return lo + (hi - lo) * (float)(s_seed >> 16) / 65535.0f;
}

/* ---- the still parts ---- */
static int mix(int a, int b, float t)
{
	int out = 0;
	for (int shift = 0; shift < 24; shift += 8) {
		int from = (a >> shift) & 255, to_ = (b >> shift) & 255;
		out |= (int)((float)from + (float)(to_ - from) * t) << shift;
	}
	return out;
}
static void disc(void* movie, int color, double alpha, float x, float y, float rx, float ry)
{
	float p[24][2];
	for (int i = 0; i < 24; ++i) p[i][0] = x + rx * wave((float)i / 24 + 0.25f), p[i][1] = y + ry * wave((float)i / 24);
	poly(movie, color, alpha, p, 24);
}

static void draw_sky(void* movie)
{
	static const int stop[5][2] = {{0, 0x0E030C}, {90, 0x340514}, {170, 0x800C1C}, {230, 0xD62826}, {WATER, 0xFF703E}};
	int last = 0;
	for (int i = 0; i < 27; ++i) {
		float y = (float)i * WATER / 27, mid = y + (float)WATER / 54;
		while (last < 3 && mid > (float)stop[last + 1][0]) ++last;
		float t = (mid - (float)stop[last][0]) / (float)(stop[last + 1][0] - stop[last][0]);
		block(movie, mix(stop[last][1], stop[last + 1][1], unit(t)), 1, 0, y, WIDE, (float)WATER / 27 + 1);
	}
	for (int i = 0; i < 6; ++i)
		disc(movie, 0xFF3C28, 0.05, 805, 188, 400 - (float)i * 45, 178 - (float)i * 12);
}
/* the sun: slices, with gaps that grow towards the water */
static void draw_sun(void* movie)
{
	const float r = 142, cy = 188;
	float y = cy - r;
	while (y < WATER) {
		float bottom = y + (y < 130 ? 22.0f : 20.0f), gap = y < 130 ? 0 : 2.5f + (y - 130) * 0.075f;
		float a = y - cy, b = bottom - gap - cy;
		if (b > r) b = r;
		if (a < r && b > a) {
			float wa = root(r * r - a * a), wb = root(r * r - b * b), wm = root(r * r - (a + b) * (a + b) / 4);
			const float p[6][2] = {{805 - wa, cy + a}, {805 + wa, cy + a}, {805 + wm, cy + (a + b) / 2},
			                       {805 + wb, cy + b}, {805 - wb, cy + b}, {805 - wm, cy + (a + b) / 2}};
			poly(movie, mix(0xFFC45C, 0xFF223A, unit((cy + a - 46) / (2 * r))), 1, p, 6);
		}
		y = bottom;
	}
}

/* The towns stand on y = 0, so they can rise out of the water by being stretched. */
static struct {
	int16_t x, w, h;
	uint8_t top;
} s_house[64];
static int s_houses;
static void plan_town(uint32_t seed, float low, float high, int narrow, int broad, float peak)
{
	s_seed = seed;
	s_houses = 0;
	for (int x = -10; x < WIDE + 10 && s_houses < 64;) {
		int w = (int)chance((float)narrow, (float)broad);
		float c = (float)(x + w / 2) / WIDE * 2 - 1;
		if (c < 0) c = -c;
		float h = low + (high - low) * (peak * (1 - c * root(c)) + (1 - peak) * chance(0, 1)) * chance(0.62f, 1.05f);
		int from = x < 0 ? 0 : x, upto = x + w > WIDE ? WIDE : x + w; /* nothing past the menu's edges */
		if (upto - from < 6) {
			x += w + (int)chance(0, 5);
			continue;
		}
		s_house[s_houses].x = (int16_t)from;
		s_house[s_houses].w = (int16_t)(upto - from);
		s_house[s_houses].h = (int16_t)h;
		s_house[s_houses++].top = (uint8_t)chance(0, 8.9f);
		x += w + (int)chance(0, 5);
	}
}
static void draw_house(void* movie, int color, int i)
{
	float x = s_house[i].x, w = s_house[i].w, t = -(float)s_house[i].h, m = x + w / 2;
	int top = s_house[i].top;
	begin_fill(movie, color, 1);
	sub_box(movie, x, t, w, -t + 1);
	if (top == 5 || top == 6) { /* stepped, with a mast */
		sub_box(movie, x + w * .2f, t - 9, w * .6f, 9);
		sub_box(movie, x + w * .35f, t - 17, w * .3f, 8);
		sub_box(movie, m - 1, t - 42, 2, 25);
	} else if (top == 7) { /* pointed */
		const float p[3][2] = {{x, t}, {m, t - 24}, {x + w, t}};
		ring(movie, p, 3);
		sub_box(movie, m - 1, t - 38, 2, 16);
	} else if (top == 8) { /* domed */
		float p[9][2];
		for (int k = 0; k < 9; ++k)
			p[k][0] = m - w / 2 * wave((float)k / 16 + 0.25f), p[k][1] = t - w / 2 * wave((float)k / 16);
		ring(movie, p, 9);
	} else if (top == 4)
		sub_box(movie, x + w * .75f, t - 20, 2, 20);
	end_fill(movie);
}
/* every lit window of a few houses in one fill */
static void draw_windows(void* movie, int color, int first, int count, int step_x, int step_y, float w, float h)
{
	begin_fill(movie, color, 1);
	for (int i = first; i < first + count && i < s_houses; ++i) {
		s_seed = (uint32_t)i * 2654435761u + (uint32_t)step_x;
		chance(0, 1);
		float lit = chance(0.08f, 0.32f);
		for (int wy = -s_house[i].h + 6; wy < -4; wy += step_y)
			for (int wx = s_house[i].x + 4; wx < s_house[i].x + s_house[i].w - 4; wx += step_x)
				if (chance(0, 1) < lit && wx >= 0 && wx < WIDE - 3) sub_box(movie, (float)wx, (float)wy, w, h);
	}
	end_fill(movie);
}

static void draw_sea(void* movie)
{
	block(movie, 0x2A030E, 1, 0, WATER, WIDE, HIGH - WATER);
	s_seed = 9;
	for (int i = 0; i < 46; ++i) { /* the city's and the sun's light, broken by waves */
		float sun = i < 14 ? 1.0f : 0, x = sun > 0 ? chance(700, 860) : chance(20, 1520);
		float y = chance(WATER + 2, HIGH - 5), w = chance(26, 90);
		block(movie, sun > 0 ? 0xFF7846 : 0x8C1430, sun > 0 ? 0.45 : 0.55, x, y, w, 3);
	}
}

/* A palm standing on (0, 0), leaning to (dx, dy), with a crown of the given size. */
static void draw_palm(void* movie, float at, float dx, float dy, float crown, uint32_t seed)
{
	float trunk[12][2];
	for (int i = 0; i < 6; ++i) {
		float t = (float)i / 5, x = dx * t * root(t), y = dy * t, half = crown * (.075f - .035f * t);
		trunk[i][0] = x - half, trunk[i][1] = y;
		trunk[11 - i][0] = x + half, trunk[11 - i][1] = y;
	}
	poly(movie, 0x07010A, 1, trunk, 12);
	s_seed = seed;
	for (int k = 0; k < 9; ++k) {
		float angle = (-200 + (float)k * 27.5f + chance(-7, 7)) / 360.0f;
		float long_ = crown * chance(.85f, 1.1f), ax = wave(angle + .25f) * long_, ay = wave(angle) * long_ * .55f;
		float bend = crown * .78f * (.6f + .4f * (ax < 0 ? -ax : ax) / long_);
		float leaf[14][2];
		for (int i = 0; i < 7; ++i) {
			float t = (float)(i + 1) / 7, x = dx + ax * t, y = dy + ay * t + bend * t * t * root(t);
			float broad = i == 6 ? 0 : crown * .14f * (i & 1 ? 1.0f : .55f);
			leaf[i][0] = x, leaf[i][1] = y - broad * .5f;
			leaf[13 - i][0] = x - ax * .03f, leaf[13 - i][1] = y + broad;
		}
		leaf[13][0] = dx, leaf[13][1] = dy;
		for (int i = 0; i < 14; ++i) { /* nothing past the menu's edges */
			if (leaf[i][0] < -at) leaf[i][0] = -at;
			if (leaf[i][0] > WIDE - at) leaf[i][0] = WIDE - at;
		}
		poly(movie, 0x07010A, 1, leaf, 14);
	}
}
static const struct {
	int16_t x, dx, dy;
	uint8_t crown;
	uint8_t seed;
} kPalm[3] = {{40, 88, -266, 104, 1}, {1574, -96, -278, 108, 3}, {1460, -75, -172, 58, 4}};

static void draw_name(void* movie, int color, double alpha, float dx, float dy)
{
	begin_fill(movie, color, alpha);
	for (int c = 0, at = 0; c < 6; at += kLogoLen[c++]) {
		for (int i = 0; i <= kLogoLen[c]; ++i) {
			const int16_t* p = kLogoAt[at + i % kLogoLen[c]];
			to(movie, i ? "lineTo" : "moveTo", (float)p[0] + dx, (float)p[1] + dy);
		}
	}
	end_fill(movie);
}

/* One step of the drawing per frame; false when something could not be made. */
static bool build_step(void* movie)
{
	int part = s_part_at, step = s_step++;
	Part* p = &s_part[part];
	if (part == CITY) { /* an empty layer for the helicopter */
		++s_part_at, s_step = 0;
		return object(movie, p, &s_head.ui, "flash.display.Sprite");
	}
	if (step == 0) {
		if (!shape(movie, p, &s_head.ui, &s_build_pen)) return false;
		s_pen = &s_build_pen;
	}
	bool done = true;
	if (part == BACK) /* the header starts out black */
		block(movie, 0x050104, 1, 0, 0, WIDE, HIGH);
	else if (part == SKY)
		draw_sky(movie);
	else if (part == SUN)
		draw_sun(movie);
	else if (part == FAR || part == NEAR) {
		bool far = part == FAR;
		if (far) plan_town(3, 45, 128, 18, 40, .62f);
		else plan_town(8, 24, 92, 26, 58, .25f);
		int houses = (s_houses + 7) / 8, windows = (s_houses + 7) / 8; /* eight houses at a time */
		if (step == 0) place(movie, p, 0, WATER);
		if (step < houses)
			for (int i = step * 8; i < step * 8 + 8 && i < s_houses; ++i)
				draw_house(movie, far ? 0x3E0818 : 0x130208, i);
		else if (far)
			draw_windows(movie, 0xB8603C, (step - houses) * 8, 8, 7, 11, 2.5f, 3.5f);
		else
			draw_windows(movie, 0xC89058, (step - houses) * 8, 8, 10, 14, 3.5f, 4.5f);
		done = step + 1 >= houses + windows;
	} else if (part >= LIGHT && part < LIGHT + 3) { /* a police light behind the front houses */
		int red = part - LIGHT != 1;
		for (int i = 0; i < 7; ++i)
			disc(movie, red ? 0xFF1A32 : 0x2864FF, 0.11, 0, 0, 110 - (float)i * 13, 56 - (float)i * 6.5f);
		place(movie, p, part == LIGHT ? 300 : part == LIGHT + 1 ? 700 : 1120, WATER - 14);
	} else if (part == SEA)
		draw_sea(movie);
	else if (part == CONE) { /* from (0,0) to (1000,0); turned and stretched as it is aimed */
		for (int i = 0; i < 4; ++i) {
			float end = 190 - (float)i * 42;
			const float cone[4][2] = {{0, -3}, {1000, -end / 2}, {1000, end / 2}, {0, 3}};
			poly(movie, 0xFFE2C8, 0.11, cone, 4);
		}
	} else if (part == SPOT) {
		for (int i = 0; i < 4; ++i)
			disc(movie, 0xFFD2AA, 0.10, 0, 0, 76 - (float)i * 14, 50 - (float)i * 9);
	} else if (part >= PALM && part < PALM + 3) {
		int n = part - PALM;
		draw_palm(movie, kPalm[n].x, kPalm[n].dx, kPalm[n].dy, kPalm[n].crown, kPalm[n].seed);
		place(movie, p, kPalm[n].x, HIGH + 6);
	} else if (part == NAME_SHADE) {
		for (int i = 0; i < 2; ++i) draw_name(movie, 0x0A0206, 0.4, i ? 3.0f : 7.0f, i ? 9.0f : 6.0f);
	} else if (part == NAME_GLOW) { /* the light round the tubes: the letters again, a little off in every way */
		static const int8_t way[8][2] = {{1, 0}, {1, 1}, {0, 1}, {-1, 1}, {-1, 0}, {-1, -1}, {0, -1}, {1, -1}};
		int far = step < 8 ? 11 : 6;
		draw_name(movie, 0xFF142E, step < 8 ? 0.07 : 0.17, (float)(way[step % 8][0] * far),
		          (float)(way[step % 8][1] * far));
		done = step == 15;
	} else if (part == NAME_OFF) {
		draw_name(movie, 0x781626, 1, 0, 0);
	} else if (part == BAR) { /* under the scene: where the version and the page's name stand */
		for (int i = 0; i < 20; ++i)
			block(movie, mix(0x5A1220, 0x230A0D, (float)i / 19), 1, (float)i * WIDE / 20, HIGH, (float)WIDE / 20 + 1, 128);
		block(movie, 0xF0304A, 1, 0, HIGH, WIDE, 5);
	} else {
		static const int8_t way[4][2] = {{3, 0}, {0, 3}, {-3, 0}, {0, -3}};
		if (step < 4) draw_name(movie, 0xFF223A, 1, way[step][0], way[step][1]);
		else draw_name(movie, 0xFFECE2, 1, 0, 0);
		done = step == 4;
	}
	if (done) {
		ui_drop(&s_build_pen); /* this part is finished */
		++s_part_at, s_step = 0;
	}
	return true;
}

/* ---- the helicopter ---- */
/* x to its right, y up, z ahead.  Rings of eight make the body and the tail boom. */
typedef struct Ring {
	float z, w, low, high;
} Ring;
static const Ring kBody[6] = {{3.3f, .12f, -.5f, -.1f},  {2.7f, .68f, -.92f, .45f}, {1.5f, 1.05f, -1.08f, 1.05f},
                              {0, 1.12f, -1.02f, 1.22f}, {-1.2f, .92f, -.7f, 1.15f}, {-2.3f, .36f, .02f, .9f}};
static const Ring kBoom[2] = {{-2.2f, .3f, .1f, .78f}, {-6.2f, .13f, .4f, .68f}};
enum { DARK, WHITE, GLASS, METAL };
static const int kPaint[4] = {0x454A72, 0xECE6F0, 0x5A86C8, 0x2A2030};
#define FACES 72
#define CORNERS 104
static float s_corner[CORNERS][3]; /* each corner once */
static struct {
	uint8_t at[4];
	uint8_t paint, solid; /* solid: part of the body, so its far side is never seen */
} s_face[FACES];
static int s_faces, s_corners;

static uint8_t corner(const float p[3])
{
	for (int i = 0; i < s_corners; ++i) {
		float x = s_corner[i][0] - p[0], y = s_corner[i][1] - p[1], z = s_corner[i][2] - p[2];
		if (x * x + y * y + z * z < 1e-4f) return (uint8_t)i;
	}
	if (s_corners == CORNERS) return 0;
	for (int k = 0; k < 3; ++k) s_corner[s_corners][k] = p[k];
	return (uint8_t)s_corners++;
}
static void face(const float a[3], const float b[3], const float c[3], const float d[3], int paint, bool solid)
{
	if (s_faces == FACES) return;
	s_face[s_faces].at[0] = corner(a), s_face[s_faces].at[1] = corner(b);
	s_face[s_faces].at[2] = corner(c), s_face[s_faces].at[3] = corner(d);
	s_face[s_faces].paint = (uint8_t)paint;
	s_face[s_faces++].solid = solid;
}
static void around(const Ring* r, int k, float out[3])
{
	float a = (float)k / 8 + 1.0f / 16;
	out[0] = r->w * wave(a + .25f);
	out[1] = (r->low + r->high) / 2 + (r->high - r->low) / 2 * wave(a);
	out[2] = r->z;
}
static void loft(const Ring* r, int count, bool body)
{
	for (int i = 0; i + 1 < count; ++i)
		for (int k = 0; k < 8; ++k) {
			float a[3], b[3], c[3], d[3];
			around(&r[i], k, a), around(&r[i], k + 1, b), around(&r[i + 1], k + 1, c), around(&r[i + 1], k, d);
			float up = wave(((float)k + 1) / 8);
			int paint = !body ? DARK
			            : i < 2 && up > -.1f ? GLASS
			            : up > -.75f && up < .2f ? WHITE
			                                     : DARK;
			face(a, b, c, d, paint, true);
		}
}
/* a flat piece between two points, thick enough to be seen */
static void bar(float x0, float y0, float z0, float x1, float y1, float z1, float thick, int paint)
{
	const float a[3] = {x0, y0 + thick, z0}, b[3] = {x1, y1 + thick, z1}, c[3] = {x1, y1 - thick, z1},
	            d[3] = {x0, y0 - thick, z0};
	face(a, b, c, d, paint, false);
}
static void plate(const float p[4][3], int paint)
{
	face(p[0], p[1], p[2], p[3], paint, false);
}
static void build_model(void)
{
	s_faces = s_corners = 0;
	loft(kBody, 6, true);
	loft(kBoom, 2, false);
	static const float fin[4][3] = {{0, .4f, -5.5f}, {0, 2.1f, -6.9f}, {0, 2.1f, -7.5f}, {0, .4f, -6.5f}};
	static const float wing[4][3] = {{-1.3f, .55f, -4.9f}, {1.3f, .55f, -4.9f}, {1.3f, .55f, -5.6f}, {-1.3f, .55f, -5.6f}};
	plate(fin, WHITE);
	plate(wing, DARK);
	for (int side = -1; side <= 1; side += 2) {
		float s = (float)side;
		bar(s * 1.05f, -1.75f, 2.4f, s * 1.05f, -1.75f, -1.9f, .09f, METAL);
		bar(s * .7f, -.8f, 1.1f, s * 1.05f, -1.75f, 1.2f, .08f, METAL);
		bar(s * .7f, -.7f, -.8f, s * 1.05f, -1.75f, -.9f, .08f, METAL);
	}
	bar(-.14f, 1.45f, 0, .14f, 1.45f, 0, .32f, METAL);
}

/* The way it looks: turned, tipped and banked (all in full circles), from a little way off. */
static struct {
	float m[3][3];
} s_view;
static void aim_view(float yaw, float pitch, float roll)
{
	float cy = wave(yaw + .25f), sy = wave(yaw), cp = wave(pitch + .25f), sp = wave(pitch), cr = wave(roll + .25f),
	      sr = wave(roll);
	const float yp[3][3] = {{cy, sy * sp, sy * cp}, {0, cp, -sp}, {-sy, cy * sp, cy * cp}};
	for (int i = 0; i < 3; ++i) {
		s_view.m[i][0] = yp[i][0] * cr + yp[i][1] * sr;
		s_view.m[i][1] = -yp[i][0] * sr + yp[i][1] * cr;
		s_view.m[i][2] = yp[i][2];
	}
}
#define EYE 24.0f /* how far the eye is, in the model's units */
static void turned(const float p[3], float out[3])
{
	for (int i = 0; i < 3; ++i) out[i] = s_view.m[i][0] * p[0] + s_view.m[i][1] * p[1] + s_view.m[i][2] * p[2];
}
/* onto the picture: 100 points to one unit of the model at its middle */
static void seen(const float q[3], float* x, float* y)
{
	float k = 100.0f * EYE / (EYE + q[2]);
	*x = q[0] * k;
	*y = -q[1] * k;
}
static void draw_heli(void* movie)
{
	s_pen = &s_heli_pen;
	INVOKE(movie, s_pen->value, 0, "clear", 0, 0);
	uint8_t order[FACES];
	float depth[FACES];
	int count = 0;
	for (int i = 0; i < s_faces; ++i) { /* far ones first */
		float sum = 0;
		for (int k = 0; k < 4; ++k) {
			const float* p = s_corner[s_face[i].at[k]];
			sum += s_view.m[2][0] * p[0] + s_view.m[2][1] * p[1] + s_view.m[2][2] * p[2];
		}
		int j = count++;
		for (; j > 0 && depth[j - 1] < sum; --j) depth[j] = depth[j - 1], order[j] = order[j - 1];
		depth[j] = sum;
		order[j] = (uint8_t)i;
	}
	for (int i = 0; i < count; ++i) {
		struct {
			float p[4][3];
			uint8_t paint, solid;
		} one, *f = &one;
		for (int k = 0; k < 4; ++k) turned(s_corner[s_face[order[i]].at[k]], one.p[k]);
		one.paint = s_face[order[i]].paint;
		one.solid = s_face[order[i]].solid;
		float a[3], b[3], n[3], c[3] = {0, 0, 0};
		for (int k = 0; k < 3; ++k) {
			a[k] = f->p[2][k] - f->p[0][k], b[k] = f->p[3][k] - f->p[1][k];
			for (int j = 0; j < 4; ++j) c[k] += f->p[j][k] / 4;
		}
		n[0] = a[1] * b[2] - a[2] * b[1], n[1] = a[2] * b[0] - a[0] * b[2], n[2] = a[0] * b[1] - a[1] * b[0];
		float len = root(n[0] * n[0] + n[1] * n[1] + n[2] * n[2]);
		if (len < 1e-5f) continue;
		float away = (n[0] * c[0] + n[1] * c[1] + n[2] * (c[2] + EYE)) / len; /* > 0: its back is to the eye */
		if (f->solid) { /* outward is away from the middle of the body */
			float out = 0, axis[3];
			const float model_mid[3] = {0, .1f, 0};
			turned(model_mid, axis);
			for (int k = 0; k < 3; ++k) out += n[k] * (c[k] - axis[k]);
			if (out < 0) away = -away, n[0] = -n[0], n[1] = -n[1], n[2] = -n[2];
			if (away > 0) continue;
		} else if (away > 0)
			n[1] = -n[1], n[2] = -n[2];
		float top = n[1] / len, back = (-.25f * n[0] + .35f * n[1] + .9f * n[2]) / len;
		/* close by it catches the light; out over the city it is a dark shape with a red edge */
		float light = (s_in_city ? .24f : .65f) + .45f * (top > 0 ? top : 0), glow = back > 0 ? back * .32f : 0;
		int color = mix(mix(0, kPaint[f->paint], unit(light)), 0xFF5C46, glow);
		float p[4][2];
		for (int k = 0; k < 4; ++k) seen(f->p[k], &p[k][0], &p[k][1]);
		poly(movie, color, 1, p, 4);
	}
	if (s_in_city) { /* the searchlight's lamp */
		static const float lamp[3] = {0, -.95f, 2.6f};
		float q[3], x, y;
		turned(lamp, q);
		seen(q, &x, &y);
		disc(movie, 0xFFF0E1, .25, x, y, 85, 85);
		disc(movie, 0xFFF0E1, .9, x, y, 32, 32);
	}
}

/* Where it is and how it looks: x, y in screen points, one unit of the model in screen points,
 * yaw (0 = flying into the picture, .25 = to the right), pitch and roll in full circles. */
typedef struct Flight {
	float t, x, y, size, yaw, pitch, roll;
} Flight;
static Flight orbit(float t)
{
	float a = (t - T_END) / LOOP; /* 0 at the far right of the circle */
	/* a wide, deep circle far out over the city, worked out in the header's drawing space */
	float z = 111 + 13 * wave(a), x = 36 + 17 * wave(a + .25f), y = 14.6f + 1.1f * wave(2 * a);
	Flight f = {t, LEFT + (805 + 1000 * x / z) / 2, TOP + (190 - 1000 * y / z) / 2, 500 / z,
	            -a - .021f * wave(2 * a), .014f, -.01f}; /* heading along the circle */
	return f;
}
static const Flight kWay[] = {
    {0.00f, -1500, 500, 330, .22f, .03f, .05f}, {0.55f, 1750, 1150, 430, .19f, .05f, .02f},
    {1.05f, 2900, 1180, 190, .12f, .07f, -.06f}, {1.60f, 3480, 760, 62, .07f, .06f, -.07f},
    {2.30f, 3700, 520, 17, -.02f, .04f, -.05f}, {3.00f, 3540, 425, 7, -.05f, .02f, -.03f},
};
#define WAYS (int)(sizeof kWay / sizeof kWay[0])
static float spline(float p0, float p1, float p2, float p3, float u)
{
	return .5f * (2 * p1 + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u +
	              (3 * p1 - p0 - 3 * p2 + p3) * u * u * u);
}
static Flight flight(float t)
{
	if (t >= T_END) return orbit(t);
	Flight way[WAYS + 2];
	for (int i = 0; i < WAYS; ++i) way[i] = kWay[i];
	way[WAYS] = orbit(T_END);
	way[WAYS + 1] = orbit(T_END + .6f);
	int i = 0;
	while (i < WAYS - 1 && t >= way[i + 1].t) ++i;
	float u = unit((t - way[i].t) / (way[i + 1].t - way[i].t));
	const Flight *a = &way[i ? i - 1 : 0], *b = &way[i], *c = &way[i + 1], *d = &way[i + 2];
	Flight f = {t, 0, 0, 0, 0, 0, 0};
	f.x = spline(a->x, b->x, c->x, d->x, u);
	f.y = spline(a->y, b->y, c->y, d->y, u);
	f.size = b->size + (c->size - b->size) * ease(u); /* never below zero */
	f.yaw = spline(a->yaw, b->yaw, c->yaw, d->yaw, u);
	f.pitch = spline(a->pitch, b->pitch, c->pitch, d->pitch, u);
	f.roll = spline(a->roll, b->roll, c->roll, d->roll, u);
	return f;
}

static bool build_heli(void* movie)
{
	UiValue stage = make(8, UI_ROOT);
	stage.value = UI_ROOT;
	if (!shape(movie, &s_heli, &stage, &s_heli_pen)) return false;
	/* the rotor: squashed by its holder, turning inside it */
	if (!object(movie, &s_rig, &stage, "flash.display.Sprite") || !shape(movie, &s_rotor, &s_rig.ui, &s_rotor_pen)) return false;
	s_pen = &s_rotor_pen;
	float p[24][2];
	for (int i = 0; i < 24; ++i) p[i][0] = 560 * wave((float)i / 24 + .25f), p[i][1] = 560 * wave((float)i / 24);
	poly(movie, 0x1A0A14, 0.16, p, 24);
	for (int blade = 0; blade < 4; ++blade) {
		float a = (float)blade / 4, c = wave(a + .25f), s = wave(a);
		const float q[4][2] = {{-s * 16, c * 16}, {560 * c - s * 16, 560 * s + c * 16},
		                       {560 * c + s * 16, 560 * s - c * 16}, {s * 16, -c * 16}};
		poly(movie, 0x0E0810, 0.75, q, 4);
	}
	ui_drop(&s_rotor_pen);
	flag(movie, &s_heli.ui, "visible", false);
	flag(movie, &s_rig.ui, "visible", false);
	s_drawn_yaw = -100;
	build_model();
	return true;
}

static void fly(void* movie, float t, bool every_time)
{
	Flight f = flight(t);
	bool city = t >= T_CITY;
	if (city != s_in_city) {
		UiValue stage = make(8, UI_ROOT);
		stage.value = UI_ROOT;
		uint64_t into = city ? s_part[CITY].ui.value : stage.value;
		INVOKE(movie, into, 0, "addChild", &s_heli.ui, 1);
		INVOKE(movie, into, 0, "addChild", &s_rig.ui, 1);
		s_in_city = city;
		every_time = true; /* other colours */
	}
	if (city) /* into the header's drawing space */
		f.x = (f.x - LEFT) * 2, f.y = (f.y - TOP) * 2, f.size *= 2;
	float dy = f.yaw - s_drawn_yaw, dp = f.pitch - s_drawn_pitch, dr = f.roll - s_drawn_roll;
	dy -= (float)(int)(dy + (dy < 0 ? -.5f : .5f));
	aim_view(f.yaw, f.pitch, f.roll);
	if (every_time || dy * dy + dp * dp + dr * dr > .016f * .016f) {
		draw_heli(movie);
		s_drawn_yaw = f.yaw, s_drawn_pitch = f.pitch, s_drawn_roll = f.roll;
	}
	float k = f.size / 100.0f;
	place(movie, &s_heli, f.x, f.y);
	size(movie, &s_heli, k, k);
	const float hub[3] = {0, 1.76f, 0}, up[3] = {0, 1, 0};
	float q[3], n[3], x, y;
	turned(hub, q);
	turned(up, n);
	seen(q, &x, &y);
	float tilt = n[2] < 0 ? -n[2] : n[2]; /* how much of the disc faces the eye */
	float squash = .07f + tilt + .10f;
	place(movie, &s_rig, f.x + x * k, f.y + y * k);
	size(movie, &s_rig, k * EYE / (EYE + q[2]), k * EYE / (EYE + q[2]) * (squash > 1 ? 1 : squash));
	turn(movie, &s_rig, n[0] * -57.3f);
	turn(movie, &s_rotor, (float)(int)(t * 1270) - 360.0f * (float)(int)(t * 1270 / 360));
}

/* ---- the scene over time ---- */
void scene_init(void* movie)
{
	s_part_at = s_step = 0;
	s_failed = s_placed = s_shown = s_flying_shown = s_in_city = false;
	s_since = s_start = s_last = 0;
	s_heli.ui = make(0, 0);
	s_build_pen = s_heli_pen = s_rotor_pen = make(0, 0); /* a new stage: the old list is gone */
	UiValue stage = make(8, UI_ROOT);
	if (!object(movie, &s_head, &stage, "flash.display.Sprite")) {
		s_failed = true;
		return;
	}
	stage_note(UI_ROOT, &s_head.ui);
	flag(movie, &s_head.ui, "visible", false);
	place(movie, &s_head, LEFT, TOP);
	size(movie, &s_head, .5f, .5f);
}

static int64_t clock_us(void)
{
	int64_t tv[2] = {0};
	if (!g_fnGettimeofday || ((int (*)(int64_t*, void*))g_fnGettimeofday)(tv, 0))
		return (int64_t)g_frame * 16667;
	return tv[0] * 1000000 + tv[1];
}

static void show_flying(void* movie, bool on)
{
	if (on == s_flying_shown || !s_heli.ui.type) return;
	s_flying_shown = on;
	flag(movie, &s_heli.ui, "visible", on);
	flag(movie, &s_rig.ui, "visible", on);
}

/* g: seconds since the header began to come up (large: all there); now: the scene's own time */
static void picture(void* movie, float g, float now)
{
	float day = ease(g / 1.0f);
	fade(movie, &s_part[SKY], day);
	float sun = ease(ramp(g, .35f, 1.25f));
	fade(movie, &s_part[SUN], .95f * ramp(g, .3f, .6f));
	place(movie, &s_part[SUN], 0, (float)(int)((1 - sun) * 190));
	size(movie, &s_part[FAR], 1, spring(ramp(g, .35f, 1.15f)));
	size(movie, &s_part[NEAR], 1, spring(ramp(g, .55f, 1.35f)));
	fade(movie, &s_part[SEA], .55f + .45f * day);
	for (int i = 0; i < 3; ++i) { /* the police: two flashes, a rest, the other colour */
		float q = now * .9f + (i == 1 ? .5f : i * .12f);
		q -= (float)(int)q;
		float flash = q < .5f ? wave(q * 2) : 0;
		fade(movie, &s_part[LIGHT + i], (float)(int)(flash * flash * ramp(g, 1.2f, 1.8f) * 12) / 12);
		float in = ramp(g, .08f + .16f * i, .65f + .16f * i), sway = 1.4f * wave(now / LOOP * 3 + i * .27f);
		size(movie, &s_part[PALM + i], 1, in > 0 ? spring(in) : 0);
		turn(movie, &s_part[PALM + i], (float)(int)(10 * (sway + (in < 1 ? 14 * (1 - in) * wave(in * 1.5f) : 0))) / 10);
	}
	/* the neon: stutters on, then holds, and catches now and then */
	float u = g - 1.45f, power = 1;
	if (u < 0) power = 0;
	else if (u < 1.17f) {
		static const float on[13] = {.9f, 0, 0, .7f, 0, 1, .15f, 0, 1, .3f, 1, .2f, 1};
		power = on[(int)(u / .09f)];
	} else {
		float z = now / LOOP;
		z = (z - (float)(int)z) * LOOP;
		for (int i = 0; i < 2; ++i) {
			float a = z - (i ? 12.6f : 5.2f);
			static const float catch_[6] = {.3f, 1, .2f, .9f, .45f, 1};
			if (a >= 0 && a < .5f) power = catch_[(int)(a / .0834f)];
		}
	}
	float tube = ramp(g, 1.1f, 1.4f);
	fade(movie, &s_part[NAME_SHADE], tube);
	fade(movie, &s_part[NAME_GLOW], power);
	fade(movie, &s_part[NAME_OFF], tube);
	fade(movie, &s_part[NAME_ON], power);
}

static void light(void* movie, float t, float strength)
{
	fade(movie, &s_part[CONE], strength);
	fade(movie, &s_part[SPOT], strength);
	if (strength <= 0) return;
	Flight f = flight(t);
	float a = (t - T_END) / LOOP;
	/* the lamp under its nose, in the header's drawing space */
	const float lamp[3] = {0, -.95f, 2.6f};
	float q[3], x, y;
	aim_view(f.yaw, f.pitch, f.roll);
	turned(lamp, q);
	seen(q, &x, &y);
	x = (f.x + x * f.size / 100 - LEFT) * 2;
	y = (f.y + y * f.size / 100 - TOP) * 2;
	float tx = 850 + 400 * wave(a + .33f) - 60 * wave(2 * a + .25f), ty = WATER - 38 + 8 * wave(2 * a);
	float dx = tx - x, dy = ty - y, far = root(dx * dx + dy * dy);
	/* the angle of the line, in degrees: a short series is near enough for turning a light */
	float ax = dx < 0 ? -dx : dx, ay = dy < 0 ? -dy : dy, r = ax > ay ? ay / (ax + 1e-3f) : ax / (ay + 1e-3f);
	float deg = r * (45.0f - (r - 1) * (14.0f + 3.8f * r));
	if (ay > ax) deg = 90 - deg;
	if (dx < 0) deg = 180 - deg;
	if (dy < 0) deg = -deg;
	place(movie, &s_part[CONE], x, y);
	turn(movie, &s_part[CONE], deg);
	size(movie, &s_part[CONE], far * .99f / 1000, 1);
	place(movie, &s_part[SPOT], tx, ty);
}

bool scene_ready(void)
{
	return !s_failed && s_part_at == PARTS;
}

void scene_tick(void* movie, bool visible)
{
	if (s_failed || !s_head.ui.type) return;
	if (s_part_at < PARTS) {
		if (!build_step(movie)) s_failed = true;
		return;
	}
	if (!s_heli.ui.type && !build_heli(movie)) {
		s_failed = true;
		return;
	}
	int64_t now = clock_us();
	if (!s_since) s_since = now;
	int state = g_introPlay;
	float t = state >= 2 ? (float)(now - s_start) / 1000000.0f : 0;
	if (state == 1) { /* the opening begins: the helicopter goes on top of everything */
		UiValue stage = make(8, UI_ROOT);
		INVOKE(movie, stage.value, 0, "addChild", &s_heli.ui, 1);
		INVOKE(movie, stage.value, 0, "addChild", &s_rig.ui, 1);
		s_in_city = false;
		s_drawn_yaw = -100; /* drawn again, in the near colours */
		s_start = now;
		s_since = now + (int64_t)(T_END * 1000000); /* where the circle starts */
		t = 0;
		g_introPlay = state = 2;
	}
	if (state == 2 && t >= T_OPEN && !g_open && !s_placed) {
		g_introOpen = 1;
		s_placed = true; /* asked for once */
	}
	/* cut short, closed again or over */
	if (state == 3 || (state && (t < 0 || t >= T_END || (t > T_OPEN + .4f && !g_open)))) {
		if (!g_open && !s_placed && state == 3) g_introOpen = 1;
		g_introPlay = state = 0;
		s_placed = false;
	}
	bool head = visible, heli = state == 2 || visible;
	if (head != s_shown) {
		s_shown = head;
		flag(movie, &s_head.ui, "visible", head);
	}
	show_flying(movie, heli);
	if (!head && !heli) return;
	if (now - s_last >= 0 && now - s_last < 10000) return;
	s_last = now;
	/* one clock for the circle, so a second opening finds it where it would be by now */
	const int64_t round = (int64_t)(LOOP * 1000000);
	float since = (float)(((now - s_since) % round + round) % round) / 1000000.0f;
	float g = state == 2 ? t - T_OPEN : 100;
	float flying = state == 2 ? t : T_END + since;
	if (state == 2) since = t - T_END + LOOP;
	if (head) picture(movie, g, since);
	light(movie, flying, head ? ease(ramp(flying, T_END - .9f, T_END - .1f)) : 0);
	fly(movie, flying, flying < T_END);
}
