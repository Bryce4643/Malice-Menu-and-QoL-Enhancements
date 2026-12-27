/* The Fun page: things that push, lift and drop what is around you. Ideas and tuning values
 * from Kerosene's Sandbox (MIT, (c) ACDevkit, src/sandbox.cpp); written for this menu's own
 * scans, particles and vehicle requests. Included by hooks.c after hook_cars.inc.
 * Only street people and cars, and what the menu made, are touched: never you, the car you
 * are in or were in last, your bodyguards, or anyone a story mission placed. */
#define FN_DYNAMIC PN(0x6a81150)
#define FN_WAKE PN(0x6baba00)
#define FN_DEAD PN(0x6a7cd80)
#define FN_NO_COLLISION_WITH PN(0x6a8f0f0)
#define FN_LAST_CAR PN(0x6ba0d70)
#define FN_SHOOTING PN(0x6b56250)
#define FN_SHAKE PN(0x6a3ac70)
#define FN_BLOW_UP PN(0x6cae400)
#define FN_FISTS PN(0x6ca5ce0)
#define FN_JOLT 0x08c64645u /* joaat("JOLT_SHAKE") */

#define FX_FIRE 0xc0315fc4u
#define FX_SPARKS 0xd32dfe0cu
#define FX_CRACKLE 0xa6d6f37du
#define FX_SMOKE 0x4cbf724cu
#define FX_DIRT 0xec38b048u

#define CAUGHT 40

typedef struct Caught {
	Entity e;
	bool ped;
	uint32_t kicked, until;
	float base;
} Caught;
typedef struct Crowd {
	Caught c[CAUGHT];
	int n;
} Crowd;
typedef struct Emit {
	int32_t handle;
	uint32_t next;
} Emit;

static uint32_t s_fnNow; /* the game's clock in ms: stands still while the game is paused */
static float s_fnStep;   /* seconds since the last tick */
static Entity s_fnMe, s_fnCar, s_fnLast;
static intptr_t s_fnMine;
static float s_fnAt[3];
static bool s_fnFx; /* particles can be started now */

static bool fun_due(uint32_t* next, uint32_t every)
{
	if ((int32_t)(s_fnNow - *next) < 0) return false;
	*next = s_fnNow + every;
	return true;
}
static uint32_t fun_dice(void)
{
	static uint32_t dice = 0x1b873593u;
	dice = dice * 1664525u + 1013904223u;
	return dice >> 8;
}
/* 0 to 1 */
static float fun_part(void)
{
	return (float)(fun_dice() % 10000u) * 0.0001f;
}
/* A whole turn is 1. */
static float fun_sin(float turns)
{
	turns -= (float)(int32_t)turns;
	if (turns < 0) turns += 1.0f;
	float x = turns < 0.5f ? turns * 2.0f : turns * 2.0f - 1.0f, y = 4.0f * x * (1.0f - x);
	y = 0.225f * (y * y - y) + y;
	return turns < 0.5f ? y : -y;
}
static float fun_cos(float turns)
{
	return fun_sin(turns + 0.25f);
}
static float length3(float x, float y, float z)
{
	return esp_sqrt(x * x + y * y + z * z);
}

/* ---- who may be touched ---- */
#define FLUNG 16
static struct {
	Entity e;
	float vx, vy, vz, from;
	uint32_t until;
	bool rain;
} s_cars[FLUNG];
static int s_carsN;

static bool fun_ours(Entity e)
{
	for (int i = 0; i < s_carsN; ++i)
		if (same_ped(s_cars[i].e, e)) return true;
	for (int i = 0; i < s_madeN; ++i)
		if (same_ped(s_made[i], e)) return true;
	return false;
}
static bool fun_mine(Entity e)
{
	if (same_ped(e, s_fnMe) || (veh_valid(s_fnCar) && same_ped(e, s_fnCar)) || (veh_valid(s_fnLast) && same_ped(e, s_fnLast))) return true;
	if (guard_index(e) >= 0) return true;
	for (int i = 0; i < GUARDS; ++i)
		if (veh_valid(s_guard[i].ped) && same_ped(veh_current(s_guard[i].ped), e)) return true;
	return false;
}
/* Street people on foot (kinds 1) and cars (kinds 2) at most `range` from a point, `flatly` without height. */
static int fun_near(const float* at, float range, int kinds, Near* out, int max)
{
	int n = 0;
	float reach = range + length3(at[0] - s_fnAt[0], at[1] - s_fnAt[1], at[2] - s_fnAt[2]);
	for (int pass = 0; pass < 2; ++pass) {
		static Near all[128];
		if (!(kinds >> pass & 1)) continue;
		int found = near_list(pass ? GAME_VEHICLE_POOL : GAME_PED_POOL, pass ? 2 : 3, s_fnMine, reach, all, 128);
		for (int i = 0; i < found && n < max; ++i) {
			float p[3];
			ped_world(all[i].object, p);
			if (length3(p[0] - at[0], p[1] - at[1], p[2] - at[2]) > range) continue;
			Entity e = all[i].e;
			if (fun_mine(e) || (!street(e) && !fun_ours(e)) || (!pass && veh_valid(veh_current(e)))) continue;
			out[n++] = all[i];
		}
	}
	return n;
}

