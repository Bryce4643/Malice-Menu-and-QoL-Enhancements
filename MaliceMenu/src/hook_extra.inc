/* A first batch of what 0.8 has and this menu did not: plain calls into the game.
 * Rows: tools/pages/extras.py.  Function addresses: the 01.003.001 column of the 0.8 source's
 * docs/NATIVES.md (GPL-3), less the 0x400000 it counts from; 56 of them are ones this menu
 * already used.  Included by hooks.c after hook_hurt.inc. */
#define X_SET_ALPHA PN(0x6a7e140)
#define X_RESET_ALPHA PN(0x6a810a0)
#define X_GET_VELOCITY PN(0x6a81e80)
#define X_GET_ROTATION PN(0x6a81d70)
#define X_SET_ROTATION PN(0x6a829d0)
#define X_UPSIDE_DOWN PN(0x6a84310)
#define X_IN_AIR PN(0x6a7d4d0)
#define X_SPEED PN(0x6a7da40)
#define X_GHOSTED PN(0x6a98440)
#define X_JUMPING PN(0x6b54360)
#define X_UNDERWATER PN(0x6b70550)
#define X_PULLED_OUT PN(0x6b7adb0)
#define X_DRUNK PN(0x6b538c0)
#define X_SOBER PN(0x6b56fd0)
#define X_DOOR_OPEN PN(0x6cb6580)
#define X_DOOR_SHUT PN(0x6cb6660)
#define X_DOORS_SHUT PN(0x6cb9eb0)
#define X_DOORS_LOCKED PN(0x6cbf8f0)
#define X_NO_WINDOW PN(0x6cb9410)
#define X_INDICATOR PN(0x6ccc3d0)
#define X_FULLBEAM PN(0x6cb6810)
#define X_ENGINE_ON PN(0x6cb6720)
#define X_MUTE_SIREN PN(0x6cc9910)
#define X_HANDBRAKE PN(0x6cba010)
#define X_BURNOUT PN(0x6cb4050)
#define X_GEAR PN(0x6cb4640)
#define X_NO_TRAILER PN(0x6cc6940)
#define X_DENTS PN(0x6cd6890)
#define X_BREAKS PN(0x6cb64a0)
#define X_FORWARD_SPEED PN(0x6cc2500)
#define X_CAR_DENSITY PN(0x6cdfc10)
#define X_PED_DENSITY PN(0x6b82f60)
#define X_LIGHTNING PN(0x6af12e0)

static void x_call3(uintptr_t h, Entity e, uint64_t a)
{
	nat3(h, e.slot[0], e.slot[1], a);
}
static void x_call4(uintptr_t h, Entity e, uint64_t a, uint64_t b)
{
	nat4(h, e.slot[0], e.slot[1], a, b);
}
static void x_velocity(Entity e, float* v)
{
	uint64_t args[3] = {e.slot[0], e.slot[1], 0};
	NativeVector3 r = nat_vec3(X_GET_VELOCITY, args, 3);
	v[0] = r.x;
	v[1] = r.y;
	v[2] = r.z;
}
static float x_speed(Entity e)
{
	return nat_as_float(ped2(X_SPEED, e));
}
static void x_kill(Entity e)
{
	uint64_t args[7] = {e.slot[0], e.slot[1], 0};
	nat_call(PN_SET_HEALTH, args, 7);
}
static void x_boom_car(Entity e)
{
	uint64_t args[6] = {e.slot[0], e.slot[1], 1, 0, 0, 0};
	nat_call(FN_BLOW_UP, args, 6);
}
static void x_strike(const float* at)
{
	nat2(X_LIGHTNING, pair_xy(at[0], at[1]), nat_float(at[2]));
}

