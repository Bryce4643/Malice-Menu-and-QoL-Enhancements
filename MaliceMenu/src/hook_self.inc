/* Movement, health and street features ported from Kerosene (MIT, (c) ACDevkit),
 * src/player.cpp and src/world.cpp. Tuning values are its own, measured in game. */
#define SN_SPEED PN(0x6a85d00)
#define SN_IN_AIR PN(0x6a7d4d0)
#define SN_EXPLODE PN(0x6a75780)
#define SN_POPULATION PN(0x6a8aa60)
#define SN_HEIGHT PN(0x6a8e620)
#define SN_FALLING PN(0x6b53fa0)
#define SN_JUMPING PN(0x6b54360)
#define SN_RAGDOLL PN(0x6b54440)
#define SN_FLEEING PN(0x6b54070)
#define SN_ON_FOOT PN(0x6b52ee0)
#define SN_DIVING PN(0x6b52d30)
#define SN_CLIMBING PN(0x6b56000)
#define SN_SWIMMING PN(0x6b56320)
#define SN_VAULTING PN(0x6b563f0)
#define SN_GETTING_UP PN(0x6c3abe0)
#define SN_WALKING PN(0x6c379d0)
#define SN_RUNNING PN(0x6c37ae0)
#define SN_SPRINTING PN(0x6c3acb0)
#define SN_MOVE_RATE PN(0x6b7e460)
#define SN_BUMP_RAGDOLL PN(0x6b861a0)
#define SN_RAGDOLL_FREE PN(0x6b76c00)
#define SN_ON_BIKE PN(0x6b84340)
#define SN_VITAL PN(0x6b5eef0)
#define SN_VITAL_MAX PN(0x6b68510)
#define SN_SET_VITAL PN(0x6b60ad0)
#define SN_ARMOUR_PROFILE PN(0x6b60700)
#define SN_FOCUS_ON PN(0x6b9e650)
#define SN_FOCUS_CHARGE PN(0x6ba54a0)
#define SN_LEAD_GET PN(0x6b8d6e0)   /* character hash -> persistent character */
#define SN_LEAD_VALID PN(0x6b8e320)
#define SN_LEAD_PED PN(0x6b8d780)
#define SN_LEAD_SPAWN PN(0x6b8f200)
#define SN_LEAD_DEAD PN(0x6b8d970)
#define SN_LEAD_REVIVE PN(0x6b8df30)
#define SN_LEAD_DESPAWN PN(0x6b8fdd0)
#define SN_COORDS PN(0x6a7fd80)
#define SN_READY PN(0x6b5fb40)
#define SN_REMOVE_TARGET PN(0x6a4bce0)
#define SN_CALM_STREET PN(0x6b50620)
#define SN_NO_SHOCKING PN(0x6a7b200)
#define SN_RANDOM_COPS PN(0x6b62580)
#define SN_ALL_FLEE PN(0x6ae2210)
#define SN_PED_DENSITY PN(0x6b82f60)
#define SN_SCENARIO_DENSITY PN(0x6b87e40)
#define SN_AMBIENT_DENSITY PN(0x6b87490)
#define SN_CAR_DENSITY PN(0x6cdfc10)
#define SN_RANDOM_CAR_DENSITY PN(0x6ce4810)
#define SN_PARKED_DENSITY PN(0x6ce4790)
#define SN_CAR_RANGE PN(0x6ce3c00)
#define SN_TRAINS PN(0x6cb0b30)
#define SN_BOATS PN(0x6caf540)
#define SN_REPAIR PN(0x6cb0e90)
#define SN_CAR_TO_GROUND PN(0x6cce300)

/* Every cause of a knockdown except the one for dead people. */
#define RAGDOLL_CAUSES 0x3efffu
#define ARMOUR_PROFILE 0xa15c4005u /* joaat("standard_player_armour") */

static bool ask(uintptr_t h, Entity e)
{
	uint64_t args[6] = {e.slot[0], e.slot[1]};
	return nat_call(h, args, 2) & 1;
}
static float as_float(uint64_t bits)
{
	union {
		uint32_t u;
		float f;
	} v = {.u = (uint32_t)bits};
	return v.f;
}
static float clampf(float v, float lo, float hi)
{
	return v < lo ? lo : v > hi ? hi : v;
}
static float flat(float x, float y)
{
	return esp_sqrt(x * x + y * y);
}
static NativeVector3 self_speed(Entity e)
{
	uint64_t args[4] = {e.slot[0], e.slot[1], 0};
	return nat_vec3(SN_SPEED, args, 3);
}
static void self_velocity(Entity e, float x, float y, float z)
{
	nat4(ON_SET_VELOCITY, e.slot[0], e.slot[1], pair_xy(x, y), nat_float(z));
}
static void self_push(Entity e, float x, float y, float z, bool own_axes)
{
	uint64_t args[13] = {e.slot[0], e.slot[1], 1, pair_xy(x, y), nat_float(z), 0, 0, 0, own_axes, 1, 1, 0, 1};
	nat_call(ON_FORCE, args, 13);
}