/* ---- moving things ---- */
static void fun_wake(Entity e)
{
	ped3(ON_FREEZE, e, 0);
	ped3(FN_DYNAMIC, e, 1);
	ped2(FN_WAKE, e);
}
static void push_away(const Near* it, const float* from, float range, float strength, float up)
{
	float p[3];
	ped_world(it->object, p);
	float x = p[0] - from[0], y = p[1] - from[1], l = flat(x, y), d = length3(x, y, p[2] - from[2]);
	if (l < 0.05f) {
		x = 0;
		y = l = 1.0f;
	}
	float k = strength * (1.0f - 0.5f * clampf(d / range, 0, 1.0f));
	if (*(uint8_t*)(it->object + 0x30) == 3) ped3(PN_CAN_RAGDOLL, it->e, 1);
	self_push(it->e, x / l * k, y / l * k, k * up, false);
}
/* A person has to be off their feet first: a walking one ignores its speed. */
static void steer(Caught* c, float x, float y, float z)
{
	if (c->ped && !ask(SN_RAGDOLL, c->e)) {
		if (fun_due(&c->kicked, 600)) self_push(c->e, x * 0.3f, y * 0.3f, 6.0f, false);
		return;
	}
	ped3(ON_FREEZE, c->e, 0);
	self_velocity(c->e, x, y, z);
}
static int crowd_find(const Crowd* crowd, Entity e)
{
	for (int i = 0; i < crowd->n; ++i)
		if (same_ped(crowd->c[i].e, e)) return i;
	return -1;
}
static Caught* crowd_add(Crowd* crowd, Entity e, intptr_t object)
{
	if (crowd->n == CAUGHT || crowd_find(crowd, e) >= 0) return 0;
	float p[3];
	ped_world(object, p);
	Caught* c = &crowd->c[crowd->n++];
	*c = (Caught){.e = e, .ped = *(uint8_t*)(object + 0x30) == 3, .kicked = s_fnNow, .base = p[2]};
	if (c->ped) ped3(PN_CAN_RAGDOLL, e, 1);
	return c;
}
static void crowd_drop(Crowd* crowd, int i)
{
	if (veh_resolve(&crowd->c[i].e)) ped3(ON_HAS_GRAVITY, crowd->c[i].e, 1);
	crowd->c[i] = crowd->c[--crowd->n];
}
static void crowd_clear(Crowd* crowd)
{
	while (crowd->n) crowd_drop(crowd, crowd->n - 1);
}

/* ---- where you look ---- */
static bool fun_camera(float* at, float* ahead)
{
	uint32_t frame = *(uint32_t*)(uintptr_t)GAME_FRAME_BUFFER_INDEX;
	if (frame >= 2) return false;
	const float* m = (const float*)((uintptr_t)GAME_CAMERA_FRAME_BASE + frame * 0x730 + 0x60);
	float l = length3(m[0], m[1], m[2]);
	if (!(l > 0.9f && l < 1.1f)) return false;
	for (int i = 0; i < 3; ++i) {
		ahead[i] = -m[i];
		at[i] = m[4 + i];
	}
	return true;
}
/* The first thing on a line. what: 1 the map, 2 cars, 4 and 8 people, 16 objects. */
static bool fun_ray(const float* a, const float* b, int what, float* hit, Entity* e)
{
	uint64_t cast[8] = {pair_xy(a[0], a[1]), nat_float(a[2]), pair_xy(b[0], b[1]), nat_float(b[2]), (uint32_t)what,
	                    s_fnMe.slot[0], s_fnMe.slot[1], 7};
	uint64_t ray = nat_call(NATIVE_0x5CE1AA79C886F927, cast, 8);
	_Alignas(16) uint64_t yes[2] = {0}, end[4] = {0}, normal[4] = {0}, thing[4] = {0};
	uint64_t ask_args[6] = {ray, (uintptr_t)yes, (uintptr_t)end, (uintptr_t)normal, (uintptr_t)thing, 0};
	if ((uint32_t)nat_call(NATIVE_0xAEF704E212175383, ask_args, 6) != 2 || !(yes[0] & 0xff)) return false;
	memcpy(hit, end, 12);
	if (e) *e = (Entity){{thing[0], thing[1]}};
	return true;
}
/* The ground at a point, looked for from `above` metres over it; what was there if nothing is found. */
static float fun_ground(float x, float y, float z, float above)
{
	float a[3] = {x, y, z + above}, b[3] = {x, y, z - 40.0f}, hit[3];
	return fun_ray(a, b, 1, hit, 0) ? hit[2] : z;
}
/* What you look at: the line first, then the closest to it. */
static Entity fun_target(void)
{
	static Near near[64];
	float at[3], f[3], end[3], hit[3];
	Entity e = {{0, 0}};
	if (!fun_camera(at, f)) return e;
	for (int i = 0; i < 3; ++i) end[i] = at[i] + f[i] * 120.0f;
	if (fun_ray(at, end, -1, hit, &e) && veh_resolve(&e)) {
		intptr_t body = veh_resolve(&e);
		if (*(uint8_t*)(body + 0x30) == 3) {
			Entity car = veh_current(e);
			if (veh_resolve(&car)) e = car;
		}
		if (*(uint8_t**)(body + 0x20) && !fun_mine(e)) return e;
	}
	e = (Entity){{0, 0}};
	int n = fun_near(s_fnAt, 80.0f, 3, near, 64);
	float best = 0.985f;
	for (int i = 0; i < n; ++i) {
		float p[3];
		ped_world(near[i].object, p);
		float x = p[0] - at[0], y = p[1] - at[1], z = p[2] - at[2], l = length3(x, y, z);
		float c = l > 0.5f ? (x * f[0] + y * f[1] + z * f[2]) / l : 0;
		if (c > best) {
			best = c;
			e = near[i].e;
		}
	}
	return e;
}

/* ---- particles that are moved every frame ---- */
static void fx_at(Emit* m, uint32_t effect, float x, float y, float z, float scale)
{
	if (!s_fnFx) return;
	float at[3] = {x, y, z};
	if (m->handle > 0 && fun_due(&m->next, 1000) && !(nat1(PT_EXISTS, (uint32_t)m->handle) & 1)) m->handle = 0;
	if (m->handle > 0) {
		uint64_t args[5] = {(uint32_t)m->handle, pair_xy(x, y), nat_float(z)};
		nat_call(PT_MOVE, args, 5);
	} else if (fun_due(&m->next, 1000)) /* refused: not again at once */
		m->handle = pt_start(PT_START, effect, at, scale);
}
static void fx_off(Emit* m, int n)
{
	for (int i = 0; i < n; ++i) {
		if (m[i].handle > 0) {
			nat2(PT_STOP, (uint32_t)m[i].handle, 0);
			nat2(PT_REMOVE, (uint32_t)m[i].handle, 0);
		}
		m[i] = (Emit){0, 0};
	}
}
static void blast(const float* at, float size, float shake)
{
	uint64_t args[7] = {pair_xy(at[0], at[1]), nat_float(at[2]), 0, nat_float(size), 1, 0, nat_float(shake)};
	nat_call(SN_EXPLODE, args, 7);
}

/* A switch that only does something once turns itself off again. As a switch it can have a hotkey. */
static bool fun_once(int32_t* value)
{
	if (!*value) return false;
	*value = 0;
	++g_rev;
	return true;
}

