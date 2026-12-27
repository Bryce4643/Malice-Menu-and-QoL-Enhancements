/* What the options of visual_sites.h do, plus first person, gyro aim and the criminal profile, which
 * need no change to the game's code.  Which places matter was learned from Leonida Enhanced Edition
 * (lowbit) and, for first person, Kerosene (MIT, (c) ACDevkit); the code here is our own. */
#include "globals.h"
#include "natives.h"
#include "offsets.h"
#include "runtime.h"
#include "visual.h"

#ifndef PN
#define PN(rva) (MALICE_GAME_BASE + UINT64_C(rva))
#endif
#define AT(type, rva) (*(volatile type*)(uintptr_t)PN(rva))
#define KEEP_IT __attribute__((used))

uintptr_t g_goTemp, g_goTint, g_goCut, g_goNoCut, g_goLens, g_goStick, g_goCamera, g_goStance;
float g_gdRoll;
static volatile bool s_hip; /* first person asked for by the menu, no sights, no scope */
static uintptr_t s_view; /* the component that holds the view mode: +0x98 now, +0xa8 asked for (-1 nothing) */

void look_init(void)
{
	g_goTemp = PN(0x14c0e68);
	g_goTint = PN(0x14c0e7b);
	g_goCut = PN(0x4fd01e6);
	g_goNoCut = PN(0x4fd036f);
	g_goLens = PN(0x173a364);
	g_goStick = PN(0x838a8fe);
	g_goCamera = PN(0x17444f0);
	g_goStance = PN(0xfaadf0);
	g_goFriend = PN(0x3bdb36);
}

static float limit(float v, float lo, float hi)
{
	return v < lo ? lo : v > hi ? hi : v;
}
static bool heap(uintptr_t p)
{
	return p > 0x10000 && p < UINT64_C(0x800000000000) && !(p & 7);
}

/* ---- Picture presets: the game's own from Photo Mode, on top of what it chose for this frame ---- */
static void preset_add(uint32_t name)
{
	typedef struct Entry {
		uint32_t name, pad;
		uintptr_t preset;
	} Entry;
	const Entry* list = (const Entry*)AT(uintptr_t, 0xd6b2bd8);
	uint32_t lo = 0, hi = AT(uint16_t, 0xd6b2be0);
	if (!list) return;
	while (lo < hi) {
		uint32_t mid = (lo + hi) / 2;
		if (list[mid].name < name)
			lo = mid + 1;
		else
			hi = mid;
	}
	if (lo >= AT(uint16_t, 0xd6b2be0) || list[lo].name != name || !list[lo].preset) return;
	((void (*)(uintptr_t, int, float))PN(0x384d7b0))(list[lo].preset, -1, 1.0f);
	++g_lkLog[3];
}

void look_preset(int which)
{
	if (g_visLensFlare) preset_add(0x17e9ad94); /* PhotoMode_LensFlaresMin */
	if (g_lkBloom) preset_add(0x45a1580f);      /* PhotoMode_BloomMin */
	((void (*)(int))PN(0x210f4e0))(which);
}

/* ---- Yellow tint: hot, dry weather gets no warmer or greener than a sunny day ---- */
static float s_tintShare;
static float tint_value(float now, float most)
{
	return now > most ? now + (most - now) * s_tintShare : now;
}
KEEP_IT void look_temp(float (*v)[8])
{
	float warm = AT(float, 0xd6b7e58), wet = AT(float, 0xd6b62f0) + 2.0f * AT(float, 0xd6b61e4);
	float share = limit((warm - 0.78f) * 50.0f, 0, 1.0f) * (1.0f - limit(wet, 0, 1.0f));
	s_tintShare += limit(share - s_tintShare, -0.01f, 0.01f); /* over about three seconds */
	for (int i = 1; i < 8; ++i) v[0][i] = 0;
	v[0][0] = tint_value(warm, 0.75f);
}
KEEP_IT void look_tint(float (*v)[8])
{
	for (int i = 1; i < 8; ++i) v[0][i] = 0;
	v[0][0] = tint_value(AT(float, 0xd6b7e5c), 0.5f);
}