/* Seconds since the last call, at most a tenth. */
static float self_step(void)
{
	static int64_t last;
	int64_t tv[2] = {0};
	if (!g_fnGettimeofday || ((int (*)(int64_t*, void*))g_fnGettimeofday)(tv, 0)) return 1.0f / 30.0f;
	int64_t now = tv[0] * 1000000 + tv[1], gap = now - last;
	last = now;
	return gap <= 0 ? 0.0f : gap > 100000 ? 0.1f : (float)gap * 0.000001f;
}

static void stay_up(Entity me)
{
	ped3(PN_CAN_RAGDOLL, me, 0);
	ped3(SN_BUMP_RAGDOLL, me, 0);
	ped3(GN_RAGDOLL_BLOCK, me, RAGDOLL_CAUSES);
}
static void may_fall(Entity me)
{
	ped3(SN_RAGDOLL_FREE, me, RAGDOLL_CAUSES);
	ped3(SN_BUMP_RAGDOLL, me, 1);
	if (!g_pNoRagdoll) ped3(PN_CAN_RAGDOLL, me, 1);
}

/* ---- run speed: a push along the way you move, while the feet are on the ground ---- */
static bool off_feet(Entity me)
{
	return !ask(SN_ON_FOOT, me) || ask(SN_RAGDOLL, me) || ask(SN_SWIMMING, me) || ask(SN_CLIMBING, me) ||
	       ask(SN_VAULTING, me) || ask(SN_DIVING, me) || ask(SN_GETTING_UP, me);
}
static void run_tick(Entity me, intptr_t mine, float dt)
{
	static Entity owner;
	static float extra, ramp, ground, since = 99.0f;
	float mult = (float)g_slRun * 0.01f;
	if (veh_valid(owner) && (g_slRun <= 100 || !same_ped(owner, me))) {
		if (veh_resolve(&owner)) ped3(SN_MOVE_RATE, owner, nat_float(1.0f));
		owner = (Entity){{0, 0}};
		extra = ramp = ground = 0;
		since = 99.0f;
	}
	if (g_slRun <= 100) return;
	owner = me;
	since += dt;
	ped3(SN_MOVE_RATE, me, nat_float(mult < 1.15f ? mult : 1.15f));
	NativeVector3 v = self_speed(me);
	float speed = flat(v.x, v.y);
	bool air = ask(SN_IN_AIR, me) || ask(SN_FALLING, me) || ask(SN_JUMPING, me);
	if (air || g_pNoclip || g_slFreeze || off_feet(me)) {
		extra = ramp = 0;
		/* In the air a push would add up: take back what is above the ground speed. */
		if (air && !g_pNoclip && since < 0.6f && speed > ground + 0.5f && speed > 0.1f)
			self_velocity(me, v.x * ground / speed, v.y * ground / speed, v.z);
		return;
	}
	ground = speed;
	float base = ask(SN_SPRINTING, me) ? 7.0f : ask(SN_RUNNING, me) ? 4.5f : ask(SN_WALKING, me) ? 1.6f : 0.0f;
	if (base <= 0 || speed < 0.5f * base) { /* standing, or against a wall */
		extra = ramp = 0;
		return;
	}
	float target = base * mult, lead = (target - base) / 0.8f;
	if (ground > target) ground = target;
	extra = clampf(extra + 2.5f * (target - speed) * dt / 0.8f, -lead, 70.0f);
	ramp = clampf(ramp + dt / 0.3f, 0, 1.0f);
	float force = clampf((lead + extra) * ramp, 0, 70.0f);
	if (force <= 0) return;
	const float* f = (const float*)(mine + 0x50);
	self_push(me, (v.x * f[1] - v.y * f[0]) / speed * force, (v.x * f[0] + v.y * f[1]) / speed * force, 0, true);
	since = 0;
}