/* ---- shockwave and force field ---- */
static void wave_tick(void)
{
	static Near near[64];
	static uint32_t next;
	if (fun_once(&g_fnWave)) {
		int n = fun_near(s_fnAt, 18.0f, 3, near, 64);
		for (int i = 0; i < n; ++i) push_away(&near[i], s_fnAt, 18.0f, (float)g_fnWavePower, 0.35f);
		nat2(FN_SHAKE, FN_JOLT, nat_float(0.6f));
		hook_sound(0x45021b6f);
	}
	if (!g_fnField || !fun_due(&next, 100)) return;
	float range = (float)g_fnFieldSize;
	int n = fun_near(s_fnAt, range, 3, near, 64);
	for (int i = 0; i < n; ++i) push_away(&near[i], s_fnAt, range, 12.0f, 0.15f);
}

/* ---- everything floats ---- */
static void float_tick(void)
{
	static Crowd up;
	static Near near[64];
	static uint32_t next;
	if (!g_fnFloat) {
		crowd_clear(&up);
		return;
	}
	if (fun_due(&next, 250)) {
		int n = fun_near(s_fnAt, 30.0f, 3, near, 64);
		for (int i = 0; i < n; ++i) {
			Caught* c = crowd_add(&up, near[i].e, near[i].object);
			if (!c) continue;
			ped3(ON_HAS_GRAVITY, c->e, 0);
			self_push(c->e, 0, 0, 6.0f, false);
		}
	}
	for (int i = 0; i < up.n; ++i) {
		Caught* c = &up.c[i];
		intptr_t body = veh_resolve(&c->e);
		if (!body || ped_gap2(body, s_fnMine) > 60.0f * 60.0f || fun_mine(c->e)) {
			crowd_drop(&up, i--);
			continue;
		}
		float p[3];
		ped_world(body, p);
		bool top = p[2] >= c->base + 12.0f;
		if (c->ped)
			steer(c, 0, 0, top ? 0 : 5.0f);
		else if (top)
			self_velocity(c->e, 0, 0, 0);
		else if (p[2] < c->base + 0.5f && fun_due(&c->kicked, 600))
			self_push(c->e, 0, 0, 6.0f, false);
	}
}

/* ---- grab what you look at; off again throws it ---- */
static void grab_tick(void)
{
	static Entity held;
	static Caught as;
	intptr_t body = veh_valid(held) ? veh_resolve(&held) : 0;
	if (veh_valid(held) && !body) { /* gone */
		held = (Entity){{0, 0}};
		if (g_fnGrab) fun_once(&g_fnGrab);
		return;
	}
	float at[3], f[3];
	if (!g_fnGrab) {
		if (!body) return;
		ped3(ON_HAS_GRAVITY, held, 1);
		if (g_args->stop || !fun_camera(at, f)) f[0] = f[1] = f[2] = 0;
		float v = (float)g_fnThrow;
		fun_wake(held);
		self_velocity(held, f[0] * v, f[1] * v, f[2] * v);
		held = (Entity){{0, 0}};
		return;
	}
	if (!body) {
		held = fun_target();
		body = veh_resolve(&held);
		if (!body) {
			held = (Entity){{0, 0}};
			fun_once(&g_fnGrab);
			hook_sound(0xc9206cac);
			return;
		}
		as = (Caught){.e = held, .ped = *(uint8_t*)(body + 0x30) == 3, .kicked = s_fnNow};
		if (as.ped) ped3(PN_CAN_RAGDOLL, held, 1);
		fun_wake(held);
		ped3(ON_HAS_GRAVITY, held, 0);
		hook_sound(0x45021b6f);
	}
	if (fun_mine(held)) { /* you got in */
		ped3(ON_HAS_GRAVITY, held, 1);
		held = (Entity){{0, 0}};
		fun_once(&g_fnGrab);
		return;
	}
	if (!fun_camera(at, f)) return;
	float p[3], v[3], reach = 9.0f + length3(at[0] - s_fnAt[0], at[1] - s_fnAt[1], at[2] - s_fnAt[2]);
	ped_world(body, p);
	for (int i = 0; i < 3; ++i) v[i] = (at[i] + f[i] * reach - p[i]) * 8.0f;
	float l = length3(v[0], v[1], v[2]), k = l > 60.0f ? 60.0f / l : 1.0f;
	steer(&as, v[0] * k, v[1] * k, v[2] * k);
}

/* ---- guns: what you shoot floats, or stops where it is ---- */
static void shot_tick(void)
{
	static Crowd light, still;
	static uint32_t next;
	if (!g_fnFreezeGun)
		while (still.n) {
			Entity e = still.c[--still.n].e;
			intptr_t body = veh_resolve(&e);
			if (!body) continue;
			ped3(ON_FREEZE, e, 0);
			if (*(uint8_t*)(body + 0x30) == 3) player_let_go(e, 1u << HOLD_FROZEN);
		}
	if (!g_fnGravityGun) crowd_clear(&light);
	if ((g_fnFreezeGun || g_fnGravityGun) && ask(FN_SHOOTING, s_fnMe) && fun_due(&next, 150)) {
		Entity e = fun_target();
		intptr_t body = veh_resolve(&e);
		int at = body ? crowd_find(&still, e) : -1;
		if (body && g_fnFreezeGun) {
			if (at >= 0) {
				ped3(ON_FREEZE, e, 0);
				if (still.c[at].ped) player_let_go(e, 1u << HOLD_FROZEN);
				still.c[at] = still.c[--still.n];
			} else if (crowd_add(&still, e, body)) {
				self_velocity(e, 0, 0, 0);
				ped3(ON_FREEZE, e, 1);
			}
		} else if (body) {
			at = crowd_find(&light, e);
			Caught* c = at >= 0 ? &light.c[at] : crowd_add(&light, e, body);
			if (c) {
				c->until = s_fnNow + 7000;
				fun_wake(e);
				ped3(ON_HAS_GRAVITY, e, 0);
			}
		}
	}
	for (int i = 0; i < still.n; ++i)
		if (!veh_resolve(&still.c[i].e)) still.c[i--] = still.c[--still.n];
	for (int i = 0; i < light.n; ++i) {
		Caught* c = &light.c[i];
		int32_t left = (int32_t)(c->until - s_fnNow);
		if (!veh_resolve(&c->e) || left <= 0) {
			crowd_drop(&light, i--);
			continue;
		}
		steer(c, 0, 0, left > 5000 ? 4.0f : 0.3f);
	}
}

