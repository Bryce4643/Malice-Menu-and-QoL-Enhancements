/* Malice on the 0.8 base, drawing (game 01.003.001 only): the ring that fills while the touchpad is held, and the
 * helicopter that flies over the screen into the header the first time the menu opens.  Taken from Malice's scene.c
 * and finder_ui.c.  Runs where the menu draws, so it may use the game's UI calls.  GPL-3.
 * No variable here has a start value: they live in the zeroed room behind the menu. */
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

#include "../radio/module.h"
#include "extra.h"
extern Extra malice_extra;
extern uint8_t* loader_arguments; /* the menu's */
extern int32_t is_menu_open;
extern volatile int32_t malice_ring; /* 0 none, up to 100: how full (qol.c) */
int64_t write_log_line(const char* fmt, ...);
/* the menu's own: which page, the top row, where the rows sit, and what is on one */
extern int32_t menu_page_number, menu_scroll_top_index;
extern double menu_right_edge, menu_first_row_position, menu_row_height[2], list_scroll_animation_offset;
int64_t get_visible_row_height_count(int64_t page);
int64_t get_menu_row(int64_t page, int32_t index, uint8_t* row, uint8_t* text);
double get_style_offset(uint32_t slot);

static uint64_t s_game;
#define GET ((UiMemberFn)(s_game + 0x0335fd0))
#define SET ((UiMemberFn)(s_game + 0x1e6a0c0))
#define CREATE ((UiCreateFn)(s_game + 0x1e7b2b0))
#define INVOKE ((UiInvokeFn)(s_game + 0x239d040))
#define FIND ((UiCreateFn)(s_game + 0x8d43eb0))

/* the opening, in seconds; screen points as Malice laid them out, then moved onto the header picture */
#define T_END 3.6f
#define T_CITY 2.3f /* it is in the header: from here on the header's own picture carries it */
#define LOOP 15.0f
#define LEFT 2804.0f
#define TOP 367.0f
#define WIDE 1280
#define MID (WIDE / 2)
#define STRETCH 1.259375f /* the header picture is 806 points for the 640 it was laid out in */
#define TSC_HZ 1596300000.0f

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

static UiValue s_root, s_heli, s_rig, s_rotor, s_heliPen, s_rotorPen, s_ring, s_ringPen, *s_pen;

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
static void poly(void* movie, int color, double alpha, const float (*p)[2], int count)
{
	begin_fill(movie, color, alpha);
	for (int i = 0; i <= count; ++i) to(movie, i ? "lineTo" : "moveTo", p[i % count][0], p[i % count][1]);
	end_fill(movie);
}