/* ---- super jump: the game's own jump, given the speed and pushes for the height asked ---- */
static void landing_blast(const float* at, float height)
{
	static const float ring[8][2] = {{1, 0},  {0.707f, 0.707f},   {0, 1},  {-0.707f, 0.707f},
	                                 {-1, 0}, {-0.707f, -0.707f}, {0, -1}, {0.707f, -0.707f}};
	float feet = at[2] - 1.0f, scale = 0.5f + height * 0.1f, shake = 0.5f + height * 0.05f;
	uint64_t args[7] = {pair_xy(at[0], at[1]), nat_float(feet), 0, nat_float(scale), 1, 0,
	                    nat_float(shake > 3.0f ? 3.0f : shake)};
	nat_call(SN_EXPLODE, args, 7);
	if (height < 8.0f) return;
	float r = 1.5f + height * 0.12f;
	int step = height < 25.0f ? 2 : 1;
	for (int i = 0; i < 8; i += step) {
		uint64_t more[7] = {pair_xy(at[0] + ring[i][0] * r, at[1] + ring[i][1] * r), nat_float(feet), 0,
		                    nat_float(scale * 0.6f)};
		nat_call(SN_EXPLODE, more, 7);
	}
}

typedef struct Jump {
	Entity ped;
	bool active, lifted, touched, again, blasted, carry, seen;
	float air, landed, flight, up, top;
	float hx, hy, dx, dy;
	float ix, iy, iz;
	NativeVector3 before;
	float last[3];
	int blocked;
} Jump;
static Jump s_jump;

static void jump_end(void)
{
	Jump* j = &s_jump;
	if (j->active && veh_resolve(&j->ped)) {
		if (!STAYS_ALIVE && !g_pNoclip && veh_resolve(&j->ped))
			holds_release(veh_resolve(&j->ped), 1u << HOLD_INVINCIBLE, HOLD_BY_NATIVE);
		may_fall(j->ped);
	}
	*j = (Jump){0};
}
static void jump_start(Entity me, intptr_t mine)
{
	Jump* j = &s_jump;
	*j = (Jump){.ped = me, .active = true};
	NativeVector3 v = self_speed(me);
	const float* f = (const float*)(mine + 0x50);
	float speed = flat(v.x, v.y), n = flat(f[0], f[1]);
	if (n < 0.001f) n = 0.001f;
	j->dx = speed > 1.0f ? v.x / speed : f[0] / n;
	j->dy = speed > 1.0f ? v.y / speed : f[1] / n;
	ped_world(mine, j->last);
	j->top = j->last[2];
	ped3(NATIVE_SET_ENTITY_INVINCIBLE, me, 1);
}
static void jump_tick(Entity me, intptr_t mine, float dt)
{
	Jump* j = &s_jump;
	if (j->active && (!g_slJump || !same_ped(j->ped, me))) jump_end();
	if (!g_slJump) return;
	bool taken = g_pNoclip || g_slFreeze || ped_dead(mine);
	if (!j->active) {
		if (taken || !ask(SN_JUMPING, me) || !ask(SN_ON_FOOT, me) || ask(SN_SWIMMING, me) || ask(SN_CLIMBING, me) ||
		    ask(SN_RAGDOLL, me))
			return;
		jump_start(me, mine);
	}
	float at[3];
	ped_world(mine, at);
	float x = at[0] - j->last[0], y = at[1] - j->last[1], z = at[2] - j->last[2];
	if (taken || !ask(SN_ON_FOOT, me) || x * x + y * y + z * z > 400.0f) { /* the last one: a teleport */
		jump_end();
		return;
	}
	bool air = ask(SN_IN_AIR, me) || ask(SN_FALLING, me);
	float height = (float)g_slJumpHeight;
	stay_up(me);
	if (!j->lifted) {
		memcpy(j->last, at, sizeof at);
		if (!air) {
			if (!ask(SN_JUMPING, me)) jump_end();
			return;
		}
		j->air += dt;
		NativeVector3 v = self_speed(me);
		float up = esp_sqrt(2.0f * 9.81f * height);
		if (g_slForward) {
			j->hx = j->dx * up;
			j->hy = j->dy * up;
			self_velocity(me, j->hx, j->hy, v.z > up ? v.z : up);
		} else {
			if (v.z < up) self_velocity(me, v.x, v.y, up);
			if (flat(v.x, v.y) > flat(j->hx, j->hy)) {
				j->hx = v.x;
				j->hy = v.y;
			}
		}
		if (j->air >= 0.12f) {
			j->lifted = true;
			j->carry = flat(j->hx, j->hy) > 0.5f;
			j->up = up;
		}
		return;
	}
	if (air && !j->touched) {
		if (at[2] > j->top) j->top = at[2];
		NativeVector3 v = self_speed(me), m = v;
		j->flight += dt;
		if (j->carry) {
			float want = flat(j->hx, j->hy) * dt;
			j->blocked = want > 0.02f && flat(x, y) < want / 3.0f ? j->blocked + 1 : 0;
			if (j->blocked >= 6) j->carry = false; /* a wall */
		}
		if (j->seen) {
			m.x = 0.5f * (v.x + j->before.x);
			m.y = 0.5f * (v.y + j->before.y);
			m.z = 0.5f * (v.z + j->before.z);
		}
		j->before = v;
		j->seen = true;
		float ex = j->carry ? j->hx - m.x : 0, ey = j->carry ? j->hy - m.y : 0;
		float ez = v.z < -15.0f ? 0 : j->up - 9.81f * j->flight - m.z;
		j->ix = j->carry ? clampf(j->ix + ex * dt, -20.0f, 20.0f) : 0;
		j->iy = j->carry ? clampf(j->iy + ey * dt, -20.0f, 20.0f) : 0;
		j->iz = clampf(j->iz + ez * dt, -20.0f, 20.0f);
		self_push(me, clampf(0.8f * ex + 4.0f * j->ix, -20.0f, 20.0f), clampf(0.8f * ey + 4.0f * j->iy, -20.0f, 20.0f),
		          clampf(0.8f * ez + 2.0f * j->iz, -20.0f, 20.0f), false);
		if (v.z < -15.0f) {
			float gap = as_float(ped3(SN_HEIGHT, me, 0)), brake = -v.z * 0.25f;
			if (gap > 0.3f && gap < (brake > 4.0f ? brake : 4.0f)) self_velocity(me, v.x, v.y, -12.0f);
		}
		memcpy(j->last, at, sizeof at);
		return;
	}
	memcpy(j->last, at, sizeof at);
	if (air) return;
	j->touched = true;
	if (!ask(SN_JUMPING, me))
		j->again = true;
	else if (j->again) {
		jump_start(me, mine);
		return;
	}
	if (j->landed == 0) {
		float drop = j->top - at[2];
		if (!j->blasted && g_slBlast && drop >= 1.5f) {
			j->blasted = true;
			landing_blast(at, height);
		}
		if (drop >= 3.5f) { /* no flailing after a high fall */
			nat4(GN_CLEAR_TASKS_NOW, me.slot[0], me.slot[1], 0, 0);
			self_velocity(me, 0, 0, 0);
		}
	}
	j->landed += dt > 0 ? dt : 0.001f;
	if (j->landed >= 1.0f) jump_end();
}