/* ---- tornado ---- */
static void spot_ahead(float* out, float metres)
{
	float at[3], f[3], l = 0;
	if (fun_camera(at, f)) l = flat(f[0], f[1]);
	if (l < 0.1f) {
		f[0] = 0;
		f[1] = l = 1.0f;
	}
	out[0] = s_fnAt[0] + f[0] / l * metres;
	out[1] = s_fnAt[1] + f[1] / l * metres;
	out[2] = fun_ground(out[0], out[1], s_fnAt[2], 25.0f);
}
static void tornado_tick(void)
{
	enum { SMOKE = 14, DIRT = 2, THROWN = 16 };
	static const float radius[3] = {12.0f, 18.0f, 28.0f}, height[3] = {30.0f, 45.0f, 70.0f};
	static Crowd in;
	static Near near[64];
	static Emit fx[SMOKE + DIRT];
	static struct {
		Entity e;
		uint32_t until;
	} thrown[THROWN];
	static unsigned thrown_at;
	static bool on;
	static float at[3], to[3], turn;
	static uint32_t look, scan, plan;
	if (!g_fnTornado) {
		if (on) fx_off(fx, SMOKE + DIRT);
		crowd_clear(&in);
		on = false;
		return;
	}
	int size = (uint32_t)g_fnTornadoSize < 3 ? g_fnTornadoSize : 1;
	float r = radius[size], h = height[size], spin = 25.0f, mx = 0, my = 0;
	if (!on || length3(at[0] - s_fnAt[0], at[1] - s_fnAt[1], 0) > 200.0f) { /* new, or you travelled */
		on = true;
		crowd_clear(&in);
		spot_ahead(at, 45.0f);
		memcpy(to, at, sizeof to);
		plan = s_fnNow;
	}
	if (g_fnTornadoWay == 0 && fun_due(&plan, 8000)) {
		float a = fun_part(), d = 60.0f * esp_sqrt(fun_part());
		to[0] = s_fnAt[0] + fun_cos(a) * d;
		to[1] = s_fnAt[1] + fun_sin(a) * d;
	} else if (g_fnTornadoWay == 1)
		memcpy(to, s_fnAt, sizeof to);
	float x = to[0] - at[0], y = to[1] - at[1], l = flat(x, y);
	if (g_fnTornadoWay != 2 && l > 1.0f) {
		mx = x / l * 6.0f;
		my = y / l * 6.0f;
		at[0] += mx * s_fnStep;
		at[1] += my * s_fnStep;
	}
	if (fun_due(&look, 150)) at[2] = fun_ground(at[0], at[1], at[2], 4.0f);
	if (fun_due(&scan, 250)) {
		float middle[3] = {at[0], at[1], at[2] + r * 0.5f};
		int n = fun_near(middle, r, 3, near, 64);
		for (int i = 0; i < n; ++i) {
			bool skip = false;
			for (int k = 0; k < THROWN; ++k)
				skip |= (int32_t)(thrown[k].until - s_fnNow) > 0 && same_ped(thrown[k].e, near[i].e);
			if (!skip) crowd_add(&in, near[i].e, near[i].object);
		}
	}
	for (int i = 0; i < in.n; ++i) {
		Caught* c = &in.c[i];
		intptr_t body = veh_resolve(&c->e);
		if (!body || fun_mine(c->e)) {
			crowd_drop(&in, i--);
			continue;
		}
		float p[3];
		ped_world(body, p);
		float rx = p[0] - at[0], ry = p[1] - at[1], d = flat(rx, ry), up = p[2] - at[2];
		if (d < 0.3f) {
			rx = d = 1.0f;
			ry = 0;
		}
		rx /= d;
		ry /= d;
		if (up > h || d > r * 1.8f) {
			if (up > h) { /* out of the top, and left alone while it falls */
				self_velocity(c->e, rx * spin * 0.8f, ry * spin * 0.8f, 4.0f);
				thrown[thrown_at % THROWN].e = c->e;
				thrown[thrown_at++ % THROWN].until = s_fnNow + 4000;
			}
			crowd_drop(&in, i--);
			continue;
		}
		float ring = r * (0.25f + 0.6f * clampf(up / h, 0, 1.0f)), pull = clampf((ring - d) * 1.5f, -spin * 0.5f, spin * 0.5f);
		steer(c, -ry * spin + rx * pull + mx, rx * spin + ry * pull + my, 12.0f);
	}
	turn += s_fnStep * 0.9f;
	if (turn > 16.0f) turn -= 16.0f;
	for (int i = 0; i < SMOKE; ++i) {
		float share = (float)i / (float)(SMOKE - 1), a = turn * (1.4f - 0.6f * share) + share * 2.5f;
		float w = r * (0.08f + 0.5f * share * share);
		fx_at(&fx[i], FX_SMOKE, at[0] + fun_cos(a) * w, at[1] + fun_sin(a) * w, at[2] + 0.5f + h * 0.85f * share,
		      (2.0f + 2.0f * share) * r / 18.0f);
	}
	for (int i = 0; i < DIRT; ++i) {
		float a = turn + (float)i * 0.5f;
		fx_at(&fx[SMOKE + i], FX_DIRT, at[0] + fun_cos(a) * 3.0f, at[1] + fun_sin(a) * 3.0f, at[2] + 0.3f, r / 12.0f);
	}
}