/* A switch that changes something on the player or the car: put back on the one it was put on. */
typedef struct XHeld {
	Entity e;
	bool on;
} XHeld;
static bool x_hold(XHeld* h, int32_t want, Entity e, void (*apply)(Entity, bool), bool again)
{
	if (h->on && (!want || !same_ped(h->e, e))) {
		if (veh_resolve(&h->e)) apply(h->e, false);
		h->on = false;
	}
	if (want && veh_valid(e) && (!h->on || again)) {
		apply(e, true);
		h->e = e;
		h->on = true;
	}
	return h->on;
}
static void x_freeze(Entity e, bool on)
{
	x_call3(ON_FREEZE, e, on);
	intptr_t body = on ? 0 : veh_resolve(&e);
	if (body && *(uint8_t*)(body + 0x30) == 2) player_let_go(e, 1u << HOLD_FROZEN);
}
static void x_breath(Entity e, bool on) { x_call3(X_UNDERWATER, e, nat_float(on ? 10000.0f : 20.0f)); }
static void x_nopull(Entity e, bool on) { x_call3(X_PULLED_OUT, e, !on); }
static void x_drunk(Entity e, bool on)
{
	if (on) x_call4(X_DRUNK, e, 1, nat_float(1.0f));
	else ped2(X_SOBER, e);
}
static void x_alpha(Entity e, bool on)
{
	if (on) x_call4(X_SET_ALPHA, e, (uint32_t)(g_xAlpha * 255 / 100), 0);
	else ped2(X_RESET_ALPHA, e);
}
static void x_lock(Entity e, bool on) { x_call3(X_DOORS_LOCKED, e, on ? 2 : 1); }
static void x_left(Entity e, bool on) { x_call4(X_INDICATOR, e, 1, on); }
static void x_right(Entity e, bool on) { x_call4(X_INDICATOR, e, 0, on); }
static void x_beam(Entity e, bool on) { x_call3(X_FULLBEAM, e, on); }
static void x_mute(Entity e, bool on) { x_call3(X_MUTE_SIREN, e, on); }
static void x_brake(Entity e, bool on) { x_call3(X_HANDBRAKE, e, on); }
static void x_burn(Entity e, bool on) { x_call3(X_BURNOUT, e, on); }
static void x_dents(Entity e, bool on)
{
	x_call3(X_DENTS, e, !on);
	x_call3(X_BREAKS, e, !on);
}
static void x_ghost(Entity e, bool on) { x_call3(X_GHOSTED, e, on); }

/* People and cars a switch holds on to, so that "off" reaches the same ones. */
static void x_still(Entity e, bool on) { x_call3(ON_FREEZE, e, !on ? 0 : 1); }
static void x_safe(Entity e, bool on)
{
	x_call3(NATIVE_SET_ENTITY_INVINCIBLE, e, on);
	intptr_t body = on ? 0 : veh_resolve(&e);
	if (body) holds_release(body, 1u << HOLD_INVINCIBLE, HOLD_BY_NATIVE);
}
static void x_light(Entity e, bool on)
{
	fun_wake(e);
	x_call3(ON_HAS_GRAVITY, e, !on);
	if (on) self_velocity(e, 0, 0, 1.5f);
}
static void x_crowd(Crowd* c, int32_t want, int kinds, float range, void (*apply)(Entity, bool))
{
	if (!want) {
		while (c->n) {
			Entity e = c->c[--c->n].e;
			if (veh_resolve(&e)) apply(e, false);
		}
		return;
	}
	static Near near[64];
	for (int i = 0; i < c->n; ++i)
		if (!veh_resolve(&c->c[i].e)) c->c[i--] = c->c[--c->n];
	int n = fun_near(s_fnAt, range, kinds, near, 64);
	for (int i = 0; i < n && c->n < CAUGHT; ++i)
		if (crowd_find(c, near[i].e) < 0 && crowd_add(c, near[i].e, near[i].object)) apply(near[i].e, true);
}

static void x_move(Entity e, float x, float y, float z)
{
	float to[3] = {x, y, z};
	entity_coords(e, to);
}

/* What the camera looks at, starting past the player. */
static bool x_aim(float* hit, Entity* e, float* ahead)
{
	float at[3], from[3], end[3];
	if (!fun_camera(at, ahead)) return false;
	float skip = length3(s_fnAt[0] - at[0], s_fnAt[1] - at[1], s_fnAt[2] - at[2]) + 1.2f;
	for (int i = 0; i < 3; ++i) {
		from[i] = at[i] + ahead[i] * skip;
		end[i] = at[i] + ahead[i] * 300.0f;
	}
	return fun_ray(from, end, -1, hit, e);
}

/* An item into the inventory: their call, 01.003.001. */
#include "consumables.h"
#define X_GIVE_ITEM PN(0x378ce10) /* (out, inventory, item, count, reason, 0) */
#define X_NO_ITEM (*(volatile uint32_t*)PN(0xd6b1ca0))
static bool x_give_item(Entity me, uint32_t item, int32_t count)
{
	static _Alignas(32) uint32_t out[16];
	intptr_t entity = veh_resolve(&me);
	if (!entity) return false;
	uintptr_t data = ((uintptr_t (*)(uint32_t))PF_PED_DATA)(*(uint32_t*)(entity + 0x9c));
	uintptr_t object = data ? *(uintptr_t*)(data + 0x18) : 0;
	if (!object) return false;
	memset(out, 0, sizeof out);
	((void (*)(void*, uintptr_t, uint32_t, int64_t, uint32_t, uint32_t))X_GIVE_ITEM)(out, object, item, count, 0xbc9403c8u, 0);
	return out[0] != X_NO_ITEM;
}