/* ---- health, armour, focus ---- */
static float vital_max(Entity me, uint32_t which)
{
	return as_float(ped3(SN_VITAL_MAX, me, which));
}
static void vitals_fill(Entity me)
{
	for (uint32_t i = 0; i < 6; ++i) {
		float max = vital_max(me, i);
		if (max > 0) nat4(SN_SET_VITAL, me.slot[0], me.slot[1], nat_float(max), i);
	}
}
static void regen_tick(Entity me, intptr_t mine)
{
	static Entity owner;
	static int32_t before;
	static uint32_t wait;
	uint32_t now = (uint32_t)g_frame;
	if (!g_slRegen || now % 15 != 3) return;
	int32_t hp = (int32_t)ped2(PN_GET_HEALTH, me), max = (int32_t)ped2(PN_GET_MAX_HEALTH, me);
	if (!same_ped(owner, me)) {
		owner = me;
		before = hp;
	}
	if (hp < before) wait = now + 45;
	before = hp;
	if (hp <= 0 || max <= 0 || hp >= max || (int32_t)(now - wait) < 0 || ped_dead(mine)) return;
	int32_t next = hp + (max >= 25 ? max / 25 : 1);
	if (next > max) next = max;
	uint64_t args[7] = {me.slot[0], me.slot[1], (uint32_t)next};
	nat_call(PN_SET_HEALTH, args, 7);
	before = next;
}
static void focus_charge(Entity me)
{
	if (!(ped3(SN_FOCUS_ON, me, 0) & 1)) return;
	uint64_t args[6] = {me.slot[0], me.slot[1], 0, nat_float(100.0f), 1, 0};
	nat_call(SN_FOCUS_CHARGE, args, 6);
}
static void armour_text(Entity me)
{
	char* out = g_slArmour;
	float max = vital_max(me, 1);
	if (!(max > 0 && max < 100000.0f)) {
		text_append(out, "none");
		return;
	}
	out = number_append(out, (int64_t)as_float(ped3(SN_VITAL, me, 1)));
	out = text_append(out, " / ");
	number_append(out, (int64_t)max);
}