/* ---- black hole: nothing is deleted, off throws it all out ---- */
static void hole_tick(void)
{
	enum { CORE = 6, RING = 6, SPARK = 3 };
	static Crowd in;
	static Near near[64];
	static Emit fx[CORE + RING + SPARK];
	static bool on;
	static float at[3], turn;
	static uint32_t scan;
	const float range = 35.0f;
	if (!g_fnHole) {
		if (!on) return;
		on = false;
		fx_off(fx, CORE + RING + SPARK);
		crowd_clear(&in);
		if (g_args->stop) return;
		blast(at, 2.0f, 1.0f);
		float low[3] = {at[0], at[1], at[2] - 6.0f};
		int n = fun_near(at, range, 3, near, 64);
		for (int i = 0; i < n; ++i) push_away(&near[i], low, range, 60.0f, 0.5f);
		return;
	}
	if (on && length3(at[0] - s_fnAt[0], at[1] - s_fnAt[1], 0) > 200.0f) crowd_clear(&in), on = false;
	if (!on) {
		on = true;
		spot_ahead(at, 40.0f);
		at[2] += 9.0f;
	}
	if (fun_due(&scan, 250)) {
		int n = fun_near(at, range, 3, near, 64);
		for (int i = 0; i < n; ++i) crowd_add(&in, near[i].e, near[i].object);
	}
	for (int i = 0; i < in.n; ++i) {
		Caught* c = &in.c[i];
		intptr_t body = veh_resolve(&c->e);
		float p[3] = {0}, d = 0;
		if (body) {
			ped_world(body, p);
			d = length3(at[0] - p[0], at[1] - p[1], at[2] - p[2]);
		}
		if (!body || d > range * 1.3f || fun_mine(c->e)) {
			crowd_drop(&in, i--);
			continue;
		}
		float x = at[0] - p[0], y = at[1] - p[1], z = at[2] - p[2];
		if (d < 3.0f) {
			ped3(ON_HAS_GRAVITY, c->e, 0);
			steer(c, x, y, z);
			continue;
		}
		x /= d;
		y /= d;
		z /= d;
		float v = 22.0f * (0.4f + 0.6f * (1.0f - clampf(d / range, 0, 1.0f))) + 2.0f, swirl = v * 0.5f;
		steer(c, x * v - y * swirl, y * v + x * swirl, z * v);
	}
	turn += s_fnStep;
	if (turn > 16.0f) turn -= 16.0f;
	for (int i = 0; i < CORE; ++i) {
		float a = turn * 1.5f + (float)i / CORE, tilt = (float)i / CORE;
		fx_at(&fx[i], FX_SMOKE, at[0] + fun_cos(a) * 1.2f, at[1] + fun_sin(a) * 1.2f * fun_cos(tilt),
		      at[2] + fun_sin(a) * 1.2f * fun_sin(tilt), 2.5f);
	}
	for (int i = 0; i < RING; ++i) {
		float a = turn + (float)i / RING;
		fx_at(&fx[CORE + i], i % 3 == 2 ? FX_SPARKS : FX_SMOKE, at[0] + fun_cos(a) * 5.0f, at[1] + fun_sin(a) * 5.0f,
		      at[2] + fun_sin(a) * 1.2f, i % 3 == 2 ? 1.5f : 1.8f);
	}
	for (int i = 0; i < SPARK; ++i) {
		float a = -turn * 2.0f + (float)i / SPARK;
		fx_at(&fx[CORE + RING + i], FX_CRACKLE, at[0] + fun_cos(a) * 2.0f, at[1] + fun_sin(a) * 2.0f, at[2], 2.0f);
	}
}

/* ---- meteors: a burning trail comes down, then a blast. Never closer than 14 m to you ---- */
static void meteor_tick(void)
{
	enum { ROCKS = 6 };
	static struct {
		bool on;
		uint32_t born;
		float from[3], to[3];
		Emit fire;
	} rock[ROCKS];
	static uint32_t next;
	if (g_fnMeteor && fun_due(&next, 2000u / (uint32_t)(g_fnMeteorRate < 1 ? 1 : g_fnMeteorRate)))
		for (int i = 0; i < ROCKS; ++i) {
			if (rock[i].on) continue;
			float a = fun_part(), d = 14.0f + 46.0f * esp_sqrt(fun_part());
			float x = s_fnAt[0] + fun_cos(a) * d, y = s_fnAt[1] + fun_sin(a) * d;
			rock[i].on = true;
			rock[i].born = s_fnNow;
			rock[i].to[0] = x;
			rock[i].to[1] = y;
			rock[i].to[2] = fun_ground(x, y, s_fnAt[2], 40.0f);
			rock[i].from[0] = x + 25.0f;
			rock[i].from[1] = y + 15.0f;
			rock[i].from[2] = rock[i].to[2] + 70.0f;
			break;
		}
	for (int i = 0; i < ROCKS; ++i) {
		if (!rock[i].on) continue;
		float t = (float)(s_fnNow - rock[i].born) / 1300.0f, p[3];
		if (t < 1.0f && g_fnMeteor) {
			for (int k = 0; k < 3; ++k) p[k] = rock[i].from[k] + (rock[i].to[k] - rock[i].from[k]) * t;
			fx_at(&rock[i].fire, FX_FIRE, p[0], p[1], p[2], 1.5f);
			continue;
		}
		fx_off(&rock[i].fire, 1);
		rock[i].on = false;
		/* You may have walked into it meanwhile. */
		if (g_fnMeteor && length3(rock[i].to[0] - s_fnAt[0], rock[i].to[1] - s_fnAt[1], 0) > 8.0f) blast(rock[i].to, 1.0f, 0.4f);
	}
}

/* ---- earthquake ---- */
static float fun_shake(float a)
{
	return (fun_part() * 2.0f - 1.0f) * a;
}
static void quake_tick(void)
{
	static Near near[64];
	static uint32_t shake, next;
	if (!g_fnQuake) return;
	float s = (float)g_fnQuakePower;
	if (fun_due(&shake, 350 + fun_dice() % 300)) nat2(FN_SHAKE, FN_JOLT, nat_float(0.15f * s));
	if (!fun_due(&next, 120 + fun_dice() % 120)) return;
	int n = fun_near(s_fnAt, 60.0f, 3, near, 64);
	for (int i = 0; i < n; ++i) {
		if (*(uint8_t*)(near[i].object + 0x30) == 3) {
			if (fun_dice() % 1000 >= (uint32_t)(s * 6.0f)) continue;
			ped3(PN_CAN_RAGDOLL, near[i].e, 1);
			self_push(near[i].e, fun_shake(s * 0.8f), fun_shake(s * 0.8f), s * 0.9f, false);
		} else if (fun_dice() % 3 == 0)
			self_push(near[i].e, fun_shake(s * 0.35f), fun_shake(s * 0.35f), s * (0.2f + 0.4f * fun_part()), false);
	}
}