static void x_button(int what, Entity car)
{
	static Near near[64];
	Entity it = veh_valid(car) ? car : s_fnMe;
	float at[3], ahead[3] = {0, 1, 0}, eye[3], hit[3];
	ped_world(s_fnMine, at);
	bool ok = true;
	switch (what) {
	case 1: {
		int32_t max = (int32_t)ped2(PN_GET_MAX_HEALTH, s_fnMe);
		uint64_t args[7] = {s_fnMe.slot[0], s_fnMe.slot[1], (uint32_t)(100 + (max - 100) * g_xHealth / 100)};
		ok = max > 100;
		if (ok) nat_call(PN_SET_HEALTH, args, 7);
		break;
	}
	case 2: x_kill(s_fnMe); break;
	case 3: x_move(s_fnMe, at[0], at[1], at[2] + 400.0f); break;
	case 4: blast(at, 3.0f, 1.0f); x_kill(s_fnMe); break;
	case 5:
	case 6:
		ok = veh_valid(car);
		if (!ok) break;
		if (what == 6 && !g_xDoor) x_call3(X_DOORS_SHUT, car, 0);
		else
			for (int d = g_xDoor ? g_xDoor - 1 : 0; d < (g_xDoor ? g_xDoor : 6); ++d) {
				uint64_t args[5] = {car.slot[0], car.slot[1], (uint32_t)d, 0, 0};
				nat_call(what == 5 ? X_DOOR_OPEN : X_DOOR_SHUT, args, what == 5 ? 5 : 4);
			}
		break;
	case 7:
		ok = veh_valid(car);
		for (int w = 0; ok && w < 8; ++w) x_call3(X_NO_WINDOW, car, (uint32_t)w);
		break;
	case 8: {
		static bool up;
		ok = veh_valid(car);
		if (ok) x_call3(X_GEAR, car, (up = !up) ? 1 : 2);
		break;
	}
	case 9:
		ok = veh_valid(car);
		if (ok) ped2(X_NO_TRAILER, car);
		break;
	case 10:
		ok = veh_valid(car);
		if (ok) x_call4(X_FORWARD_SPEED, car, nat_float((float)g_xBoostKmh / 3.6f), 0);
		break;
	case 11:
		ok = veh_valid(car);
		if (ok) x_boom_car(car);
		break;
	case 12:
		ok = fun_camera(eye, ahead);
		if (ok) {
			float l = length3(ahead[0], ahead[1], 0);
			if (l > 0.05f) x_move(it, at[0] + ahead[0] / l * (float)g_xAhead, at[1] + ahead[1] / l * (float)g_xAhead, at[2]);
		}
		break;
	case 13: x_move(it, at[0], at[1], at[2] + (float)g_xUp); break;
	case 14: x_move(it, at[0], at[1], 4000.0f); break;
	case 15:
		ok = veh_valid(car);
		if (ok) self_velocity(car, 0, 0, 35.0f);
		break;
	case 16:
	case 17:
	case 18: {
		int n = fun_near(at, 60.0f, what == 17 ? 2 : what == 18 ? 1 : 3, near, 64);
		for (int i = 0; i < n; ++i) {
			if (what == 16) push_away(&near[i], at, 60.0f, 6.0f, 7.0f);
			else if (what == 17) x_boom_car(near[i].e);
			else x_kill(near[i].e);
		}
		break;
	}
	case 19:
		ok = x_aim(hit, 0, ahead);
		if (ok) x_strike(hit);
		break;
	default: return;
	}
	hook_sound(ok ? 0x45021b6f : 0xc9206cac);
}