static float unit(float v)
{
	return v < 0 ? 0 : v > 1 ? 1 : v;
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
static int mix(int a, int b, float t)
{
	int out = 0;
	for (int shift = 0; shift < 24; shift += 8) {
		int from = (a >> shift) & 255, to_ = (b >> shift) & 255;
		out |= (int)((float)from + (float)(to_ - from) * t) << shift;
	}
	return out;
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
	s_pen = &s_heliPen;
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
		float light = .65f + .45f * (top > 0 ? top : 0), glow = back > 0 ? back * .32f : 0;
		int color = mix(mix(0, kPaint[f->paint], unit(light)), 0xFF5C46, glow);
		float p[4][2];
		for (int k = 0; k < 4; ++k) seen(f->p[k], &p[k][0], &p[k][1]);
		poly(movie, color, 1, p, 4);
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
	Flight f = {t, LEFT + (MID + 1000 * x / z * WIDE / 1610) / 2, TOP + (190 - 1000 * y / z) / 2, 500 / z,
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


static void forget(void)
{
	s_root = s_heli = s_rig = s_rotor = s_heliPen = s_rotorPen = s_ring = s_ringPen = make(0, 0);
}
static bool get_root(void* movie)
{
	ui_drop(&s_root);
	s_root = make(0, 0);
	return FIND(movie, &s_root, "root", 0, 0, 0) && s_root.type;
}

static bool build_heli(void* movie)
{
	if (!get_root(movie) || !shape(movie, &s_heli, &s_root, &s_heliPen)) return false;
	/* the rotor: squashed by its holder, turning inside it */
	if (!object(movie, &s_rig, &s_root, "flash.display.Sprite") || !shape(movie, &s_rotor, &s_rig, &s_rotorPen)) return false;
	s_pen = &s_rotorPen;
	float p[24][2];
	for (int i = 0; i < 24; ++i) p[i][0] = 560 * wave((float)i / 24 + .25f), p[i][1] = 560 * wave((float)i / 24);
	poly(movie, 0x1A0A14, 0.16, p, 24);
	for (int blade = 0; blade < 4; ++blade) {
		float a = (float)blade / 4, c = wave(a + .25f), s = wave(a);
		const float q[4][2] = {{-s * 16, c * 16}, {560 * c - s * 16, 560 * s + c * 16},
		                       {560 * c + s * 16, 560 * s - c * 16}, {s * 16, -c * 16}};
		poly(movie, 0x0E0810, 0.75, q, 4);
	}
	ui_drop(&s_rotorPen);
	build_model();
	return true;
}

static void fly(void* movie, float t)
{
	Flight f = flight(t);
	f.x = LEFT + (f.x - LEFT) * STRETCH;
	f.y = TOP + (f.y - TOP) * STRETCH;
	f.size *= STRETCH;
	aim_view(f.yaw, f.pitch, f.roll);
	draw_heli(movie);
	float k = f.size / 100.0f;
	put(movie, &s_heli, "x", f.x);
	put(movie, &s_heli, "y", f.y);
	put(movie, &s_heli, "scaleX", k);
	put(movie, &s_heli, "scaleY", k);
	const float hub[3] = {0, 1.76f, 0}, up[3] = {0, 1, 0};
	float q[3], n[3], x, y;
	turned(hub, q);
	turned(up, n);
	seen(q, &x, &y);
	float tilt = n[2] < 0 ? -n[2] : n[2]; /* how much of the disc faces the eye */
	float squash = .07f + tilt + .10f, across = k * EYE / (EYE + q[2]);
	put(movie, &s_rig, "x", f.x + x * k);
	put(movie, &s_rig, "y", f.y + y * k);
	put(movie, &s_rig, "scaleX", across);
	put(movie, &s_rig, "scaleY", across * (squash > 1 ? 1 : squash));
	put(movie, &s_rig, "rotation", n[0] * -57.3f);
	put(movie, &s_rotor, "rotation", (float)(int)(t * 1270) - 360.0f * (float)(int)(t * 1270 / 360));
}

static void opening(void* movie)
{
	static int32_t state; /* 0 waiting for the first opening, 1 flying, 2 over */
	static uint64_t began;
	if (state == 2) return;
	if (!state) {
		if (!is_menu_open) return;
		state = 2;
		if (malice_extra.qol[Q_NO_OPENING]) return;
		if (!build_heli(movie)) {
			write_log_line("malice: the opening could not be drawn");
			return;
		}
		state = 1;
		began = __builtin_ia32_rdtsc();
		write_log_line("malice: opening");
	}
	float t = (float)(__builtin_ia32_rdtsc() - began) / TSC_HZ;
	if (t < T_CITY && is_menu_open) {
		fly(movie, t);
		return;
	}
	state = 2;
	if (get_root(movie)) {
		INVOKE(movie, s_root.value, 0, "removeChild", &s_heli, 1);
		INVOKE(movie, s_root.value, 0, "removeChild", &s_rig, 1);
	}
	ui_drop(&s_heliPen), ui_drop(&s_rotor), ui_drop(&s_rig), ui_drop(&s_heli), ui_drop(&s_root);
}

/* A ring that fills while the touchpad is held, with a touchpad in it. */
#define RING_X 3560.0f
#define RING_Y 540.0f
#define RING_STEPS 60
static void hold_ring(void* movie)
{
	static int32_t drawn; /* pieces of the ring shown, plus one; 0 nothing */
	int32_t full = malice_ring, now = full > 0 ? 1 + (full < 100 ? full : 100) * RING_STEPS / 100 : 0;
	if (now == drawn) return;
	if (!s_ring.type) {
		if (!now || !get_root(movie) || !shape(movie, &s_ring, &s_root, &s_ringPen)) return;
		ui_drop(&s_root);
		drawn = 0;
	}
	s_pen = &s_ringPen;
	if (!now || !drawn || now < drawn) {
		INVOKE(movie, s_pen->value, 0, "clear", 0, 0);
		drawn = 0;
		if (now) { /* the dark disc and the touchpad on it */
			float p[32][2];
			for (int i = 0; i < 32; ++i) p[i][0] = RING_X + 70 * wave((float)i / 32 + .25f), p[i][1] = RING_Y + 70 * wave((float)i / 32);
			poly(movie, 0x101010, 0.75, p, 32);
			const float pad[4][2] = {{RING_X - 30, RING_Y - 19}, {RING_X + 30, RING_Y - 19}, {RING_X + 24, RING_Y + 19}, {RING_X - 24, RING_Y + 19}};
			poly(movie, 0xFFFFFF, 0.9, pad, 4);
			drawn = 1;
		}
	}
	for (int32_t i = drawn ? drawn - 1 : 0; drawn && i < now - 1; ++i) { /* from the top, clockwise */
		float a = (float)i / RING_STEPS, b = a + 1.3f / RING_STEPS;
		float as = wave(a), ac = wave(a + .25f), bs = wave(b), bc = wave(b + .25f);
		const float piece[4][2] = {{RING_X + 56 * as, RING_Y - 56 * ac}, {RING_X + 56 * bs, RING_Y - 56 * bc},
		                           {RING_X + 46 * bs, RING_Y - 46 * bc}, {RING_X + 46 * as, RING_Y - 46 * ac}};
		poly(movie, 0xF0304A, 1, piece, 4);
	}
	drawn = now;
}

/* ---- on/off rows: Malice's sliding switch over the menu's plain one, on every page ---- */
#define SLOTS 20
#define SW_W 78.0
#define SW_H 40.0
#define DIAL 32.0
#define SLIDE .17f
enum { GREY, GREEN, KNOB, PARTS };
static struct {
	UiValue part[PARTS];
	const int32_t* value; /* whose switch this place shows; 0 = hidden */
	uint64_t began;       /* 0 = standing still */
	float from, at;       /* 0 off .. 1 on */
	int32_t made, on;
} s_switch[SLOTS];

static void shown(void* movie, UiValue* object, bool on)
{
	UiValue v = make(2, on);
	SET(movie, object->value, "visible", &v, 0, 0);
}
static void pill(void* movie, int color, double alpha, double x, double y, double w, double h)
{
	UiValue shape_[6] = {num(x), num(y), num(w), num(h), num(h), num(h)};
	begin_fill(movie, color, alpha);
	INVOKE(movie, s_pen->value, 0, "drawRoundRect", shape_, 6);
	end_fill(movie);
}
static bool build_switch(void* movie, int slot)
{
	if (!get_root(movie)) return false;
	static UiValue pen;
	for (int i = 0; i < PARTS; ++i) {
		if (!shape(movie, &s_switch[slot].part[i], &s_root, &pen)) return false;
		shown(movie, &s_switch[slot].part[i], false);
		s_pen = &pen;
		if (i == GREY) pill(movie, 0x0A0A0A, 0.45, -2, -2, SW_W + 4, SW_H + 4);
		if (i == KNOB)
			pill(movie, 0xFFFFFF, 1, 0, 0, DIAL, DIAL);
		else
			pill(movie, i == GREY ? 0x5C5C66 : 0x2EBD59, 1, 0, 0, SW_W, SW_H);
		ui_drop(&pen);
	}
	ui_drop(&s_root);
	s_switch[slot].made = 1;
	return true;
}
static void pose(void* movie, int slot, float at)
{
	s_switch[slot].at = at;
	put(movie, &s_switch[slot].part[GREEN], "alpha", at);
	put(movie, &s_switch[slot].part[KNOB], "x", menu_right_edge - SW_W + (SW_H - DIAL) / 2 + at * (SW_W - SW_H));
}
static void switches(void* movie)
{
	static uint8_t row[64], text[256];
	int64_t rows = is_menu_open ? get_visible_row_height_count(menu_page_number) : 0;
	uint64_t now = __builtin_ia32_rdtsc();
	for (int slot = 0; slot < SLOTS; ++slot) {
		const int32_t* value = 0;
		if (slot < rows && get_menu_row(menu_page_number, menu_scroll_top_index + slot, row, text) && row[0] == 2)
			value = *(const int32_t**)(row + 16);
		const int32_t* before = s_switch[slot].value;
		if (!value) {
			if (before)
				for (int i = 0; i < PARTS; ++i) shown(movie, &s_switch[slot].part[i], false);
			s_switch[slot].value = 0;
			continue;
		}
		if (!s_switch[slot].made && !build_switch(movie, slot)) continue;
		double top = menu_row_height[1] * slot + menu_first_row_position + (menu_row_height[1] - SW_H) / 2
		             - get_style_offset(slot) + list_scroll_animation_offset;
		int32_t on = *value != 0;
		for (int i = 0; i < PARTS; ++i) {
			double inset = i == KNOB ? (SW_H - DIAL) / 2 : 0;
			if (i != KNOB) put(movie, &s_switch[slot].part[i], "x", menu_right_edge - SW_W);
			put(movie, &s_switch[slot].part[i], "y", top + inset);
		}
		if (before != value) { /* another row here now: no slide */
			s_switch[slot].value = value, s_switch[slot].on = on, s_switch[slot].began = 0;
			pose(movie, slot, on);
			for (int i = 0; i < PARTS; ++i) shown(movie, &s_switch[slot].part[i], true);
			continue;
		}
		if (on != s_switch[slot].on) s_switch[slot].on = on, s_switch[slot].from = s_switch[slot].at, s_switch[slot].began = now;
		if (!s_switch[slot].began) {
			pose(movie, slot, on); /* the menu may have moved */
			continue;
		}
		float t = (float)(now - s_switch[slot].began) / TSC_HZ / SLIDE;
		if (t >= 1) t = 1, s_switch[slot].began = 0;
		t = t * t * (3.0f - 2.0f * t);
		pose(movie, slot, s_switch[slot].from + ((float)on - s_switch[slot].from) * t);
	}
}
static void forget_switches(void)
{
	for (int slot = 0; slot < SLOTS; ++slot) s_switch[slot].made = 0, s_switch[slot].value = 0;
}

/* The icons of our rows on the main page: a star for the favorites, sparkles for Quality of Life, a note for the radio, a plug for the plugins. */
static UiValue s_icon[4], s_iconPen;
static int32_t s_iconMade, s_iconOn[4];
static void icons(void* movie)
{
	static uint8_t row[64], text[256];
	double at[4] = {-1, -1, -1, -1};
	if (is_menu_open && menu_page_number == 0)
		for (int slot = 0, rows = get_visible_row_height_count(0); slot < rows; ++slot)
			if (get_menu_row(0, menu_scroll_top_index + slot, row, text) && row[0] == 1 && (row[1] == 79 || row[1] == QOL_PAGE || row[1] == RADIO_PAGE || row[1] == PLUG_PAGE))
				at[row[1] == 79 ? 0 : row[1] == QOL_PAGE ? 1 : row[1] == RADIO_PAGE ? 2 : 3] = menu_row_height[1] * slot + menu_first_row_position + menu_row_height[1] / 2
				                         - get_style_offset(slot) + list_scroll_animation_offset;
	if (!s_iconMade) {
		if (at[0] < 0 || !get_root(movie)) return;
		for (int i = 0; i < 4; ++i) {
			if (!shape(movie, &s_icon[i], &s_root, &s_iconPen)) return;
			s_pen = &s_iconPen;
			if (!i) { /* a star: five points over a middle */
				float p[10][2];
				for (int k = 0; k < 10; ++k) {
					float r = k & 1 ? 8.0f : 19.0f;
					p[k][0] = r * wave((float)k / 10), p[k][1] = -r * wave((float)k / 10 + .25f);
				}
				poly(movie, 0xFFFFFF, 1, p, 10);
			} else if (i == 3) { /* a plug: two pins, the body and its cable */
				static const float part[4][4][2] = {
				    {{-9, -17}, {-4, -17}, {-4, -6}, {-9, -6}},
				    {{4, -17}, {9, -17}, {9, -6}, {4, -6}},
				    {{-14, -6}, {14, -6}, {8, 9}, {-8, 9}},
				    {{-3, 9}, {3, 9}, {3, 18}, {-3, 18}}};
				for (int n = 0; n < 4; ++n) poly(movie, 0xFFFFFF, 1, part[n], 4);
			} else if (i == 2) { /* a note: two heads, their stems and the beam */
				static const float part[5][4][2] = {
				    {{-14, 12}, {-9, 7}, {-2, 11}, {-7, 16}},
				    {{6, 7}, {11, 2}, {18, 6}, {13, 11}},
				    {{-5, -12}, {-2, -13}, {-2, 12}, {-5, 13}},
				    {{15, -17}, {18, -18}, {18, 7}, {15, 8}},
				    {{-5, -12}, {18, -18}, {18, -11}, {-5, -5}}};
				for (int n = 0; n < 5; ++n) poly(movie, 0xFFFFFF, 1, part[n], 4);
			} else { /* sparkles: a large four-pointed one and two small */
				static const float spot[3][3] = {{-4, 3, 16}, {12, -11, 8}, {13, 12, 6}};
				for (int n = 0; n < 3; ++n) {
					float x = spot[n][0], y = spot[n][1], r = spot[n][2], w = r * .24f;
					const float p[8][2] = {{x, y - r}, {x + w, y - w}, {x + r, y}, {x + w, y + w},
					                       {x, y + r}, {x - w, y + w}, {x - r, y}, {x - w, y - w}};
					poly(movie, 0xFFFFFF, 1, p, 8);
				}
			}
			ui_drop(&s_iconPen);
			s_iconOn[i] = 1;
		}
		ui_drop(&s_root);
		s_iconMade = 1;
	}
	for (int i = 0; i < 4; ++i) {
		int32_t on = at[i] >= 0;
		if (on != s_iconOn[i]) s_iconOn[i] = on, shown(movie, &s_icon[i], on);
		if (on) {
			put(movie, &s_icon[i], "x", menu_right_edge - 787 + 42);
			put(movie, &s_icon[i], "y", at[i]);
		}
	}
}

/* Called right after the menu has drawn, with what it drew from. */
extern struct RadioModule* g_module;

void malice_draw(uint8_t* hud)
{
	static void* known;
	if (!loader_arguments) return;
	s_game = *(volatile uint64_t*)(loader_arguments + 16);
	uint8_t* holder = hud ? *(uint8_t**)(hud + 0xc0) : 0;
	void* movie = holder ? *(void**)(holder + 0x18) : 0;
	if (!s_game || !movie) return;
	if (movie != known) known = movie, forget(), forget_switches(), s_iconMade = 0; /* a new stage: what was on the old one went with it */
	opening(movie);
	switches(movie);
	icons(movie);
	hold_ring(movie);
	if (g_module && g_module->magic == MODULE_MAGIC) g_module->draw(movie, (uintptr_t)hud); /* the plugins' texts and boxes */
}