/* ---- a wrecked car sets off the ones next to it ---- */
static void chain_tick(void)
{
	enum { WATCH = 64, FUSES = 16 };
	static Entity whole[WATCH];
	static int n;
	static struct {
		Entity e;
		uint32_t at;
	} fuse[FUSES];
	static int fuses;
	static Near near[WATCH];
	static uint32_t next;
	if (!g_fnChain) {
		n = fuses = 0;
		return;
	}
	for (int i = 0; i < fuses; ++i) {
		if ((int32_t)(s_fnNow - fuse[i].at) < 0) continue;
		Entity e = fuse[i].e;
		if (veh_resolve(&e) && !fun_mine(e) && !ask(FN_DEAD, e)) {
			uint64_t args[6] = {e.slot[0], e.slot[1], 1, 0, 0, 0};
			nat_call(FN_BLOW_UP, args, 6);
		}
		fuse[i--] = fuse[--fuses];
	}
	if (!fun_due(&next, 250)) return;
	int found = fun_near(s_fnAt, 120.0f, 2, near, WATCH), alive = 0;
	static Entity now[WATCH];
	static uint8_t dead[WATCH];
	for (int i = 0; i < found; ++i) {
		dead[i] = ask(FN_DEAD, near[i].e);
		if (!dead[i]) now[alive++] = near[i].e;
	}
	for (int i = 0; i < found; ++i) {
		bool fresh = false;
		if (dead[i])
			for (int k = 0; k < n && !fresh; ++k) fresh = same_ped(whole[k], near[i].e);
		if (!fresh) continue; /* a wreck since the last look */
		for (int k = 0; k < found && fuses < FUSES; ++k) {
			if (dead[k] || ped_gap2(near[k].object, near[i].object) > 9.0f * 9.0f) continue;
			bool lit = false;
			for (int j = 0; j < fuses; ++j) lit |= same_ped(fuse[j].e, near[k].e);
			if (lit) continue;
			fuse[fuses].e = near[k].e;
			fuse[fuses++].at = s_fnNow + 300 + fun_dice() % 400;
		}
	}
	for (int i = 0; i < alive; ++i) whole[i] = now[i];
	n = alive;
}

/* ---- zombies: half of the people turn on the others, with their fists ---- */
static void zombie_tick(void)
{
	enum { MOB = 32 };
	static struct {
		Entity e;
		bool turned;
	} mob[MOB];
	static int n;
	static Near near[MOB];
	static uint32_t next;
	if (!g_fnZombies) {
		for (int i = 0; i < n; ++i) {
			intptr_t body = mob[i].turned ? veh_resolve(&mob[i].e) : 0;
			if (!body || ped_dead(body)) continue;
			ped3(GN_IGNORE_EVENTS, mob[i].e, 0);
			nat4(GN_CLEAR_TASKS, mob[i].e.slot[0], mob[i].e.slot[1], 0, 0);
		}
		n = 0;
		return;
	}
	if (!fun_due(&next, 1000)) return;
	for (int i = 0; i < n; ++i) {
		intptr_t body = veh_resolve(&mob[i].e);
		if (!body || ped_dead(body) || ped_gap2(body, s_fnMine) > 120.0f * 120.0f) mob[i--] = mob[--n];
	}
	int found = fun_near(s_fnAt, 60.0f, 1, near, MOB);
	for (int i = 0; i < found && n < MOB; ++i) {
		Entity e = near[i].e;
		bool skip = ped_dead(near[i].object) || *(uint32_t*)(*(uint8_t**)(near[i].object + 0x20) + 0x264) != GAME_HUMAN_MODEL_TYPE;
		for (int k = 0; k < n && !skip; ++k) skip = same_ped(mob[k].e, e);
		if (skip) continue;
		mob[n].e = e;
		mob[n].turned = fun_dice() & 1;
		if (mob[n].turned) {
			uint32_t fists = (uint32_t)ped2(FN_FISTS, e);
			uint64_t args[8] = {e.slot[0], e.slot[1], fists, 1};
			if (fists) nat_call(GN_SET_WEAPON, args, 8);
			ped3(GN_IGNORE_EVENTS, e, 1);
			nat4(GN_COMBAT_FLAG, e.slot[0], e.slot[1], 46, 1); /* always fights */
			nat4(GN_COMBAT_FLAG, e.slot[0], e.slot[1], 5, 1);  /* armed people too */
		}
		++n;
	}
	for (int i = 0; i < n; ++i) {
		if (!mob[i].turned) continue;
		intptr_t body = veh_resolve(&mob[i].e);
		Entity foe = g_fnZombieMe ? s_fnMe : (Entity){{0, 0}};
		float best = g_fnZombieMe ? ped_gap2(body, s_fnMine) : 1e9f;
		for (int k = 0; k < n; ++k) {
			if (mob[k].turned) continue;
			float d = ped_gap2(body, veh_resolve(&mob[k].e));
			if (d < best) {
				best = d;
				foe = mob[k].e;
			}
		}
		Entity e = mob[i].e;
		if (!veh_valid(foe) || (nat4(GN_IN_COMBAT, e.slot[0], e.slot[1], foe.slot[0], foe.slot[1]) & 1)) continue;
		uint64_t args[8] = {e.slot[0], e.slot[1], foe.slot[0], foe.slot[1]};
		nat_call(GN_COMBAT_PED, args, 8);
	}
}

/* ---- ejector seat: out through the roof, no damage until you are down ---- */
static Entity s_ejMe;
static void eject_tick(void)
{
	static Entity car;
	static uint32_t from;
	static bool apart;
	if (fun_once(&g_fnEject)) {
		if (!veh_resolve(&s_fnCar) || veh_valid(s_ejMe))
			hook_sound(0xc9206cac);
		else {
			s_ejMe = s_fnMe;
			car = s_fnCar;
			from = s_fnNow;
			apart = true;
			nat5(FN_NO_COLLISION_WITH, s_ejMe.slot[0], s_ejMe.slot[1], car.slot[0], car.slot[1], 1);
			nat5(FN_NO_COLLISION_WITH, car.slot[0], car.slot[1], s_ejMe.slot[0], s_ejMe.slot[1], 1);
			ped3(NATIVE_SET_ENTITY_INVINCIBLE, s_ejMe, 1);
			nat4(GN_CLEAR_TASKS_NOW, s_ejMe.slot[0], s_ejMe.slot[1], 0, 0);
			entity_coords(s_ejMe, s_fnAt);
			hook_sound(0x45021b6f);
		}
	}
	if (!veh_valid(s_ejMe)) return;
	uint32_t age = s_fnNow - from;
	bool there = veh_resolve(&s_ejMe) != 0;
	if (there && age < 400) {
		float up = (float)g_fnEjectSpeed;
		self_velocity(s_ejMe, 0, 0, up * (age < 100 ? 0.4f + 0.006f * (float)age : 1.0f));
		return;
	}
	if (apart && age > 1000) {
		apart = false;
		if (there && veh_resolve(&car)) {
			nat5(FN_NO_COLLISION_WITH, s_ejMe.slot[0], s_ejMe.slot[1], car.slot[0], car.slot[1], 0);
			nat5(FN_NO_COLLISION_WITH, car.slot[0], car.slot[1], s_ejMe.slot[0], s_ejMe.slot[1], 0);
		}
	}
	static uint32_t down;
	if (there && age < 25000 && (age < 1200 || ask(SN_IN_AIR, s_ejMe))) {
		down = s_fnNow;
		return;
	}
	if (there && s_fnNow - down < 1000) return; /* the hit itself */
	if (there && !STAYS_ALIVE && !g_pNoclip) holds_release(veh_resolve(&s_ejMe), 1u << HOLD_INVINCIBLE, HOLD_BY_NATIVE);
	s_ejMe = (Entity){{0, 0}};
}