static void extra_tick(void)
{
	static XHeld freeze, breath, nopull, drunk, alpha, carFreeze, lock, left, right, beam, mute, brake, burn, dents, ghost;
	static Crowd still, safe, light;
	static bool used, wasJumping;
	static uint32_t slow, fast, crazy, hop, storm, shot, before;
	int what = g_xReq < 100 ? g_xReq : 0, item = g_xItem; /* 100 and up: hook_batch.inc */
	if (what) g_xReq = 0;
	g_xItem = 0;
	if (item > 0 && item <= (int)(sizeof kXItem / sizeof kXItem[0])) {
		Entity who = veh_player();
		hook_sound(veh_valid(who) && x_give_item(who, kXItem[item - 1], g_xAmount) ? 0x45021b6f : 0xc9206cac);
	}
	bool wanted = g_xBreath | g_xRun | g_xJump | g_xAirJump | g_xFreeze | g_xNoPull | g_xDrunk | g_xSeeThrough | g_xLock | g_xIndLeft |
	              g_xIndRight | g_xBeam | g_xEngine | g_xMute | g_xBrake | g_xBurnout | g_xR2Kmh | g_xLimitKmh | g_xStop | g_xCarJump |
	              g_xNoDents | g_xFlip | g_xGhost | g_xCarFreeze | g_xBoom | g_xOneShot | g_xForce | g_xTpGun | g_xZap | (g_xCars != 100) |
	              (g_xPeople != 100) | g_xStill | g_xPush | g_xCrazy | g_xEmp | g_xSafe | g_xHop | g_xStorm | g_xNoGrav;
	/* Nothing on: one more round to put everything back, then no work at all. */
	if (!wanted && !used && !what) return;
	used = wanted;
	if (g_xCars != 100) nat1(X_CAR_DENSITY, nat_float((float)g_xCars / 100.0f));
	if (g_xPeople != 100) nat1(X_PED_DENSITY, nat_float((float)g_xPeople / 100.0f));
	s_fnMe = veh_player();
	s_fnMine = veh_resolve(&s_fnMe);
	if (!s_fnMine) return;
	s_fnNow = *(volatile uint32_t*)(uintptr_t)(MALICE_GAME_BASE + UINT64_C(0xe6b5d30));
	ped_world(s_fnMine, s_fnAt);
	s_fnCar = veh_current(s_fnMe);
	NativeResult last = nat_result(FN_LAST_CAR, 0, 0);
	s_fnLast = (Entity){{last.slot[0], last.slot[1]}};
	Entity me = s_fnMe, car = veh_resolve(&s_fnCar) ? s_fnCar : (Entity){{0, 0}};
	bool driving = veh_valid(car), again = fun_due(&slow, 500);
	uint32_t held = g_xPad, pressed = held & ~before;
	before = held;
	if (what) x_button(what, car);

	x_hold(&freeze, g_xFreeze, driving ? car : me, x_freeze, again);
	x_hold(&carFreeze, g_xCarFreeze, car, x_freeze, again);
	x_hold(&breath, g_xBreath, me, x_breath, again);
	x_hold(&nopull, g_xNoPull, me, x_nopull, again);
	x_hold(&drunk, g_xDrunk, me, x_drunk, again);
	x_hold(&alpha, g_xSeeThrough, me, x_alpha, again);
	x_hold(&lock, g_xLock, car, x_lock, again);
	x_hold(&left, g_xIndLeft, car, x_left, again);
	x_hold(&right, g_xIndRight, car, x_right, again);
	x_hold(&beam, g_xBeam, car, x_beam, again);
	x_hold(&mute, g_xMute, car, x_mute, again);
	x_hold(&brake, g_xBrake, car, x_brake, again);
	x_hold(&burn, g_xBurnout, car, x_burn, again);
	x_hold(&dents, g_xNoDents, car, x_dents, again);
	x_hold(&ghost, g_xGhost, car, x_ghost, again);
	/* the engine stays on in the car that was left, too */
	if (g_xEngine && again) {
		Entity e = driving ? car : s_fnLast;
		if (veh_resolve(&e)) {
			uint64_t args[5] = {e.slot[0], e.slot[1], 1, 1, 0};
			nat_call(X_ENGINE_ON, args, 5);
		}
	}

	bool air = !driving && (ped2(X_IN_AIR, me) & 1);
	bool jumping = !driving && (ped2(X_JUMPING, me) & 1);
	if (g_xJump && jumping && !wasJumping) self_velocity(me, 0, 0, 11.0f);
	wasJumping = jumping;
	if (g_xAirJump && air && (pressed & 0x8000)) self_velocity(me, 0, 0, 8.0f);
	if (g_xRun && !driving && !air && (held & 0x4000)) {
		float at[3], f[3], v[3];
		float x = (float)((int)(g_padStick & 255) - 128), y = (float)((int)(g_padStick >> 8 & 255) - 128);
		float push = length3(x, y, 0);
		if (push > 60.0f && fun_camera(at, f)) {
			float l = length3(f[0], f[1], 0);
			if (l > 0.05f) {
				float fx = f[0] / l, fy = f[1] / l, k = 14.0f / push;
				x_velocity(me, v);
				self_velocity(me, (fx * -y + fy * x) * k, (fy * -y - fx * x) * k, v[2]);
			}
		}
	}

	if (driving) {
		float speed = x_speed(car);
		if (g_xR2Kmh && g_rdR2 && speed > 2.0f && speed < (float)g_xR2Kmh / 3.6f) {
			float next = speed + 0.8f;
			x_call4(X_FORWARD_SPEED, car, nat_float(next), 0);
		}
		if (g_xLimitKmh && speed > (float)g_xLimitKmh / 3.6f + 0.5f)
			x_call4(X_FORWARD_SPEED, car, nat_float((float)g_xLimitKmh / 3.6f), 0);
		if (g_xStop && g_dvL2 && (held & 0x4000)) self_velocity(car, 0, 0, 0);
		if (g_xCarJump && (pressed & 0x2)) {
			float v[3];
			x_velocity(car, v);
			self_velocity(car, v[0], v[1], 8.0f);
		}
		if (g_xFlip && speed < 3.0f && (ped2(X_UPSIDE_DOWN, car) & 1)) {
			uint64_t get[3] = {car.slot[0], car.slot[1], 2};
			NativeVector3 r = nat_vec3(X_GET_ROTATION, get, 3);
			uint64_t set[6] = {car.slot[0], car.slot[1], pair_xy(0, 0), nat_float(r.z), 2, 1};
			nat_call(X_SET_ROTATION, set, 6);
		}
	}

	if ((g_xBoom | g_xOneShot | g_xForce | g_xTpGun | g_xZap) && (ped2(FN_SHOOTING, me) & 1) && fun_due(&shot, 150)) {
		float hit[3], ahead[3];
		Entity e = {{0, 0}};
		if (x_aim(hit, &e, ahead)) {
			intptr_t body = veh_resolve(&e);
			if (body && !fun_mine(e)) {
				if (g_xOneShot && *(uint8_t*)(body + 0x30) == 2 && street(e)) x_kill(e);
				if (g_xForce) self_push(e, ahead[0] * 40.0f, ahead[1] * 40.0f, ahead[2] * 40.0f + 8.0f, false);
			}
			if (g_xBoom) blast(hit, (float)g_xBoomSize, 0.5f);
			if (g_xZap) x_strike(hit);
			if (g_xTpGun && !driving) x_move(me, hit[0], hit[1], hit[2] + 0.5f);
		}
	}

	x_crowd(&still, g_xStill, 2, 80.0f, x_still);
	x_crowd(&safe, g_xSafe, 1, 60.0f, x_safe);
	x_crowd(&light, g_xNoGrav, 3, 30.0f, x_light);
	static Near near[64];
	if ((g_xPush | g_xCrazy | g_xEmp) && fun_due(&fast, 250)) {
		bool drive = g_xCrazy && fun_due(&crazy, 900);
		int n = fun_near(s_fnAt, g_xPush && !(g_xCrazy | g_xEmp) ? 12.0f : 50.0f, 2, near, 64);
		for (int i = 0; i < n; ++i) {
			float p[3];
			ped_world(near[i].object, p);
			if (g_xPush && length3(p[0] - s_fnAt[0], p[1] - s_fnAt[1], p[2] - s_fnAt[2]) < 12.0f)
				push_away(&near[i], s_fnAt, 12.0f, 12.0f, 0.1f);
			if (drive) x_call4(X_FORWARD_SPEED, near[i].e, nat_float(30.0f), 0);
			if (g_xEmp) {
				uint64_t args[5] = {near[i].e.slot[0], near[i].e.slot[1], 0, 1, 1};
				nat_call(X_ENGINE_ON, args, 5);
			}
		}
	}
	if (g_xHop && fun_due(&hop, 1300)) {
		int n = fun_near(s_fnAt, 30.0f, 3, near, 64);
		for (int i = 0; i < n; ++i) push_away(&near[i], s_fnAt, 30.0f, 0.5f, 14.0f);
	}
	if (g_xStorm && fun_due(&storm, 700)) {
		float at[3] = {s_fnAt[0] + (fun_part() - 0.5f) * 80.0f, s_fnAt[1] + (fun_part() - 0.5f) * 80.0f, s_fnAt[2]};
		x_strike(at);
	}
}