/* ---- Field of view: the picture's half width as a share of the game's ---- */
static float x87_atan2(float y, float x)
{
	float r;
	__asm__("fpatan" : "=t"(r) : "0"(x), "u"(y) : "st(1)");
	return r;
}
static float x87_tan(float a)
{
	float one, r;
	__asm__("fptan" : "=t"(one), "=u"(r) : "0"(a));
	return r / one;
}
static bool first_person(void)
{
	uintptr_t view = __atomic_load_n(&s_view, __ATOMIC_RELAXED);
	return view && *(volatile int32_t*)(view + 0x98) == 2;
}
static float fov_scale(float degrees, float aspect)
{
	if (!(aspect > 1.742f && aspect < 1.813f) || !(degrees > 1.0f && degrees < 150.0f)) return degrees;
	int share = first_person() ? g_fovFirst : g_fovThird;
	if (share == 100 || share < 50 || share > 200) return degrees;
	float half = x87_tan(degrees * 0.00872664626f) * (float)share * 0.01f;
	return x87_atan2(half, 1.0f) * 114.591559f;
}
KEEP_IT void look_camera(float* degrees)
{
	*degrees = fov_scale(*degrees, AT(float, 0xe6d8238));
	++g_lkLog[4];
}
void look_slot(uint8_t* to, const uint8_t* from)
{
	((void (*)(uint8_t*, const uint8_t*))PN(0x9782b0))(to, from);
	*(float*)(to + 0x50) = fov_scale(*(float*)(to + 0x50), AT(float, 0xe6d8238));
}
KEEP_IT void look_lens(float (*v)[8])
{
	v[0][0] = fov_scale(v[0][0], v[1][0]);
}

/* ---- Lying down: the game can, but nothing in it ever asks.  Double tap crouch. ----
 * The game's own list of the actions triggered in this frame, whatever button they are on. */
#define ACT_CROUCH UINT32_C(0x4830a7c7)
static bool acted(uint32_t action)
{
	uintptr_t all = AT(uintptr_t, 0xd7432d0);
	if (!heap(all)) return false;
	uint32_t n = *(volatile uint32_t*)(all + 0xe94);
	const uintptr_t* list = *(const uintptr_t* volatile*)(all + 0xe98);
	if (n > 512 || !list) return false;
	bool found = false;
	for (uint32_t i = 0; i < n; ++i) {
		uintptr_t entry = list[i];
		if (!heap(entry)) break;
		uint32_t is = *(const uint32_t*)(entry + 0x24);
		found |= is == action;
		if (g_ptLog && is != g_actLog[(g_actN - 1) & 63][1]) { /* for look_pad.py only */
			g_actLog[g_actN & 63][0] = (uint32_t)g_frame;
			g_actLog[g_actN & 63][1] = is;
			++g_actN;
		}
	}
	return found;
}

/* Runs once a frame for the player on foot.  0: the game goes on as always, else where it goes on. */
KEEP_IT int look_stance(int stance, int flags)
{
	static bool held;
	static uint32_t tapped, quiet;
	static int before = -1;
	uint32_t now = AT(uint32_t, 0xe6b5d30);
	g_lkLog[12] = stance;
	bool on = acted(ACT_CROUCH), tap = on && !held;
	held = on;
	if (quiet) { /* what the game makes of the second tap must not undo it */
		if (now - quiet < 700) return 0xfa776e - 0xfa7625;
		quiet = 0;
		before = -1;
	}
	if (!tap) return 0;
	++g_lkLog[11];
	int was = before;
	bool twice = now - tapped < 900; /* the game reports the second of two quick taps some 350 ms late */
	g_lkLog[14] = (int32_t)(now - tapped);
	g_lkLog[15] = flags;
	before = stance;
	tapped = now;
	if (!twice || stance < 0 || stance > 2 || was < 0 || was > 2 || flags & 0xc40000) return 0;
	quiet = now | 1;
	++g_lkLog[5];
	if (was != 2) return 0xfa78c8 - 0xfa7625;               /* the game's own "lie down" */
	return stance ? 0xfa78d2 - 0xfa7625 : 0xfa776e - 0xfa7625; /* its "stand up" */
}

/* ---- Smooth steering: the first bit of the stick turns less, full lock stays full ---- */
KEEP_IT void look_stick(float (*v)[8], uint8_t* pad)
{
	(void)v;
	if ((uintptr_t)pad != PN(0xdf7fcb0) || !g_spIn || g_spNow < 3 || g_pNoclip) return;
	float* x = (float*)(pad + 0x38);
	*x *= 0.4f + 0.6f * *x * *x;
	++g_lkLog[6];
}