/* ---- people and cars around you ---- */
typedef struct Near {
	Entity e;
	intptr_t object;
} Near;
static int near_list(uintptr_t where, uint8_t type, intptr_t mine, float range, Near* out, int max)
{
	uint8_t* pool = *(uint8_t**)where;
	if (!pool) return 0;
	uint32_t capacity = *(uint32_t*)(pool + 0xc), stride = *(uint32_t*)(pool + 8);
	uint32_t* slots = *(uint32_t**)(pool + 0x20);
	uint8_t* base = *(uint8_t**)pool;
	if (capacity - 1 >= 0xfff || !slots || !base) return 0;
	int n = 0;
	for (uint32_t i = 0; i < capacity && n < max; ++i) {
		if (~slots[i] & 0x1ffff) continue;
		intptr_t object = (intptr_t)(base + (uintptr_t)stride * i);
		if (object == mine || *(uint8_t*)(object + 0x30) != type || !*(uint8_t**)(object + 0x20) ||
		    ped_gap2(object, mine) > range * range)
			continue;
		Entity e = {{0, 0}};
		((void (*)(intptr_t, uint64_t*, int))(uintptr_t)GAME_HANDLE_FROM_ENTITY)(object, e.slot, 2);
		if (veh_valid(e)) out[n++] = (Near){e, object};
	}
	return n;
}
/* Ordinary street population: not a story mission's own, not something we made. */
static bool street(Entity e)
{
	uint32_t kind = (uint32_t)ped2(SN_POPULATION, e);
	return kind >= 1 && kind <= 5;
}
static void ignore_tick(Entity me, intptr_t mine)
{
	static Near near[32];
	if (!g_slIgnore) return;
	if (!g_trFlee) nat1(SN_CALM_STREET, 1);
	if (!g_trFlee) nat0(SN_NO_SHOCKING);
	if ((uint32_t)g_frame % 15 != 9) return;
	int n = near_list(GAME_PED_POOL, 3, mine, 90.0f, near, 32);
	for (int i = 0; i < n; ++i) {
		Entity e = near[i].e;
		if (ped_dead(near[i].object) || guard_index(e) >= 0) continue;
		if (nat4(GN_IN_COMBAT, e.slot[0], e.slot[1], me.slot[0], me.slot[1]) & 1)
			nat4(SN_REMOVE_TARGET, e.slot[0], e.slot[1], me.slot[0], me.slot[1]);
		else if (g_trFlee || !ask(SN_FLEEING, e) || !street(e))
			continue;
		nat4(GN_CLEAR_TASKS, e.slot[0], e.slot[1], 0, 0);
	}
}

#define STILL 96
static void still_tick(Entity me, intptr_t mine)
{
	static Entity held[STILL];
	static int n;
	static Near near[STILL];
	if (!g_trFreeze) {
		for (int i = 0; i < n; ++i)
			if (veh_resolve(&held[i])) ped3(ON_FREEZE, held[i], 0);
		n = 0;
		return;
	}
	Entity car = veh_current(me);
	/* Gone, or the car you just got into. */
	for (int i = 0; i < n; ++i) {
		bool drive = veh_valid(car) && same_ped(held[i], car);
		if (drive) ped3(ON_FREEZE, held[i], 0);
		if (drive || !veh_resolve(&held[i])) held[i--] = held[--n];
	}
	if ((uint32_t)g_frame % 30 != 17) return;
	for (int pass = 0; pass < 2; ++pass) {
		int found = pass ? near_list(GAME_VEHICLE_POOL, 2, mine, 80.0f, near, STILL)
		                 : near_list(GAME_PED_POOL, 3, mine, 80.0f, near, STILL);
		for (int i = 0; i < found && n < STILL; ++i) {
			Entity e = near[i].e;
			bool skip = !pass && (guard_index(e) >= 0 || veh_valid(veh_current(e)));
			if (pass) {
				skip = same_ped(e, car);
				for (int k = 0; k < GUARDS && !skip; ++k)
					skip = veh_valid(s_guard[k].ped) && same_ped(veh_current(s_guard[k].ped), e);
			}
			for (int k = 0; k < n && !skip; ++k) skip = same_ped(held[k], e);
			if (skip) continue;
			ped3(ON_FREEZE, e, 1);
			held[n++] = e;
		}
	}
}