/* ---- raining cars and the car gun ---- */
#define MODELS 4
static struct {
	int phase; /* 1 asked for, 2 waiting for it to be in the world */
	uint64_t model;
	uint32_t since;
	float at[3], v[3], heading;
	bool rain, plug; /* plug: for a plugin, hook_things.inc looks after it */
	Entity made;
	uint8_t taken[512];
} s_mk;
static bool s_carsGone; /* unloading */

static void car_forget(int i, bool delete_it)
{
	intptr_t body = veh_resolve(&s_cars[i].e);
	if (delete_it && body && *(uint8_t*)(body + 0x30) == 2) ((void (*)(intptr_t))(uintptr_t)GAME_ENTITY_DELETE)(body);
	for (--s_carsN; i < s_carsN; ++i) s_cars[i] = s_cars[i + 1];
}
/* An ordinary car, van or motorcycle: the first twelve classes. No boats, aircraft or very big ones. */
static uint64_t car_pick(void)
{
	uint32_t rows = (uint32_t)kVehClass[11].first + kVehClass[11].count;
	const VehicleRow* row = &kVeh[fun_dice() % rows];
	return (uint8_t)(row->u_0c >> 8) & 0x17 ? 0 : (uint64_t)row->u_00 | (uint64_t)row->u_04 << 32;
}
static bool car_make(void)
{
	uint8_t request[0xc0] = {0}, result[96] = {0};
	uint8_t* pool = *(uint8_t**)(uintptr_t)GAME_VEHICLE_POOL;
	uint32_t count = pool ? *(uint32_t*)(pool + 0xc) : 0;
	uint32_t* slots = pool ? *(uint32_t**)(pool + 0x20) : 0;
	if (!count || count > 4096 || !slots) return false;
	*(uint64_t*)request = s_mk.model;
	*(uint32_t*)(request + 0x1c) = UINT32_MAX;
	memcpy(request + 0x20, s_mk.at, 12);
	*(float*)(request + 0x30) = s_mk.heading;
	request[0x3a] = 1;
	request[0x45] = 1;
	*(float*)(request + 0x54) = 3.0f;
	memset(s_mk.taken, 0, sizeof s_mk.taken);
	for (uint32_t i = 0; i < count; ++i)
		if ((slots[i] & 0x1ffff) == 0x1ffff) s_mk.taken[i >> 3] |= (uint8_t)(1u << (i & 7));
	int status = 0;
	int ret = ((int (*)(void*, void*, int*))(uintptr_t)GAME_VEHICLE_CREATE_REQUEST)(request, result, &status);
	if (status == 5 && ret != -1) {
		s_mk.phase = 2;
		s_mk.since = s_fnNow;
	}
	return status == 1 || s_mk.phase == 2;
}
static bool car_found(void)
{
	uint8_t* pool = *(uint8_t**)(uintptr_t)GAME_VEHICLE_POOL;
	if (!pool) return false;
	uint8_t *car = *(uint8_t**)pool, *best = 0;
	uint32_t count = *(uint32_t*)(pool + 0xc), stride = *(uint32_t*)(pool + 8);
	uint32_t* slots = *(uint32_t**)(pool + 0x20);
	float close = 40.0f;
	if (!car || !slots || count > 4096) return false;
	for (uint32_t i = 0; i < count; ++i, car += stride) {
		uint8_t bit = (uint8_t)(1u << (i & 7));
		if ((slots[i] & 0x1ffff) != 0x1ffff) {
			s_mk.taken[i >> 3] &= (uint8_t)~bit;
			continue;
		}
		uint8_t* info = *(uint8_t**)(car + 0x20);
		if (!info || *(uint64_t*)(info + 0x60) != s_mk.model || (s_mk.taken[i >> 3] & bit)) continue;
		float p[3];
		ped_world((intptr_t)car, p);
		float d = length3(p[0] - s_mk.at[0], p[1] - s_mk.at[1], p[2] - s_mk.at[2]);
		if (d < close) {
			close = d;
			best = car;
		}
	}
	if (!best) return false;
	Entity e = {{0, 0}};
	((void (*)(intptr_t, uint64_t*, int))(uintptr_t)GAME_HANDLE_FROM_ENTITY)((intptr_t)best, e.slot, 2);
	if (!veh_valid(e)) return false;
	if (s_mk.plug) {
		s_mk.made = e;
		return true;
	}
	if (s_carsN == FLUNG) car_forget(0, true);
	s_cars[s_carsN].e = e;
	s_cars[s_carsN].vx = s_mk.v[0];
	s_cars[s_carsN].vy = s_mk.v[1];
	s_cars[s_carsN].vz = s_mk.v[2];
	s_cars[s_carsN].from = s_mk.at[2];
	s_cars[s_carsN].rain = s_mk.rain;
	s_cars[s_carsN++].until = s_fnNow + (s_mk.rain ? 5000 : 300);
	entity_coords(e, s_mk.at);
	return true;
}
static void cars_fun_tick(void)
{
	static uint64_t model[MODELS];
	static uint32_t asked[MODELS], bad[MODELS], next_rain, next_shot;
	static struct {
		float at[3], v[3], heading;
	} shot;
	static bool shoot;
	bool on = (g_fnRain || g_fnCarGun) && !s_carsGone;
	if (fun_once(&g_fnCarsClear) || s_carsGone) {
		bool any = s_carsN != 0;
		for (int i = s_carsN - 1; i >= 0; --i)
			if (!same_ped(s_cars[i].e, s_fnCar)) car_forget(i, true);
		if (!s_carsGone) hook_sound(any ? 0x45021b6f : 0xc9206cac);
	}
	for (int i = 0; i < s_carsN; ++i) {
		intptr_t body = veh_resolve(&s_cars[i].e);
		if (!body || same_ped(s_cars[i].e, s_fnCar)) { /* gone, or it is your car now */
			car_forget(i--, false);
			continue;
		}
		if ((int32_t)(s_cars[i].until - s_fnNow) <= 0) continue;
		float p[3];
		ped_world(body, p);
		if (s_cars[i].rain && p[2] < s_cars[i].from - 2.0f) {
			s_cars[i].until = s_fnNow;
			continue;
		}
		/* One just made is not falling yet: its first speed is given again for a moment. */
		fun_wake(s_cars[i].e);
		self_velocity(s_cars[i].e, s_cars[i].vx, s_cars[i].vy, s_cars[i].vz);
	}
	if (g_fnCarGun && !s_carsGone && ask(FN_SHOOTING, s_fnMe) && fun_due(&next_shot, 250)) {
		float at[3], f[3];
		if (fun_camera(at, f)) {
			float back = length3(at[0] - s_fnAt[0], at[1] - s_fnAt[1], at[2] - s_fnAt[2]) + 7.0f;
			for (int i = 0; i < 3; ++i) {
				shot.at[i] = at[i] + f[i] * back;
				shot.v[i] = f[i] * 80.0f;
			}
			shot.heading = heading_of(f[0], f[1]) * 0.0174533f;
			shoot = true;
		}
	}
	if (!on) shoot = false;

	if (s_mk.phase && !s_mk.plug) {
		bool failed = s_fnNow - s_mk.since > 4000;
		if (s_mk.phase == 1)
			failed |= !car_make();
		else if (car_found())
			s_mk.phase = 0;
		if (s_mk.phase && failed) {
			for (int i = 0; i < MODELS; ++i)
				if (model[i] == s_mk.model) bad[i] = 1; /* another one instead */
			s_mk.phase = 0;
		}
	}
	int ready[MODELS], n = 0;
	for (int i = 0; i < MODELS; ++i) {
		bool busy = s_mk.phase && s_mk.model == model[i];
		if (model[i] && !busy && (!on || bad[i])) {
			nat2(NATIVE_0xD742B065B5269106, model[i], 0);
			model[i] = 0;
		}
		if (!on) continue;
		if (!model[i]) {
			uint64_t m = car_pick();
			bool twice = false;
			for (int k = 0; k < MODELS; ++k) twice |= model[k] == m;
			if (!m || twice) continue;
			model[i] = m;
			asked[i] = s_fnNow;
			bad[i] = 0;
			nat2(NATIVE_REQUEST_MODEL, m, 0);
		} else if (nat2(NATIVE_0x622A2E49ED7C4747, model[i], 0) & 1)
			ready[n++] = i;
		else if (s_fnNow - asked[i] > 10000)
			bad[i] = 1;
	}
	if (!on || !n || s_mk.phase || g_vsPhase) return; /* the spawner's own request goes first */
	if (shoot) {
		shoot = false;
		memcpy(s_mk.at, shot.at, sizeof shot.at);
		memcpy(s_mk.v, shot.v, sizeof shot.v);
		s_mk.heading = shot.heading;
		s_mk.rain = false;
	} else if (g_fnRain && fun_due(&next_rain, 900)) {
		float a = fun_part(), d = 10.0f + 30.0f * esp_sqrt(fun_part());
		s_mk.at[0] = s_fnAt[0] + fun_cos(a) * d;
		s_mk.at[1] = s_fnAt[1] + fun_sin(a) * d;
		s_mk.at[2] = s_fnAt[2] + 40.0f;
		s_mk.v[0] = s_mk.v[1] = 0;
		s_mk.v[2] = -12.0f;
		s_mk.heading = fun_part() * 6.2831f - 3.1415f;
		s_mk.rain = true;
	} else
		return;
	s_mk.model = model[ready[fun_dice() % (uint32_t)n]];
	s_mk.since = s_fnNow;
	s_mk.phase = 1;
}