/* ---- First person: ask the game's own view switch for it, every frame ---- */
static uintptr_t view_find(void)
{
	const uint32_t key = 0x2b95ea5e;
	uint32_t groups = AT(uint32_t, 0xd7431a0), group = key >> 7;
	uintptr_t table = AT(uintptr_t, 0xd7431a8);
	if (!groups || groups > 0x100000 || (groups & (groups - 1)) || !table) return 0;
	for (int tries = 0; tries < 8; ++tries, ++group) {
		const uint8_t* g = (const uint8_t*)(table + (uint64_t)(group & (groups - 1)) * 0x110);
		bool room = false;
		for (int i = 0; i < 16; ++i) {
			room |= g[i] == 0x80;
			if (g[i] != (key & 127) || *(const uint32_t*)(g + 0x10 + i * 16) != key) continue;
			uintptr_t view = *(const uintptr_t*)(g + 0x18 + i * 16);
			if (!heap(view)) return 0;
			int32_t mode = *(volatile int32_t*)(view + 0x98), asked = *(volatile int32_t*)(view + 0xa8);
			return mode >= 0 && mode <= 2 && asked >= -1 && asked <= 2 ? view : 0;
		}
		if (room) return 0;
	}
	return 0;
}

static int s_fpHeld; /* 0 the game's, 1 ours, more: frames left until the game's value goes back */
static void view_tick(void)
{
	static uintptr_t held;
	uintptr_t view = view_find();
	__atomic_store_n(&s_view, view, __ATOMIC_RELAXED);
	cycle_seen(view ? *(volatile int32_t*)(view + 0x98) : -1, view ? *(volatile int32_t*)(view + 0xb0) : -1); /* +0xb0: which distance */
	g_lkLog[7] = view ? *(int32_t*)(view + 0x98) : -1;
	/* Aiming in the first person asked for here (+0xda), so without the sights: with them, or in a
	 * scope, the game takes the request back or uses another kind of camera. */
	uintptr_t director = AT(uintptr_t, 0xad0fd40);
	g_lkCross = view && heap(director) && *(volatile int32_t*)(view + 0x98) == 2 && *(volatile uint8_t*)(view + 0xda) &&
	            *(volatile uint8_t*)(director + 0x300) == 1 && *(volatile int32_t*)(director + 0x258) == 1;
	g_lkLog[13] = g_lkCross;
	s_hip = view && heap(director) && *(volatile int32_t*)(view + 0x98) == 2 && *(volatile uint8_t*)(view + 0xda) &&
	        *(volatile int32_t*)(director + 0x258) == 1;
	if (!view) {
		s_fpHeld = 0;
		return;
	}
	if (view != held) {
		held = view;
		s_fpHeld = 0;
	}
	volatile int32_t* asked = (volatile int32_t*)(view + 0xa8);
	if (!g_pNoclip && ((g_fpOn && (!g_spIn || g_fpCar)) || (!g_fpOn && cycle_first()))) {
		*asked = 2;
		s_fpHeld = 1;
	} else if (s_fpHeld == 1) {
		*asked = 0;
		s_fpHeld = 60;
	} else if (s_fpHeld > 1) {
		bool back = *(volatile int32_t*)(view + 0x98) == 0;
		if (--s_fpHeld == 1 || back) {
			*asked = -1;
			s_fpHeld = 0;
		} else
			*asked = 0;
	}
}
/* The game's own crosshair element, each time it changes.  Aiming in first person without the sights
 * the game only swaps its type for one that draws nothing; the gun's own type is put back then. */
#define NO_CROSS ((int32_t)0x94638209)
static void cross_note(const uint8_t* e, int32_t shown)
{
	volatile CrossNote* n = &g_crNote[(uint32_t)__atomic_fetch_add(&g_crN, 1, __ATOMIC_RELAXED) % 64];
	n->element = (uintptr_t)e;
	n->changed = *(uint32_t*)(e + 0x14c);
	n->clock = AT(uint32_t, 0xe6b5d30);
	n->type = *(int32_t*)(e + 0x158);
	n->alpha = *(float*)(e + 0x15c);
	n->size = *(float*)(e + 0x160);
	n->lock = shown;
	n->style = *(int32_t*)(e + 0x18c);
	n->visible = e[0x155];
	n->aiming = e[0x191];
	n->empty = e[0x192];
	n->ready = e[0x194];
	n->first = (uint8_t)s_hip;
	uint8_t up = 0;
	const uint8_t* p = *(uint8_t* const*)(e + 0x70);
	for (int i = 0; i < 8 && p; ++i, p = *(uint8_t* const*)(p + 0x70)) up |= (uint8_t)((p[0x155] & 1) << i);
	n->parents = up;
}
void look_cross(uint8_t* e, void* screen)
{
	static uint8_t* of;
	static int32_t gun, shown;
	int32_t type = *(int32_t*)(e + 0x158);
	if (e != of) of = e, gun = 0, shown = type;
	if (*(uint32_t*)(e + 0x14c) & 0x200) shown = type; /* the game has just sent it */
	if (type != NO_CROSS) gun = type;
	int32_t want = type == NO_CROSS && gun && e[0x191] && s_hip ? gun : type;
	if (want != shown) {
		((void (*)(void*, const char*, int, double))PN(0x2395bd0))(screen, (const char*)PN(0x9bbf1ef), 1, (double)want);
		shown = want;
	}
	if (g_crOn) cross_note(e, shown);
	((void (*)(uint8_t*, void*))PN(0x1b00510))(e, screen);
}
bool look_busy(void)
{
	return s_fpHeld != 0;
}