#define RIOTERS 24
static void riot_tick(Entity me, intptr_t mine)
{
	static struct {
		Entity e;
		uint8_t gun, ready;
	} mob[RIOTERS];
	static int n;
	static uint32_t dice = 0x2545f491u;
	static const uint8_t guns[3] = {4, 17, 79}; /* pistol, SMG, machete */
	static Near near[RIOTERS];
	if (!g_trRiot) {
		for (int i = 0; i < n; ++i)
			if (veh_resolve(&mob[i].e)) {
				ped3(GN_IGNORE_EVENTS, mob[i].e, 0);
				nat4(GN_CLEAR_TASKS, mob[i].e.slot[0], mob[i].e.slot[1], 0, 0);
			}
		n = 0;
		return;
	}
	uint32_t phase = (uint32_t)g_frame % 60;
	if (phase % 15 != 6) return;
	for (int i = 0; i < n; ++i) {
		intptr_t body = veh_resolve(&mob[i].e);
		if (!body || ped_dead(body) || ped_gap2(body, mine) > 120.0f * 120.0f) {
			mob[i--] = mob[--n];
			continue;
		}
		uint32_t hash = kWeapons[mob[i].gun].hash;
		if (!mob[i].ready && weapon_owned(mob[i].e, hash)) {
			weapon_refill(mob[i].e, hash);
			guard_wield(mob[i].e, hash);
			mob[i].ready = 1;
		}
	}
	if (phase != 6) return;
	int found = near_list(GAME_PED_POOL, 3, mine, 60.0f, near, RIOTERS), added = 0;
	for (int i = 0; i < found && n < RIOTERS && added < 6; ++i) {
		Entity e = near[i].e;
		bool skip = ped_dead(near[i].object) || guard_index(e) >= 0 || !street(e) ||
		            *(uint32_t*)(*(uint8_t**)(near[i].object + 0x20) + 0x264) != GAME_HUMAN_MODEL_TYPE;
		for (int k = 0; k < n && !skip; ++k) skip = same_ped(mob[k].e, e);
		if (skip) continue;
		mob[n].e = e;
		mob[n].gun = guns[(uint32_t)n % 3];
		mob[n].ready = 0;
		ped3(GN_IGNORE_EVENTS, e, 1);
		weapon_add(e, kWeapons[mob[n].gun].hash, 0, 0, UINT64_C(0x100000001));
		++n;
		++added;
	}
	for (int i = 0; i < n; ++i) {
		dice = dice * 1664525u + 1013904223u;
		uint32_t roll = dice >> 8;
		Entity e = mob[i].e, foe;
		if (g_trRiotMe && roll % 4 == 0)
			foe = me;
		else if (n > 1)
			foe = mob[((uint32_t)i + 1 + (roll >> 4) % (uint32_t)(n - 1)) % (uint32_t)n].e;
		else
			continue;
		if (nat4(GN_IN_COMBAT, e.slot[0], e.slot[1], foe.slot[0], foe.slot[1]) & 1) continue;
		uint64_t args[8] = {e.slot[0], e.slot[1], foe.slot[0], foe.slot[1]};
		nat_call(GN_COMBAT_PED, args, 8);
	}
}

static void traffic_tick(Entity me)
{
	static const float amount[7] = {0, 0.25f, 0.5f, 0.75f, 1.0f, 1.5f, 2.0f};
	static bool empty, no_cops;
	if (g_trCars != 4) {
		uint64_t v = nat_float(amount[(uint32_t)g_trCars < 7 ? g_trCars : 4]);
		nat1(SN_CAR_DENSITY, v);
		nat1(SN_RANDOM_CAR_DENSITY, v);
		nat1(SN_PARKED_DENSITY, v);
	}
	if (g_trPeople != 4) {
		uint64_t v = nat_float(amount[(uint32_t)g_trPeople < 7 ? g_trPeople : 4]);
		nat1(SN_PED_DENSITY, v);
		nat1(SN_SCENARIO_DENSITY, v);
		nat1(SN_AMBIENT_DENSITY, v);
	}
	bool none = g_trCars == 0;
	if (none || empty) nat1(SN_CAR_RANGE, nat_float(none ? 0.0f : 1.0f));
	if (none != empty) {
		nat1(SN_TRAINS, !none);
		nat1(SN_BOATS, !none);
		empty = none;
	}
	if (g_trFlee) ped2(SN_ALL_FLEE, me);
	if (g_trNoCops ? (uint32_t)g_frame % 22 == 0 : no_cops) nat1(SN_RANDOM_COPS, !g_trNoCops);
	no_cops = g_trNoCops;
}

/* Jason and Lucia. The one you are not may be parked by the game: it is asked to
 * put them in the world first, then they are set down in front of you. */
static Entity lead_ped(uint32_t name, Entity* character)
{
	NativeResult r = nat_result(SN_LEAD_GET, (uint64_t[4]){name}, 1);
	*character = (Entity){{r.slot[0], r.slot[1]}};
	if (!veh_valid(*character) || !ask(SN_LEAD_VALID, *character)) return *character = (Entity){{0, 0}};
	r = nat_result(SN_LEAD_PED, (uint64_t[4]){character->slot[0], character->slot[1]}, 2);
	return (Entity){{r.slot[0], r.slot[1]}};
}
/* A parked lead is a stored body that is never drawn, even once nothing hides it: the game
 * puts that one away and builds a fresh one first (g_ldLog 8 drawn, 9 old body gone after).
 * The game may keep a parked lead where it stored them, or carry them back after a
 * move: ask until there is a living body, then set it down until it stays.
 * g_ldLog: 0 step, 1 dead + 10 * holds released, 2 spawns asked, 3 moves, 4 carried back, 5 metres away,
 * 6 way of moving, 7 result (1 stayed, 2 no body, 3 would not stay, 4 not a lead). */