/* ---- */
static void fun_unload(void)
{
	s_carsGone = true;
}
static bool fun_busy(void)
{
	return (s_mk.phase && !s_mk.plug) || s_carsN || veh_valid(s_ejMe);
}
static bool fun_wanted(void)
{
	return g_fnWave | g_fnField | g_fnFloat | g_fnGrab | g_fnGravityGun | g_fnFreezeGun | g_fnTornado | g_fnHole | g_fnMeteor |
	       g_fnQuake | g_fnChain | g_fnZombies | g_fnEject | g_fnRain | g_fnCarGun | g_fnCarsClear;
}
static void fun_tick(void)
{
	static uint32_t before;
	static bool used;
	/* Nothing on: one more round to put everything back, then no work at all. */
	bool wanted = fun_wanted() || fun_busy();
	if (!wanted && !used) return;
	s_fnMe = veh_player();
	s_fnMine = veh_resolve(&s_fnMe);
	if (!s_fnMine) return;
	used = wanted;
	s_fnNow = *(volatile uint32_t*)(uintptr_t)(MALICE_GAME_BASE + UINT64_C(0xe6b5d30));
	s_fnStep = clampf((float)(int32_t)(s_fnNow - before) * 0.001f, 0, 0.1f);
	before = s_fnNow;
	ped_world(s_fnMine, s_fnAt);
	s_fnCar = veh_current(s_fnMe);
	NativeResult last = nat_result(FN_LAST_CAR, 0, 0);
	s_fnLast = (Entity){{last.slot[0], last.slot[1]}};
	if (fun_ours(s_fnLast) && !same_ped(s_fnLast, s_fnCar)) s_fnLast = (Entity){{0, 0}};
	s_fnFx = false;
	if ((g_fnTornado || g_fnHole || g_fnMeteor) && pt_script()) {
		s_fnFx = nat1(PT_LOADED, PT_CORE) & 1;
		if (!s_fnFx) nat1(PT_REQUEST, PT_CORE);
	}
	wave_tick();
	float_tick();
	grab_tick();
	shot_tick();
	tornado_tick();
	hole_tick();
	meteor_tick();
	quake_tick();
	chain_tick();
	zombie_tick();
	eject_tick();
	cars_fun_tick();
}