/* ---- Criminal profile: no score below zero ---- */
static void profile_tick(void)
{
	uintptr_t all = AT(uintptr_t, 0xc282b30);
	if (!heap(all)) return;
	uint32_t groups = *(uint32_t*)(all + 0x148);
	uintptr_t table = *(uintptr_t*)(all + 0x150);
	if (!heap(table) || !groups || groups > 64) return;
	for (uint32_t n = 0; n < groups; ++n) {
		uint8_t* g = (uint8_t*)table + (uint64_t)n * 0x1710;
		for (int i = 0; i < 16; ++i) {
			float* score = (float*)(g + 0x18 + i * 0x170 + 0x144);
			if (g[i] & 0x80 || !(*score < 0)) continue;
			*score = 0;
			++g_lkLog[8];
		}
	}
}

void look_script(void)
{
	view_tick();
	g_gdRoll = (float)g_gdChance * 0.01f;
	if (g_ncpOn && (uint32_t)g_frame % 10 == 0) profile_tick();
}

/* ---- Gyro aim: the controller's turn moves the camera's own angles while L2 aims a weapon ---- */
void look_pad(uint32_t* pad)
{
	static float down[3];
	static uint64_t last;
	const float *force = (const float*)(pad + 7), *turn = (const float*)(pad + 10);
	uint64_t now = *(const uint64_t*)(pad + 20);
	float dt = (float)(int64_t)(now - last) * 0.000001f;
	last = now;
	if (!g_gyOn) return;
	for (int i = 0; i < 3; ++i)
		if (force[i] > -4.0f && force[i] < 4.0f) down[i] += (force[i] - down[i]) * 0.08f;
	if (!(dt > 0.001f && dt < 0.1f)) return;
	if (!(pad[0] & 0x100) || g_open || g_ui_active || g_spIn || g_pNoclip) return;
	uintptr_t director = AT(uintptr_t, 0xad0fd40);
	if (!heap(director) || *(volatile uint8_t*)(director + 0x300) != 1) return; /* 1: the weapon is up */
	uintptr_t camera = *(volatile uintptr_t*)(director + 0x230);
	if (!heap(camera)) return;
	uintptr_t kind = *(uintptr_t*)camera;
	float* angle = kind == PN(0xa23b218) ? (float*)(camera + 0x2e70) : kind == PN(0xa23afb0) ? (float*)(camera + 0x2ca0) : 0;
	if (!angle) return;
	/* Only if this really is the heading the camera looks along. */
	const float* ahead = (const float*)(camera + 0x30);
	float off = angle[0] - x87_atan2(-ahead[0], ahead[1]);
	if (off > 3.14159265f) off -= 6.2831853f;
	if (off < -3.14159265f) off += 6.2831853f;
	if (!(off > -0.25f && off < 0.25f)) return;
	float size = __builtin_sqrtf(down[0] * down[0] + down[1] * down[1] + down[2] * down[2]);
	float yaw = size > 0.5f ? (turn[0] * down[0] + turn[1] * down[1] + turn[2] * down[2]) / size : turn[1];
	float pitch = turn[0], speed = __builtin_sqrtf(yaw * yaw + pitch * pitch);
	if (!(speed > 0.01f && speed < 40.0f)) return;
	/* A resting hand trembles: the slowest turns count less. */
	float share = limit(speed / 0.06f, 0, 1.0f) * dt * (float)g_gySens * 0.4f;
	float h = angle[0] + yaw * share, p = angle[1] + pitch * share;
	if (h > 3.14159265f) h -= 6.2831853f;
	if (h < -3.14159265f) h += 6.2831853f;
	float lo = angle[-8], hi = angle[-7];
	if (!(lo < 0 && lo > -1.6f)) lo = -1.4f;
	if (!(hi > 0 && hi < 1.6f)) hi = 1.4f;
	angle[0] = h;
	angle[1] = limit(p, lo, hi);
	++g_lkLog[9];
}