static void lead_tick(bool start, intptr_t mine)
{
	static const uint32_t names[2] = {0x072b3ff4u, 0xd058819fu};
	static uint32_t begun, moved, wanted, next;
	static bool fresh;
	static int near;
	uint32_t now = (uint32_t)g_frame;
	Entity character;
	if (start) {
		begun = 0;
		for (int i = 0; i < 12; ++i) g_ldLog[i] = 0;
		for (int i = 0; i < 2; ++i) {
			Entity ped = lead_ped(names[i], &character);
			if (veh_resolve(&ped) != mine) continue;
			wanted = names[1 - i];
			begun = now | 1;
			moved = 0;
			near = 0;
			next = now;
			fresh = false;
			g_ldLog[0] = 1;
		}
		if (!begun) {
			g_ldLog[7] = 4;
			hook_sound(0xc9206cac); /* you are neither of them now */
		}
		return;
	}
	if (!begun || now % 3) return;
	uint32_t age = now - begun;
	Entity ped = lead_ped(wanted, &character);
	intptr_t there = veh_resolve(&ped);
	if (there == mine) {
		begun = 0;
		return;
	}
	if (!moved) {
		uint64_t who[4] = {character.slot[0], character.slot[1]};
		bool due = (int32_t)(now - next) >= 0;
		if (!fresh) {
			if (there && age < 150) {
				if (due) {
					if (ped_dead(there)) g_ldLog[1] = 1;
					nat_call(SN_LEAD_DESPAWN, who, 2);
					next = now + 45;
				}
				return;
			}
			fresh = true; /* gone, or it would not go: use what there is */
			g_ldLog[9] = there ? -1 : (int32_t)age;
			due = true;
		}
		if (!there || ped_dead(there)) {
			if (age > 600) {
				begun = 0;
				g_ldLog[7] = 2;
				hook_sound(0xc9206cac);
			} else if (due && veh_valid(character)) {
				if (ask(SN_LEAD_DEAD, character)) nat_result(SN_LEAD_REVIVE, who, 2);
				nat_result(SN_LEAD_SPAWN, who, 2);
				next = now + 60;
				++g_ldLog[2];
			}
			return;
		}
		moved = now | 1;
		g_ldLog[0] = 2;
		nat4(GN_MISSION_ENTITY, ped.slot[0], ped.slot[1], 1, 1);
		nat4(GN_CLEAR_TASKS_NOW, ped.slot[0], ped.slot[1], 0, 0);
	} else if (!there) {
		moved = 0; /* taken away meanwhile: ask again */
		return;
	}

	bool drawn = ask(SN_READY, ped);
	g_ldLog[8] = drawn;
	if ((now - moved) % 30 < 3) {
		ped3(ON_FREEZE, ped, 0);
		entity_collision(ped, true);
		ped3(PN_SET_VISIBLE, ped, 1);
		g_ldLog[1] += 10 * holds_release(there, 0xff & ~(1u << HOLD_INVINCIBLE), 0);
	}

	const float* f = (const float*)(mine + 0x50);
	float p[3], q[3];
	ped_world(mine, p);
	ped_world(there, q);
	float dx = q[0] - p[0], dy = q[1] - p[1], dz = q[2] - p[2];
	float away = esp_sqrt(dx * dx + dy * dy + dz * dz);
	g_ldLog[5] = (int32_t)away;
	uint32_t since = now - moved;
	if (away < 8.0f) {
		if (++near < 30 || (!drawn && since < 300)) return; /* three seconds in a row */
		begun = 0;
		g_ldLog[7] = 1;
		hook_sound(0x45021b6f);
		return;
	}
	if (near) ++g_ldLog[4];
	near = 0;
	if (since > 300) {
		begun = 0;
		g_ldLog[7] = 3;
		hook_sound(0xc9206cac);
		return;
	}
	p[0] += f[0] * 2.5f;
	p[1] += f[1] * 2.5f;
	g_ldLog[6] = since < 90 ? 1 : 2;
	++g_ldLog[3];
	uint64_t args[9] = {ped.slot[0], ped.slot[1], pair_xy(p[0], p[1]), 0, 0, 0, 0, 0, nat_float(-1.0f)};
	if (since < 90) { /* the way that sets feet on the ground */
		args[3] = nat_float(p[2] - 1.0f);
		nat_call(SN_COORDS, args, 9);
	} else { /* the way the bodyguards are put in place */
		args[3] = nat_float(p[2]);
		nat_call(GAME_ENTITY_SET_POSITION, args, 8);
	}
}

static bool self_action(int request, Entity me)
{
	Entity car = veh_current(me);
	intptr_t body = veh_resolve(&car);
	switch (request) {
	case 1: /* armour: answered by the caller once the profile has settled */
		nat3(SN_ARMOUR_PROFILE, me.slot[0], me.slot[1], ARMOUR_PROFILE);
		return true;
	case 2:
		if (!(ped3(SN_FOCUS_ON, me, 0) & 1)) return false;
		for (int i = 0; i < 12; ++i) focus_charge(me);
		return true;
	case 3:
		player_heal(me);
		vitals_fill(me);
		g_pReq = 2; /* and clean up */
		return true;
	case 5:
		if (!body) return false;
		ped2(SN_REPAIR, car);
		return true;
	case 6: {
		if (!body) return false;
		const float* f = (const float*)(body + 0x50);
		entity_rotation(car, 0, heading_of(f[0], f[1]));
		uint64_t args[6] = {car.slot[0], car.slot[1]};
		nat_call(SN_CAR_TO_GROUND, args, 5);
		return true;
	}
	}
	return false;
}

#include "hook_drive.inc"
#include "hook_auto.inc"

static void self_tick(void)
{
	static Entity frozen, rider;
	static uint32_t armour_due;
	float dt = self_step();
	Entity me = veh_player();
	intptr_t mine = veh_resolve(&me);
	if (!mine) return;
	uint32_t now = (uint32_t)g_frame;

	int request = g_slReq;
	g_slReq = 0;
	lead_tick(request == 4, mine);
	if (request && request != 4) {
		bool ok = self_action(request, me);
		if (request == 1) armour_due = (now + 20) | 1;
		else hook_sound(ok ? 0x45021b6f : 0xc9206cac);
	}
	if (armour_due && (int32_t)(now - armour_due) >= 0) {
		armour_due = 0;
		bool ok = vital_max(me, 1) > 0;
		if (ok) vitals_fill(me);
		hook_sound(ok ? 0x45021b6f : 0xc9206cac);
	}
	if (g_open && g_page == 45 && now % 15 == 0) {
		armour_text(me);
		++g_rev;
	}

	/* An unfreeze straight after a freeze can be lost: repeated for a second. */
	static uint32_t thaw;
	bool hold = g_slFreeze && !g_pNoclip;
	if (veh_valid(frozen) && !same_ped(frozen, me)) {
		if (veh_resolve(&frozen)) ped3(ON_FREEZE, frozen, 0);
		frozen = (Entity){{0, 0}};
	}
	if (hold) {
		if (!veh_valid(frozen) || now % 15 == 5) ped3(ON_FREEZE, me, 1);
		frozen = me;
		thaw = (now + 30) | 1;
	} else if (veh_valid(frozen)) {
		if (g_pNoclip || (int32_t)(now - thaw) >= 0)
			frozen = (Entity){{0, 0}};
		else if (now % 3 == 0) {
			ped3(ON_FREEZE, me, 0);
			player_let_go(me, 1u << HOLD_FROZEN);
		}
	}

	bool riding = g_slBike && ask(SN_ON_BIKE, me);
	if (veh_valid(rider) && (!riding || !same_ped(rider, me))) {
		if (!STAYS_ALIVE && veh_resolve(&rider)) ped3(PN_KNOCKED_OFF, rider, 0);
		rider = (Entity){{0, 0}};
	}
	if (riding) {
		ped3(PN_KNOCKED_OFF, me, 1);
		rider = me;
	}

	run_tick(me, mine, dt);
	jump_tick(me, mine, dt);
	regen_tick(me, mine);
	if (g_slFocus && now % 8 == 0) focus_charge(me);
	ignore_tick(me, mine);
	traffic_tick(me);
	still_tick(me, mine);
	riot_tick(me, mine);
	drive_tick(me, dt);
	auto_tick(me, dt);
}

/* For plugins: people or cars around the player, the nearest first. */
int people_near(int cars, float range, uint64_t (*out)[2], int most)
{
	static Near near[128];
	Entity me = veh_player();
	intptr_t mine = veh_resolve(&me);
	if (!mine) return 0;
	int n = near_list(cars ? GAME_VEHICLE_POOL : GAME_PED_POOL, cars ? 2 : 3, mine, range, near, 128), got = 0;
	for (; got < most && got < n; ++got) {
		int best = got;
		for (int i = got + 1; i < n; ++i)
			if (ped_gap2(near[i].object, mine) < ped_gap2(near[best].object, mine)) best = i;
		Near t = near[got];
		near[got] = near[best];
		near[best] = t;
		out[got][0] = near[got].e.slot[0];
		out[got][1] = near[got].e.slot[1];
	}
	return got;
}
