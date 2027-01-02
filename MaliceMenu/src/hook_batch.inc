/* The rows of tools/pages/batch.py: more of what 0.8 has, made of plain calls into the game.
 * Function addresses (batch_natives.h): the 01.003.001 column of the 0.8 source's docs/NATIVES.md (GPL-3), less the
 * 0x400000 it counts from.  Included by hooks.c after hook_extra.inc, whose helpers it uses. */
#include "batch_natives.h"
#include "batch_vars.h"

#define PAD_L3 0x2u
#define PAD_R3 0x4u
#define PAD_L1 0x400u
#define PAD_R1 0x800u
#define PAD_CROSS 0x4000u
#define PAD_SQUARE 0x8000u

static uint32_t s_bHeld, s_bPressed;
static Near s_bNear[64];

/* ---- small things ---- */
static void b_say(bool ok)
{
	hook_sound(ok ? 0x45021b6f : 0xc9206cac);
}
static void b_off(int32_t* value)
{
	*value = 0;
	++g_rev;
}
static bool b_ask(uintptr_t h, Entity e)
{
	return ped2(h, e) & 1;
}
static void b_set_alpha(Entity e, int32_t level)
{
	if (level) x_call4(X_SET_ALPHA, e, (uint32_t)(255 - level * 64), 0);
	else ped2(X_RESET_ALPHA, e);
}
static void b_alpha_car(Entity e, bool on)
{
	b_set_alpha(e, on ? b_carAlpha : 0);
}
static void b_proof_fire(Entity e, bool on)
{
	uint32_t proofs = (uint32_t)ped2(PN_GET_PROOFS, e);
	nat4(PN_SET_PROOFS, e.slot[0], e.slot[1], on ? proofs | 2u : proofs & ~2u, 0);
}
static void b_burn(Entity e)
{
	uint64_t args[5] = {e.slot[0], e.slot[1], nat_float(1.0f), 0, 0};
	nat_call(BN_START_ENTITY_FIRE, args, 5);
}
static void b_light(const float* at, int r, int g, int b, float range, float power)
{
	uint64_t args[7] = {pair_xy(at[0], at[1]), nat_float(at[2]), (uint32_t)r, (uint32_t)g, (uint32_t)b,
	                    nat_float(range), nat_float(power)};
	nat_call(BN_DRAW_LIGHT_WITH_RANGE, args, 7);
}
static void b_rgb(int colour, int* c) /* 1 white .. 5 pink, 6 all in turn */
{
	static const uint8_t kRgb[5][3] = {{255, 255, 255}, {255, 30, 30}, {40, 255, 60}, {40, 90, 255}, {255, 60, 200}};
	if (colour >= 1 && colour <= 5)
		for (int i = 0; i < 3; ++i) c[i] = kRgb[colour - 1][i];
	else
		for (int i = 0; i < 3; ++i) c[i] = (int)(127.0f + 127.0f * fun_sin((float)(s_fnNow % 3000u) / 3000.0f + (float)i / 3.0f));
}
/* A bullet from one point to another, fired by the player with what is in the hand. */
static void b_bullet(const float* from, const float* to, uint32_t weapon, int damage)
{
	uint64_t args[12] = {pair_xy(from[0], from[1]), nat_float(from[2]), pair_xy(to[0], to[1]), nat_float(to[2]),
	                     (uint32_t)damage, 1, weapon, s_fnMe.slot[0], s_fnMe.slot[1], 1, 0, nat_float(-1.0f)};
	nat_call(BN_SHOOT_SINGLE_BULLET_BETWEEN_COORDS, args, 12);
}
static uint32_t b_weapon(void)
{
	static uint32_t hash;
	hash = 0;
	uint64_t args[5] = {s_fnMe.slot[0], s_fnMe.slot[1], (uintptr_t)&hash, 0, 0};
	nat_call(BN_GET_CURRENT_PED_WEAPON, args, 5);
	return hash == 0xa2719263u /* fists */ ? 0 : hash;
}
static void b_explode(const float* at, int size)
{
	blast(at, (float)size, 1.0f);
}
static void b_engine(Entity car, float health)
{
	x_call3(BN_SET_VEHICLE_ENGINE_HEALTH, car, nat_float(health));
}
static void b_tyres(Entity car)
{
	for (int w = 0; w < 6; ++w) {
		uint64_t args[5] = {car.slot[0], car.slot[1], (uint32_t)w, 1, nat_float(1000.0f)};
		nat_call(BN_SET_VEHICLE_TYRE_BURST, args, 5);
	}
}
static void b_lights_apply(Entity car, int32_t v) { x_call3(BN_SET_VEHICLE_LIGHTS, car, (uint32_t)v); }
static void b_siren_apply(Entity car, bool on) { x_call3(BN_SET_SIREN_WITH_NO_DRIVER, car, on); }
static void b_gravity(Entity car, float g) { x_call3(BN_SET_VEHICLE_GRAVITY, car, nat_float(g)); }
static void b_seat(Entity ped, Entity car, int seat)
{
	uint64_t args[5] = {ped.slot[0], ped.slot[1], car.slot[0], car.slot[1], (uint32_t)seat};
	nat_call(BN_SET_PED_INTO_VEHICLE, args, 5);
}
static void b_push_entity(Entity e, float x, float y, float z)
{
	fun_wake(e);
	self_velocity(e, x, y, z);
}

/* The nearest street cars or people, closest first is not needed: the first inside the range. */
static int b_around(float range, int kinds)
{
	return fun_near(s_fnAt, range, kinds, s_bNear, 64);
}
static int b_closest(float range, int kinds)
{
	int n = b_around(range, kinds), best = -1;
	float far = range * range;
	for (int i = 0; i < n; ++i) {
		float gap = ped_gap2(s_bNear[i].object, s_fnMine);
		if (gap < far) {
			far = gap;
			best = i;
		}
	}
	return best;
}

static void b_pain(Entity e, bool on) { x_call3(BN_DISABLE_PED_PAIN_AUDIO, e, on); }
static void b_belt(Entity e, bool on)
{
	x_call3(PN_KNOCKED_OFF, e, on ? 1 : 0);
	x_call3(X_PULLED_OUT, e, !on);
}
static void b_incog(Entity e, bool on)
{
	x_call3(PN_POLICE_IGNORE, e, on);
	x_call3(PN(0x6addbd0), e, on); /* everyone ignores the player */
	if (on) ped2(PN_CLEAR_WANTED, e);
}

/* ---- particles that follow something ---- */
static uint32_t b_fx_id(int32_t choice) /* 1.. of the FX words */
{
	return choice >= 1 && choice <= 16 ? kParticles[choice - 1].hash : 0;
}
static bool s_bFxOk;
static struct BFx {
	Emit e;
	uint32_t what;
} s_bBody, s_bAim, s_bOnCar, s_bTrail[4], s_bPipe[2], s_bMuzzle, s_bImpact;
static void b_fx(struct BFx* f, uint32_t what, float x, float y, float z, float scale)
{
	if (f->what != what) {
		fx_off(&f->e, 1);
		f->what = what;
	}
	if (what) {
		s_fnFx = s_bFxOk;
		fx_at(&f->e, what, x, y, z, scale);
	}
}
static void b_fx_tick(Entity car)
{
	static Entity aimed;
	static uint32_t look;
	bool driving = veh_valid(car);
	s_bFxOk = false;
	if ((b_fxBody | b_fxTrail | b_fxExhaust | b_fxCar | b_fxAimed | b_fxImpact | b_fxMuzzle | b_flame) && pt_script()) {
		s_bFxOk = nat1(PT_LOADED, PT_CORE) & 1;
		if (!s_bFxOk) nat1(PT_REQUEST, PT_CORE);
	}
	float k = (float)b_fxScale * 0.125f;
	b_fx(&s_bBody, b_fx_id(b_fxBody), s_fnAt[0], s_fnAt[1], s_fnAt[2], k);

	float f[3] = {0, 1, 0};
	Entity last = driving ? car : s_fnLast;
	intptr_t body = veh_resolve(&last);
	float at[3] = {0, 0, 0};
	if (body) {
		ped_world(body, at);
		const float* m = (const float*)(body + 0x50);
		float l = flat(m[0], m[1]);
		if (l > 0.05f) f[0] = m[0] / l, f[1] = m[1] / l;
	}
	b_fx(&s_bOnCar, body ? b_fx_id(b_fxCar) : 0, at[0], at[1], at[2] + 0.6f, k);
	for (int i = 0; i < 4; ++i) {
		float along = i < 2 ? 1.5f : -1.5f, side = i & 1 ? 0.9f : -0.9f;
		b_fx(&s_bTrail[i], driving ? b_fx_id(b_fxTrail) : 0, at[0] + f[0] * along + f[1] * side,
		     at[1] + f[1] * along - f[0] * side, at[2] - 0.5f, k * 0.5f);
	}
	for (int i = 0; i < 2; ++i) {
		float side = i ? 0.5f : -0.5f;
		b_fx(&s_bPipe[i], driving ? b_fx_id(b_fxExhaust) : 0, at[0] - f[0] * 2.4f + f[1] * side,
		     at[1] - f[1] * 2.4f - f[0] * side, at[2] - 0.2f, (float)b_fxExhaustSize * 0.1f);
	}

	if (b_fxAimed) {
		if (fun_due(&look, 500) && !veh_resolve(&aimed)) aimed = fun_target();
	} else
		aimed = (Entity){{0, 0}};
	float p[3] = {0, 0, 0};
	intptr_t it = veh_resolve(&aimed);
	if (it) ped_world(it, p);
	b_fx(&s_bAim, it ? b_fx_id(b_fxAimed) : 0, p[0], p[1], p[2], k);

	/* at the muzzle and at what is hit */
	float eye[3], ahead[3], hit[3];
	bool camera = fun_camera(eye, ahead);
	bool firing = (b_fxMuzzle || b_fxImpact) && b_ask(FN_SHOOTING, s_fnMe);
	static uint32_t flashUntil, impactUntil;
	static float impact[3];
	if (firing) {
		flashUntil = s_fnNow + 250;
		if (b_fxImpact && x_aim(hit, 0, ahead)) {
			memcpy(impact, hit, 12);
			impactUntil = s_fnNow + 700;
		}
	}
	float muzzle[3] = {s_fnAt[0] + ahead[0], s_fnAt[1] + ahead[1], s_fnAt[2] + 0.4f + ahead[2]};
	bool flame = b_flame && g_rdR2 && !driving && camera && b_weapon();
	if (flame) {
		static uint32_t burn;
		b_fx(&s_bMuzzle, kParticles[1].hash, muzzle[0] + ahead[0] * 2.0f, muzzle[1] + ahead[1] * 2.0f, muzzle[2] + ahead[2] * 2.0f, 2.0f);
		if (fun_due(&burn, 300)) {
			Entity e = {{0, 0}};
			if (x_aim(hit, &e, ahead) && veh_resolve(&e) && !fun_mine(e) &&
			    length3(hit[0] - s_fnAt[0], hit[1] - s_fnAt[1], hit[2] - s_fnAt[2]) < 15.0f)
				b_burn(e);
		}
	} else
		b_fx(&s_bMuzzle, b_fxMuzzle && (int32_t)(flashUntil - s_fnNow) > 0 ? kParticles[3].hash : 0, muzzle[0], muzzle[1], muzzle[2], 0.6f);
	b_fx(&s_bImpact, (int32_t)(impactUntil - s_fnNow) > 0 ? b_fx_id(b_fxImpact) : 0, impact[0], impact[1], impact[2], 0.7f);
}

/* ---- buttons ---- */
static void batch_button(int what, Entity car)
{
	float at[3] = {s_fnAt[0], s_fnAt[1], s_fnAt[2]}, ahead[3] = {0, 1, 0}, eye[3], hit[3];
	bool driving = veh_valid(car), ok = true;
	Entity last = driving ? car : s_fnLast;
	bool had = veh_resolve(&last);
	switch (what) {
	case B_smash: {
		int n = b_around(20.0f, 3);
		for (int i = 0; i < n; ++i) push_away(&s_bNear[i], s_fnAt, 20.0f, 2.0f, 16.0f);
		break;
	}
	case B_psychoThrow: {
		ok = fun_camera(eye, ahead);
		int n = b_around(25.0f, 2);
		for (int i = 0; ok && i < n; ++i)
			b_push_entity(s_bNear[i].e, ahead[0] * 60.0f, ahead[1] * 60.0f, ahead[2] * 60.0f + 5.0f);
		break;
	}
	case B_clearBlood: ped2(PN_CLEAN_BLOOD, s_fnMe); break;
	case B_torpedo:
		ok = !driving && fun_camera(eye, ahead);
		if (ok) {
			float v = (float)b_torpedoPower;
			self_velocity(s_fnMe, ahead[0] * v, ahead[1] * v, ahead[2] * v + 4.0f);
		}
		break;
	case B_trackers: {
		int n = b_around(60.0f, 2);
		for (int i = 0; i < n; ++i) {
			intptr_t entity = veh_resolve(&s_bNear[i].e);
			if (!entity) continue;
			intptr_t data = ((intptr_t (*)(uint32_t))(uintptr_t)GAME_VEHICLE_DATA_LOOKUP)(*(uint32_t*)(entity + 0x9c));
			if (!data) continue;
			uint32_t count = *(uint32_t*)(data + 0x304);
			uint8_t** items = *(uint8_t***)(data + 0x308);
			for (uint32_t k = 0; items && count < 1024 && k < count; ++k) {
				uint8_t* category = items[k] ? *(uint8_t**)(items[k] + 0x10) : 0;
				if (!category || *(uint32_t*)(category + 0xc) != TRACKER_CATEGORY) continue;
				veh_native_token(NATIVE_0xBAF45734DD937C4E, s_bNear[i].e, *(uint32_t*)(items[k] + 0x1c));
				break;
			}
		}
		break;
	}
	case B_nextSeat: {
		ok = driving;
		if (!ok) break;
		static int seat = -1;
		for (int k = 0; k < 5; ++k) {
			seat = seat >= 2 ? -1 : seat + 1;
			uint64_t args[5] = {car.slot[0], car.slot[1], (uint32_t)seat, 0, 0};
			if (nat_call(GN_SEAT_FREE, args, 3) & 1) break;
		}
		b_seat(s_fnMe, car, seat);
		break;
	}
	case B_lastCome:
		ok = had && !driving && fun_camera(eye, ahead);
		if (ok) {
			float l = flat(ahead[0], ahead[1]);
			if (l > 0.05f) x_move(last, at[0] + ahead[0] / l * 5.0f, at[1] + ahead[1] / l * 5.0f, at[2] + 0.5f);
		}
		break;
	case B_lastClone:
		ok = had;
		if (ok) {
			uint64_t model = car_model(veh_resolve(&last));
			ok = model != 0;
			if (ok) *(volatile uint64_t*)&g_vsReq = model;
		}
		break;
	case B_killEngine: ok = had; if (ok) b_engine(last, -4000.0f); break;
	case B_emptyFuel: ok = had; if (ok) x_call3(BN_SET_PETROL_LEVEL_FRACTION, last, nat_float(0.0f)); break;
	case B_burstTyres: ok = had; if (ok) b_tyres(last); break;
	case B_wreck: ok = had; if (ok) x_call3(BN_SET_VEHICLE_BODY_HEALTH, last, nat_float(0.0f)); break;
	case B_repair: ok = had; if (ok) ped2(BN_SET_VEHICLE_FIXED, last); break;
	case B_fixEngine:
		ok = had;
		if (ok) {
			b_engine(last, 1000.0f);
			x_call3(BN_SET_VEHICLE_PETROL_TANK_HEALTH, last, nat_float(1000.0f));
		}
		break;
	case B_parachute:
		ok = weapon_add(s_fnMe, 0xfbab5776u /* gadget_parachute */, 0, 0xbc9403c8u, 0);
		break;
	case B_refill: {
		uint32_t gun = b_weapon();
		ok = gun != 0;
		if (ok) {
			weapon_refill(s_fnMe, gun);
			x_call3(BN_REFILL_AMMO_IN_CURRENT_PED_WEAPON, s_fnMe, 1);
		}
		break;
	}
	case B_clearArea: {
		float range = (float)b_clearRange;
		int n = fun_near(s_fnAt, range, (b_clearPeds | b_clearAnimals ? 1 : 0) | (b_clearCars ? 2 : 0), s_bNear, 64);
		for (int i = 0; i < n; ++i) {
			if (*(uint8_t*)(s_bNear[i].object + 0x30) == 3) {
				if (b_ask(BN_IS_PED_HUMAN, s_bNear[i].e) ? b_clearPeds : b_clearAnimals) guard_delete(s_bNear[i].e);
			}
			else ((void (*)(intptr_t))(uintptr_t)GAME_ENTITY_DELETE)(s_bNear[i].object);
		}
		ok = n > 0;
		break;
	}
	case B_armPeds: {
		int n = b_around(30.0f, 1);
		for (int i = 0; i < n; ++i) {
			int gun = (int)(fun_dice() % 20u);
			if (weapon_give(s_bNear[i].e, gun)) guard_wield(s_bNear[i].e, kWeapons[gun].hash);
		}
		ok = n > 0;
		break;
	}
	case B_nuke:
		ok = auto_waypoint(hit);
		if (ok) {
			hit[2] = fun_ground(hit[0], hit[1], s_fnAt[2], 300.0f);
			b_explode(hit, 20);
			for (int i = 0; i < 8; ++i) {
				float p[3] = {hit[0] + fun_cos((float)i / 8.0f) * 15.0f, hit[1] + fun_sin((float)i / 8.0f) * 15.0f, hit[2]};
				b_explode(p, 12);
			}
		}
		break;
	case B_orbital:
		ok = x_aim(hit, 0, ahead);
		if (ok) {
			int size = b_orbitalSize == 0 ? 3 : b_orbitalSize == 1 ? 8 : 16;
			b_explode(hit, size);
			x_strike(hit);
			for (int i = 0; b_orbitalSize == 2 && i < 6; ++i) {
				float p[3] = {hit[0] + fun_cos((float)i / 6.0f) * 10.0f, hit[1] + fun_sin((float)i / 6.0f) * 10.0f, hit[2]};
				b_explode(p, 8);
			}
		}
		break;
	case B_guardKill:
		for (int i = 0; i < GUARDS; ++i)
			if (veh_valid(s_guard[i].ped) && veh_resolve(&s_guard[i].ped)) x_kill(s_guard[i].ped);
		break;
	case B_revive: {
		static Near all[64];
		int n = near_list(GAME_PED_POOL, 3, s_fnMine, 8.0f, all, 64);
		ok = false;
		for (int i = 0; i < n; ++i)
			if (ped_dead(all[i].object)) {
				ped2(BN_RESURRECT_PED, all[i].e);
				ped2(GN_CLEAR_TASKS_NOW, all[i].e);
				ok = true;
				break;
			}
		break;
	}
	case B_trailer: {
		ok = driving;
		if (!ok) break;
		static Near all[32];
		int n = near_list(GAME_VEHICLE_POOL, 2, s_fnMine, 20.0f, all, 32);
		ok = false;
		for (int i = 0; i < n; ++i) {
			if (same_ped(all[i].e, car)) continue;
			uint64_t args[5] = {car.slot[0], car.slot[1], all[i].e.slot[0], all[i].e.slot[1], 0};
			nat_call(BN_ATTACH_VEHICLE_TO_TRAILER, args, 5);
			ok = true; /* the game takes only a trailer */
		}
		break;
	}
	case B_fxClear:
		b_off(&b_fxBody);
		b_fxTrail = b_fxExhaust = b_fxAimed = b_fxCar = b_fxImpact = 0;
		break;
	case B_loadSave:
	case B_loadBack: {
		static uint64_t had_[2];
		static bool saved;
		if (what == B_loadSave) {
			had_[0] = had_[1] = 0;
			for (int i = 0; i < 111; ++i)
				if (weapon_owned(s_fnMe, kWeapons[i].hash)) had_[i >> 6] |= UINT64_C(1) << (i & 63);
			saved = true;
		} else {
			ok = saved;
			for (int i = 0; saved && i < 111; ++i)
				if ((had_[i >> 6] >> (i & 63) & 1) && !weapon_owned(s_fnMe, kWeapons[i].hash)) weapon_give(s_fnMe, i);
		}
		break;
	}
	case B_nextGun: {
		static int gun;
		ok = false;
		for (int k = 0; k < 111; ++k) {
			gun = (gun + 1) % 111;
			if (!weapon_owned(s_fnMe, kWeapons[gun].hash)) continue;
			guard_wield(s_fnMe, kWeapons[gun].hash);
			ok = true;
			break;
		}
		break;
	}
	default: return;
	}
	b_say(ok);
}

/* ---- the player ---- */
static void b_self_tick(Entity me, Entity car, bool air, bool jumping)
{
	bool driving = veh_valid(car), on_foot = !driving;
	static uint32_t clean, psy, swim;
	if (b_ghostRider && driving) b_proof_fire(car, true);
	static XHeld god, fire;
	static bool wasJumping, flip;
	static int jumps;

	/* god mode and hulk use the switches that are there for it */
	static int32_t godWas;
	int32_t wantGod = b_god || b_hulk;
	if (wantGod || godWas) x_hold(&god, wantGod, me, x_safe, fun_due(&clean, 500));
	godWas = wantGod;
	static uint32_t again;
	bool tick = fun_due(&again, 700);
	x_hold(&fire, b_fireProof, me, b_proof_fire, tick);
	static XHeld skull;
	x_hold(&skull, b_ghostRider, me, b_proof_fire, tick);
	if (b_ghostRider && tick) b_burn(veh_valid(car) ? car : me), b_burn(me);
	if (b_autoClean && tick) {
		ped2(PN_CLEAN_BLOOD, me);
		ped2(PN_CLEAN_DECALS, me);
	}
	static XHeld pain, belt, hidden;
	x_hold(&pain, b_mutePain, me, b_pain, tick);
	x_hold(&belt, b_seatbelt, me, b_belt, tick);
	x_hold(&hidden, b_incognito, me, b_incog, tick);

	if (on_foot) {
		if (!air) jumps = 0;
		/* a second, third.. jump */
		if (b_multiJump && air && (s_bPressed & PAD_SQUARE) && (b_multiJump == 3 || jumps < b_multiJump)) {
			float v[3];
			x_velocity(me, v);
			self_velocity(me, v[0], v[1], 7.5f);
			++jumps;
		}
		float at[3], f[3];
		bool look = fun_camera(at, f);
		float fl = look ? flat(f[0], f[1]) : 0.0f;
		if (b_airDash && air && look && fl > 0.05f && (s_bPressed & PAD_SQUARE))
			self_velocity(me, f[0] / fl * (float)b_dashPower, f[1] / fl * (float)b_dashPower, 2.0f);
		if (b_glide && air && look && fl > 0.05f) {
			float v[3];
			x_velocity(me, v);
			if (v[2] < -3.0f) self_velocity(me, f[0] / fl * 16.0f, f[1] / fl * 16.0f, -3.0f);
		}
		if (b_flips && jumping && !wasJumping) flip = true;
		if (flip) {
			float spin = 7.0f;
			float x = b_flips == 1 ? -spin : b_flips == 2 ? spin : 0.0f, y = b_flips == 3 ? spin : 0.0f;
			nat4(PN(0x6a86420), me.slot[0], me.slot[1], pair_xy(x, y), nat_float(0.0f));
			if (!air && !jumping) flip = false;
		}
		wasJumping = jumping;

		bool fly = b_superman;
		if (fly && look) {
			float x = (float)((int)(g_padStick & 255) - 128) / 128.0f, y = (float)((int)(g_padStick >> 8 & 255) - 128) / 128.0f;
			float up = (s_bHeld & PAD_R1 ? 1.0f : 0.0f) - (s_bHeld & PAD_L1 ? 1.0f : 0.0f);
			float speed = s_bHeld & PAD_L3 ? 70.0f : 22.0f;
			if (length3(x, y, 0) < 0.2f) x = y = 0;
			if (air || up > 0) /* on the ground until R1 */
				self_velocity(me, (f[0] * -y + (fl > 0.05f ? f[1] / fl : 0) * x) * speed,
				              (f[1] * -y - (fl > 0.05f ? f[0] / fl : 0) * x) * speed, (f[2] * -y + up) * speed + 0.3f);
		}
		if (b_swim && b_ask(BN_IS_ENTITY_IN_WATER, me) && fl > 0.05f && fun_due(&swim, 30)) {
			float y = (float)((int)(g_padStick >> 8 & 255) - 128) / 128.0f, k = b_swim == 1 ? 8.0f : 16.0f, v[3];
			x_velocity(me, v);
			if (y < -0.3f) self_velocity(me, f[0] / fl * k, f[1] / fl * k, v[2]);
		}
	}

	/* hulk: a high jump and a punch that throws people */
	if (b_hulk && on_foot && jumping && !wasJumping) self_velocity(me, 0, 0, 14.0f);

	if (b_aura) {
		int c[3];
		float at[3] = {s_fnAt[0], s_fnAt[1], s_fnAt[2] + 0.4f};
		b_rgb(b_aura, c);
		b_light(at, c[0], c[1], c[2], (float)b_auraRange, 6.0f);
	}
	if (b_psycho && fun_due(&psy, 60)) {
		int n = b_around(25.0f, 2);
		float turn = (float)(s_fnNow % 6000u) / 6000.0f;
		for (int i = 0; i < n && i < 8; ++i) {
			float a = turn + (float)i / 8.0f, p[3];
			float to[3] = {s_fnAt[0] + fun_cos(a) * 7.0f, s_fnAt[1] + fun_sin(a) * 7.0f, s_fnAt[2] + 4.0f};
			ped_world(s_bNear[i].object, p);
			b_push_entity(s_bNear[i].e, (to[0] - p[0]) * 2.0f, (to[1] - p[1]) * 2.0f, (to[2] - p[2]) * 2.0f);
		}
	}
}

/* ---- the car ---- */
static void b_car_tick(Entity me, Entity car)
{
	bool driving = veh_valid(car);
	static XHeld siren, alpha;
	static uint32_t slow, fire, guns, bounce, field, hydra, magnet;
	static int32_t lightsWas, indWas, gravityWas, capWas, crumpleWas;
	static Entity lastCap;
	bool again = fun_due(&slow, 500);

	x_hold(&siren, b_siren, car, b_siren_apply, again);
	x_hold(&alpha, b_carAlpha, car, b_alpha_car, again);
	if (b_alarm && driving && again) x_call3(BN_START_VEHICLE_ALARM, car, 0);
	if (driving && (b_lights || lightsWas) && (again || b_lights != lightsWas)) {
		b_lights_apply(car, b_lights == 1 ? 1 : b_lights == 2 ? 2 : 0);
	}
	lightsWas = b_lights;
	if (driving && (b_indicators || indWas) && (again || b_indicators != indWas)) {
		x_call4(X_INDICATOR, car, 1, b_indicators == 1 || b_indicators == 3);
		x_call4(X_INDICATOR, car, 0, b_indicators == 2 || b_indicators == 3);
	}
	indWas = b_indicators;
	if (b_crumpleAll && again) {
		int n = b_around(40.0f, 2);
		float k = b_crumple == 1 ? 2.0f : b_crumple == 2 ? 5.0f : b_crumple == 3 ? 10.0f : 3.0f;
		for (int i = 0; i < n; ++i) x_call3(BN_SET_VEHICLE_DEFORMATION_SCALE, s_bNear[i].e, nat_float(k));
	}
	if (driving && b_neon) {
		int c[3];
		float at[3] = {s_fnAt[0], s_fnAt[1], s_fnAt[2] - 0.4f};
		b_rgb(b_neon, c);
		b_light(at, c[0], c[1], c[2], 4.0f, 12.0f);
	}
	if (!driving) {
		capWas = 0;
		return;
	}
	(void)me;
	float speed = x_speed(car), v[3];

	if ((b_crumple || crumpleWas) && again)
		x_call3(BN_SET_VEHICLE_DEFORMATION_SCALE, car,
		        nat_float(b_crumple == 1 ? 2.0f : b_crumple == 2 ? 5.0f : b_crumple == 3 ? 10.0f : 1.0f));
	crumpleWas = b_crumple;
	if (b_carGravity || gravityWas) {
		static const float kG[5] = {9.8f, 5.0f, 1.8f, 0.05f, 20.0f};
		if (again || b_carGravity != gravityWas) b_gravity(car, kG[(uint32_t)b_carGravity < 5 ? b_carGravity : 0]);
		gravityWas = b_carGravity;
	}
	if (b_noCap && (!capWas || !same_ped(lastCap, car))) {
		x_call3(BN_MODIFY_VEHICLE_TOP_SPEED, car, nat_float(80.0f));
		lastCap = car;
		capWas = 1;
	} else if (!b_noCap && capWas) {
		x_call3(BN_MODIFY_VEHICLE_TOP_SPEED, lastCap, nat_float(0.0f));
		capWas = 0;
	}
	if (b_carFire && fun_due(&fire, 1500)) b_burn(car);

	float at[3], f[3];
	bool look = fun_camera(at, f);
	float lx = (float)((int)(g_padStick & 255) - 128) / 128.0f, ly = (float)((int)(g_padStick >> 8 & 255) - 128) / 128.0f;
	if (b_flyCar && look) {
		float want = (float)b_flySpeed / 3.6f, k = g_rdR2 ? 1.0f : g_dvL2 ? -0.4f : 0.0f;
		float up = (s_bHeld & PAD_R1 ? 12.0f : 0.0f) - (s_bHeld & PAD_L1 ? 12.0f : 0.0f);
		self_velocity(car, f[0] * want * k, f[1] * want * k, f[2] * want * k + up + 0.35f);
		if (k != 0.0f) entity_rotation(car, 0, heading_of(f[0], f[1]));
	} else {
		x_velocity(car, v);
		bool down = !b_ask(X_IN_AIR, car);
		if (b_onWater && b_ask(BN_IS_ENTITY_IN_WATER, car)) self_velocity(car, v[0], v[1], 3.0f);
		if (b_inAir && !down) { /* holds its height; R1 up, L1 down */
			float up = (s_bHeld & PAD_R1 ? 8.0f : 0.0f) - (s_bHeld & PAD_L1 ? 8.0f : 0.0f);
			float want = g_rdR2 ? speed + 0.4f : g_dvL2 ? speed - 0.6f : speed;
			float l = look ? flat(f[0], f[1]) : 0.0f;
			want = clampf(want, 0.0f, 60.0f);
			if (l > 0.05f) {
				self_velocity(car, f[0] / l * want, f[1] / l * want, up + 0.3f);
				entity_rotation(car, 0, heading_of(f[0], f[1]));
			}
		}
		if (b_stick && speed > 8.0f) self_velocity(car, v[0], v[1], v[2] - 0.6f);
		if (b_spin && down) nat4(PN(0x6a86420), car.slot[0], car.slot[1], pair_xy(0, 0), nat_float(8.0f));
		if (b_hydraulics && (s_bHeld & PAD_L1) && down && length3(lx, ly, 0) > 0.4f && fun_due(&hydra, 350))
			self_velocity(car, v[0], v[1], 3.5f);
	}

	static bool slowed;
	bool jump = b_slowJumps && speed > 10.0f && b_ask(X_IN_AIR, car);
	if (jump != slowed) {
		nat1(ON_TIME_SCALE, nat_float(jump ? 0.35f : 1.0f));
		slowed = jump;
	}

	static float held; /* cruise control, m/s */
	if (b_cruise) {
		if (held <= 0.0f) held = b_cruiseSpeed ? (float)b_cruiseSpeed / 3.6f : speed;
		if (g_dvL2 || (s_bHeld & PAD_CROSS)) {
			b_off(&b_cruise);
			held = 0.0f;
		} else if (held > 3.0f && speed < held)
			x_call4(X_FORWARD_SPEED, car, nat_float(speed + 0.6f > held ? held : speed + 0.6f), 0);
	} else
		held = 0.0f;

	if (b_carField && fun_due(&field, 60)) {
		int n = b_around(9.0f, 2);
		for (int i = 0; i < n; ++i)
			if (!same_ped(s_bNear[i].e, car)) push_away(&s_bNear[i], s_fnAt, 9.0f, 14.0f, 1.0f);
	}
	if (b_pinball && fun_due(&bounce, 150)) {
		int n = b_around(7.0f, 2);
		for (int i = 0; i < n; ++i) push_away(&s_bNear[i], s_fnAt, 7.0f, 30.0f, 6.0f);
	}
	if (b_magnet && fun_due(&magnet, 120)) {
		int n = b_around(30.0f, 2);
		for (int i = 0; i < n; ++i) {
			float p[3];
			ped_world(s_bNear[i].object, p);
			float x = s_fnAt[0] - p[0], y = s_fnAt[1] - p[1], z = s_fnAt[2] - p[2], l = length3(x, y, z);
			if (l > 6.0f) b_push_entity(s_bNear[i].e, x / l * 10.0f, y / l * 10.0f, z / l * 10.0f + 1.0f);
		}
	}
	if (b_crashBomb) {
		int n = b_around(8.0f, 2);
		for (int i = 0; i < n; ++i) {
			uint64_t args[4] = {car.slot[0], car.slot[1], s_bNear[i].e.slot[0], s_bNear[i].e.slot[1]};
			if (nat_call(BN_IS_ENTITY_TOUCHING_ENTITY, args, 4) & 1) x_boom_car(s_bNear[i].e);
		}
	}
	if (b_carry) {
		static Entity load;
		static uint32_t find;
		if (!veh_resolve(&load) && fun_due(&find, 500)) {
			int n = b_around(12.0f, 2), i = 0;
			while (i < n && same_ped(s_bNear[i].e, car)) ++i;
			load = i < n ? s_bNear[i].e : (Entity){{0, 0}};
		}
		if (veh_resolve(&load) && !same_ped(load, car)) {
			x_move(load, s_fnAt[0], s_fnAt[1], s_fnAt[2] + 2.4f);
			x_velocity(car, v);
			self_velocity(load, v[0], v[1], v[2]);
		}
	}
	if (b_carGuns && look && (s_bHeld & PAD_R3) && fun_due(&guns, b_carGuns == 1 ? 350 : 90)) {
		float from[3], to[3], hit[3];
		float fl = flat(f[0], f[1]);
		if (fl > 0.05f) {
			from[0] = s_fnAt[0] + f[0] / fl * 3.5f;
			from[1] = s_fnAt[1] + f[1] / fl * 3.5f;
			from[2] = s_fnAt[2] + 0.4f;
			for (int i = 0; i < 3; ++i) to[i] = from[i] + f[i] * 150.0f;
			if (b_carGuns == 1) {
				Entity e;
				if (fun_ray(from, to, -1, hit, &e)) b_explode(hit, 2);
			} else
				b_bullet(from, to, 0x1b06d571u /* weapon_pistol */, 60);
		}
	}
}

/* ---- weapons ---- */
static bool b_target(Entity e, const float* eye, const float* ahead, float* best, float* head)
{
	intptr_t body = veh_resolve(&e);
	if (!body || ped_dead(body) || fun_mine(e)) return false;
	bool human = b_ask(BN_IS_PED_HUMAN, e);
	if (!human && !b_aimAnimals) return false;
	if (!b_aimCops && human && b_ask(BN_IS_PED_A_COP, e)) return false;
	Entity in = veh_current(e);
	if (!b_aimSeated && veh_valid(in)) return false;
	float p[3];
	ped_world(body, p);
	p[2] += b_aimAt ? 0.15f : 0.65f;
	float x = p[0] - eye[0], y = p[1] - eye[1], z = p[2] - eye[2], l = length3(x, y, z);
	if (l < 0.5f || l > (float)b_aimRange) return false;
	float c = (x * ahead[0] + y * ahead[1] + z * ahead[2]) / l;
	if (c <= *best) return false;
	*best = c;
	memcpy(head, p, 12);
	return true;
}
static void b_weapon_tick(Entity me, Entity car)
{
	bool driving = veh_valid(car);
	static uint32_t shot, rapid, punch, trig;
	static bool aimed, hidden;
	bool firing = b_ask(FN_SHOOTING, me);
	uint32_t gun = b_weapon();
	float eye[3], ahead[3], hit[3];

	if (b_ghostGun || hidden) {
		static uint32_t again;
		if (fun_due(&again, 300) || !b_ghostGun) {
			uint64_t args[5] = {me.slot[0], me.slot[1], !b_ghostGun, 0, 0};
			nat_call(BN_SET_PED_CURRENT_WEAPON_VISIBLE, args, 5);
		}
		hidden = b_ghostGun;
	}
	bool slowAim = b_slowAim && g_dvL2 && gun && !driving;
	if (slowAim != aimed) {
		nat1(ON_TIME_SCALE, nat_float(!slowAim ? 1.0f : b_slowAim == 1 ? 0.5f : 0.25f));
		aimed = slowAim;
	}

	/* one hit, a hard or an explosive punch: whoever is being hit */
	if (!gun && !driving && (b_superPunch | b_boomPunch | b_oneHit | b_hulk) && fun_due(&punch, 350)) {
		uint64_t args[4] = {me.slot[0], me.slot[1], UINT64_MAX, 0};
		if (nat_call(BN_IS_PED_PERFORMING_MELEE_ACTION, args, 4) & 1) {
			int i = b_closest(3.5f, 1);
			if (i >= 0) {
				float p[3];
				ped_world(s_bNear[i].object, p);
				if (b_superPunch || b_hulk) {
					float k = (float)b_punchPower * 0.5f;
					float x = p[0] - s_fnAt[0], y = p[1] - s_fnAt[1], l = flat(x, y);
					x_call3(PN_CAN_RAGDOLL, s_bNear[i].e, 1);
					if (l > 0.1f) self_velocity(s_bNear[i].e, x / l * k, y / l * k, k * 0.35f);
				}
				if (b_oneHit) x_kill(s_bNear[i].e);
				if (b_boomPunch) b_explode(p, 1);
			}
		}
	}

	if (!gun) return;
	if (!fun_camera(eye, ahead)) return;
	float muzzle[3];
	float skip = length3(s_fnAt[0] - eye[0], s_fnAt[1] - eye[1], s_fnAt[2] - eye[2]) + 1.0f;
	for (int i = 0; i < 3; ++i) muzzle[i] = eye[i] + ahead[i] * skip;

	if (b_laser && g_dvL2 && x_aim(hit, 0, ahead)) {
		int c[3];
		b_rgb(b_laserColour + 1, c);
		b_light(hit, c[0], c[1], c[2], 0.35f, 30.0f);
	}
	if (b_rapid && g_rdR2 && !driving && fun_due(&rapid, 70) && x_aim(hit, 0, ahead)) b_bullet(muzzle, hit, gun, 30);
	if (b_trigger && g_dvL2 && !g_rdR2 && fun_due(&trig, 220)) {
		Entity e = {{0, 0}};
		if (x_aim(hit, &e, ahead)) {
			intptr_t body = veh_resolve(&e);
			if (body && *(uint8_t*)(body + 0x30) == 3 && !fun_mine(e) && !ped_dead(body)) b_bullet(muzzle, hit, gun, 50);
		}
	}
	if (!firing || !fun_due(&shot, 120)) return;

	if (b_silent) {
		static const float kCone[4] = {0.995f, 0.98f, 0.94f, 0.5f};
		float best = kCone[(uint32_t)b_aimCone < 4 ? b_aimCone : 1], head[3];
		bool found = false;
		int n = near_list(GAME_PED_POOL, 3, s_fnMine, (float)b_aimRange, s_bNear, 64);
		for (int i = 0; i < n; ++i) found |= b_target(s_bNear[i].e, eye, ahead, &best, head);
		if (found) {
			float from[3] = {head[0] - ahead[0] * 1.5f, head[1] - ahead[1] * 1.5f, head[2] - ahead[2] * 1.5f + 0.1f};
			b_bullet(from, head, gun, 200);
		}
	}
	if (b_balls && !driving) { /* the people or cars around are thrown where the shot goes */
		int n = b_around(25.0f, b_balls == 1 ? 1 : 2);
		if (n) {
			Near* one = &s_bNear[fun_dice() % (uint32_t)n];
			x_move(one->e, muzzle[0] + ahead[0] * 3.0f, muzzle[1] + ahead[1] * 3.0f, muzzle[2] + ahead[2] * 3.0f);
			b_push_entity(one->e, ahead[0] * 55.0f, ahead[1] * 55.0f, ahead[2] * 55.0f + 2.0f);
		}
	}
	if (!(b_tenfold | b_airstrike | b_fireAmmo | b_shoveAmmo)) return;
	Entity e = {{0, 0}};
	if (!x_aim(hit, &e, ahead)) return;
	if (b_tenfold)
		for (int i = 0; i < 9; ++i) {
			float to[3] = {hit[0] + (fun_part() - 0.5f) * 1.2f, hit[1] + (fun_part() - 0.5f) * 1.2f, hit[2] + (fun_part() - 0.5f) * 1.2f};
			b_bullet(muzzle, to, gun, 30);
		}
	if (b_airstrike && length3(hit[0] - s_fnAt[0], hit[1] - s_fnAt[1], hit[2] - s_fnAt[2]) > 10.0f)
		for (int i = 0; i < 4; ++i) {
			float p[3] = {hit[0] + (fun_part() - 0.5f) * 10.0f, hit[1] + (fun_part() - 0.5f) * 10.0f, hit[2]};
			b_explode(p, 4);
		}
	if (b_fireAmmo && veh_resolve(&e) && !fun_mine(e)) b_burn(e);
	if (b_shoveAmmo) {
		int n = fun_near(hit, 6.0f, 3, s_bNear, 64);
		for (int i = 0; i < n; ++i) push_away(&s_bNear[i], hit, 6.0f, 12.0f, 3.0f);
	}
}

/* ---- the world ---- */
static void b_hide(Entity e, bool on) { x_call3(PN_SET_VISIBLE, e, !on); }
static void b_guard_safe(void)
{
	for (int i = 0; i < GUARDS; ++i)
		if (veh_valid(s_guard[i].ped) && veh_resolve(&s_guard[i].ped)) x_call3(NATIVE_SET_ENTITY_INVINCIBLE, s_guard[i].ped, b_guardGod);
}
static void b_world_tick(Entity me)
{
	static Crowd ghosts;
	static uint32_t slow, clock, chaos, loop, works, bouncy, chutes, cops;
	static float slowWas = 1.0f;
	static int32_t guardWas;
	bool again = fun_due(&slow, 700);

	/* slow motion, and Sandevistan: the world slows, the player does not slow as much */
	static uint32_t sandyEnd;
	static bool sandy;
	if (b_sandy && !sandy) {
		sandy = true;
		sandyEnd = s_fnNow + (uint32_t)b_sandyTime * 1000u;
	}
	if (sandy && (!b_sandy || (int32_t)(s_fnNow - sandyEnd) >= 0)) {
		sandy = false;
		if (b_sandy) b_off(&b_sandy);
	}
	static const float kSlow[5] = {1.0f, 0.75f, 0.5f, 0.25f, 0.1f}, kSandy[3] = {0.5f, 0.25f, 0.1f};
	float scale = sandy ? kSandy[(uint32_t)b_sandySpeed < 3 ? b_sandySpeed : 1] : kSlow[(uint32_t)b_slow < 5 ? b_slow : 0];
	if (scale != slowWas || (scale != 1.0f && again)) {
		nat1(ON_TIME_SCALE, nat_float(scale));
		slowWas = scale;
	}
	if (sandy) x_call3(PN(0x6b7e460), me, nat_float(1.6f));

	if (b_clock && fun_due(&clock, 100)) {
		static const uint8_t kMinutes[4] = {0, 1, 2, 20}; /* a tenth of a second */
		uint64_t args[3] = {0, kMinutes[(uint32_t)b_clock < 4 ? b_clock : 0], 0};
		nat_call(BN_ADD_TO_CLOCK_TIME, args, 3);
	}
	x_crowd(&ghosts, b_ghostCars, 2, 120.0f, b_hide);
	if (b_moreCars != 100 || b_morePeds != 100 || b_packed) {
		float cars = b_packed ? 5.0f : (float)b_moreCars * 0.01f, peds = b_packed ? 5.0f : (float)b_morePeds * 0.01f;
		nat1(X_CAR_DENSITY, nat_float(cars));
		nat1(X_PED_DENSITY, nat_float(peds));
	}
	static uintptr_t seen;
	static float mark[2];
	float wp[3];
	if (b_autoTp && auto_waypoint(wp)) {
		uintptr_t blip = *(uintptr_t*)(uintptr_t)GAME_WAYPOINT_BLIP;
		if (blip != seen || wp[0] != mark[0] || wp[1] != mark[1]) g_tpReq = 11;
		seen = blip, mark[0] = wp[0], mark[1] = wp[1];
	}
	if (b_ghostTown) {
		nat1(X_CAR_DENSITY, nat_float(0.0f));
		nat1(X_PED_DENSITY, nat_float(0.0f));
	}
	if ((b_guardGod || guardWas) && (again || b_guardGod != guardWas)) {
		b_guard_safe();
		guardWas = b_guardGod;
	}
	if (b_parachutes && fun_due(&chutes, 2000) && !weapon_owned(me, 0xfbab5776u))
		weapon_add(me, 0xfbab5776u, 0, 0xbc9403c8u, 0);
	if (b_chaos && fun_due(&chaos, (uint32_t)b_chaosEvery * 1000u)) {
		int n = b_around(40.0f, 3);
		switch (fun_dice() % 5u) {
		case 0: for (int i = 0; i < n; ++i) push_away(&s_bNear[i], s_fnAt, 40.0f, 4.0f, 14.0f); break;
		case 1: if (n) x_boom_car(s_bNear[fun_dice() % (uint32_t)n].e); break;
		case 2: for (int i = 0; i < n && i < 5; ++i) b_burn(s_bNear[i].e); break;
		case 3: { float p[3] = {s_fnAt[0] + (fun_part() - 0.5f) * 40.0f, s_fnAt[1] + (fun_part() - 0.5f) * 40.0f, s_fnAt[2]}; x_strike(p); break; }
		default: for (int i = 0; i < n; ++i) push_away(&s_bNear[i], s_fnAt, 40.0f, 25.0f, 2.0f); break;
		}
	}
	if (b_launchLoop && fun_due(&loop, 900)) {
		int n = b_around(35.0f, 3);
		for (int i = 0; i < n; ++i) push_away(&s_bNear[i], s_fnAt, 35.0f, 2.0f, 20.0f);
	}
	if (b_fireworks && fun_due(&works, 450)) {
		int c[3];
		float p[3] = {s_fnAt[0] + (fun_part() - 0.5f) * 60.0f, s_fnAt[1] + (fun_part() - 0.5f) * 60.0f, s_fnAt[2] + 30.0f + fun_part() * 20.0f};
		b_rgb(1 + (int)(fun_dice() % 5u), c);
		blast(p, 1.0f, 0.0f);
		b_light(p, c[0], c[1], c[2], 60.0f, 20.0f);
	}
	if (b_bouncy && fun_due(&bouncy, 120)) {
		int n = b_around(30.0f, 3);
		for (int i = 0; i < n; ++i) {
			float v[3];
			x_velocity(s_bNear[i].e, v);
			if (v[2] < -2.0f) self_velocity(s_bNear[i].e, v[0], v[1], -v[2] * (float)b_bouncePower / 100.0f);
		}
	}
	/* police on the map: a blip on every officer nearby */
	static struct { Entity e; uint64_t blip; } law[24];
	static int laws;
	if (fun_due(&cops, 1500)) {
		for (int i = 0; i < laws; ++i) {
			intptr_t body = veh_resolve(&law[i].e);
			if (!b_copMap || !body || ped_dead(body)) {
				nat1(BN_REMOVE_BLIP, (uintptr_t)&law[i].blip);
				law[i--] = law[--laws];
			}
		}
		int n = b_copMap ? near_list(GAME_PED_POOL, 3, s_fnMine, 200.0f, s_bNear, 64) : 0;
		for (int i = 0; i < n && laws < 24; ++i) {
			if (!b_ask(BN_IS_PED_A_COP, s_bNear[i].e) || ped_dead(s_bNear[i].object)) continue;
			int k = 0;
			while (k < laws && !same_ped(law[k].e, s_bNear[i].e)) ++k;
			if (k < laws) continue;
			uint64_t args[8] = {0xfaacc6a9u, s_bNear[i].e.slot[0], s_bNear[i].e.slot[1], 0xfaacc6a9u, 0, 0, 0, 0};
			uint64_t blip = nat_call(BN_BLIP_ADD_FOR_ENTITY, args, 8);
			if (blip) law[laws].e = s_bNear[i].e, law[laws++].blip = blip;
		}
	}
}

/* ---- cameras of our own ---- */
static void b_cam_put(int32_t cam, const float* at, float pitch, float yaw)
{
	uint64_t pos[4] = {(uint32_t)cam, pair_xy(at[0], at[1]), nat_float(at[2]), 0};
	nat_call(BN_SET_CAM_COORD, pos, 4);
	uint64_t rot[5] = {(uint32_t)cam, pair_xy(pitch, 0), nat_float(yaw), 2, 0};
	nat_call(BN_SET_CAM_ROT, rot, 5);
}
static void b_cam_show(int32_t cam, bool on)
{
	uint64_t act[4] = {(uint32_t)cam, on, 0, 0};
	nat_call(BN_SET_CAM_ACTIVE, act, 2);
	uint64_t show[6] = {on, 0, 0, 1, 0, 0};
	nat_call(BN_RENDER_SCRIPT_CAMS, show, 6);
}
static void b_camera_tick(Entity me, Entity car)
{
	static int32_t cam, was; /* was: 1 free, 2 top down, 3 orbit, 4 wardrobe */
	static float at[3], pitch, yaw, angle;
	static Entity frozen;
	static int64_t last;
	int want = b_freeCam ? 1 : b_topCam ? 2 : b_orbitCam ? 3 : b_wardrobeCam ? 4 : 0;
	if (!want && !was) return;
	int64_t tv[2] = {0};
	float dt = 1.0f / 60.0f;
	if (g_fnGettimeofday && !((int (*)(int64_t*, void*))g_fnGettimeofday)(tv, 0)) {
		int64_t now = tv[0] * 1000000 + tv[1];
		if (now > last && now - last < 100000) dt = (float)(now - last) * 0.000001f;
		last = now;
	}
	if (was && (want != was)) {
		b_cam_show(cam, false);
		uint64_t gone[2] = {(uint32_t)cam, 0};
		nat_call(BN_DESTROY_CAM, gone, 2);
		if (veh_resolve(&frozen)) x_freeze(frozen, false);
		frozen = (Entity){{0, 0}};
		was = 0;
	}
	if (!want) return;
	if (!was) {
		float eye[3], f[3];
		if (!fun_camera(eye, f)) return;
		cam = (int32_t)nat2(BN_CREATE_CAMERA, 0x019286a9u /* DEFAULT_SCRIPTED_CAMERA */, 0);
		if (cam <= 0) return;
		memcpy(at, eye, 12);
		yaw = heading_of(f[0], f[1]);
		pitch = 0;
		angle = 0;
		if (want == 1 || want == 4) {
			frozen = veh_valid(car) ? car : me;
			x_freeze(frozen, true);
		}
		b_cam_put(cam, at, pitch, yaw);
		b_cam_show(cam, true);
		was = want;
	}
	if (want == 1) {
		float lx = (float)((int)(g_padStick & 255) - 128) / 128.0f, ly = (float)((int)(g_padStick >> 8 & 255) - 128) / 128.0f;
		float rx = (float)((int)(g_padStick >> 16 & 255) - 128) / 128.0f, ry = (float)((int)(g_padStick >> 24 & 255) - 128) / 128.0f;
		if (length3(lx, ly, 0) < 0.2f) lx = ly = 0;
		if (length3(rx, ry, 0) < 0.2f) rx = ry = 0;
		yaw -= rx * 120.0f * dt;
		pitch = clampf(pitch - ry * 90.0f * dt, -89.0f, 89.0f);
		float turn = yaw / 360.0f, tilt = pitch / 360.0f;
		float fx = -fun_sin(turn) * fun_cos(tilt), fy = fun_cos(turn) * fun_cos(tilt), fz = fun_sin(tilt);
		float speed = (s_bHeld & PAD_L3 ? 60.0f : 15.0f) * dt;
		at[0] += (fx * -ly + fun_cos(turn) * lx) * speed;
		at[1] += (fy * -ly + fun_sin(turn) * lx) * speed;
		at[2] += (fz * -ly + (s_bHeld & PAD_R1 ? 1.0f : 0.0f) - (s_bHeld & PAD_L1 ? 1.0f : 0.0f)) * speed;
		b_cam_put(cam, at, pitch, yaw);
		if (s_bPressed & PAD_SQUARE) { /* land there */
			float to[3] = {at[0], at[1], at[2] - 1.0f};
			x_freeze(frozen, false);
			x_move(frozen, to[0], to[1], to[2]);
			frozen = (Entity){{0, 0}};
			b_off(&b_freeCam);
		}
	} else if (want == 2) {
		float p[3] = {s_fnAt[0], s_fnAt[1], s_fnAt[2] + (float)b_topHeight};
		b_cam_put(cam, p, -89.0f, yaw);
	} else {
		float far = want == 3 ? (float)b_orbitFar : 2.4f;
		if (want == 3) angle += (float)b_orbitSpeed * dt;
		else {
			float rx = (float)((int)(g_padStick >> 16 & 255) - 128) / 128.0f;
			if (rx > 0.2f || rx < -0.2f) angle += rx * 120.0f * dt;
		}
		float turn = (yaw + 180.0f + angle) / 360.0f;
		float p[3] = {s_fnAt[0] + fun_sin(turn) * far, s_fnAt[1] - fun_cos(turn) * far, s_fnAt[2] + (want == 3 ? far * 0.25f : 0.2f)};
		b_cam_put(cam, p, want == 3 ? -12.0f : -5.0f, heading_of(s_fnAt[0] - p[0], s_fnAt[1] - p[1]));
	}
}

/* ---- rewind: where the player (or the car) was, ten times a second for twenty seconds ---- */
#define B_PAST 200
static void b_rewind_tick(Entity me, Entity car)
{
	static struct { float p[3], v[3]; } past[B_PAST];
	static int head, count;
	static uint32_t next, step;
	if (!b_rewind) {
		count = 0;
		return;
	}
	Entity it = veh_valid(car) ? car : me;
	if ((s_bHeld & (PAD_L1 | PAD_R1)) == (PAD_L1 | PAD_R1)) {
		uint32_t every = b_rewindSpeed == 0 ? 100 : b_rewindSpeed == 1 ? 50 : 25;
		if (count && fun_due(&step, every)) {
			head = (head + B_PAST - 1) % B_PAST;
			--count;
		}
		x_move(it, past[head].p[0], past[head].p[1], past[head].p[2]);
		self_velocity(it, 0, 0, 0);
	} else if (fun_due(&next, 100)) {
		memcpy(past[head].p, s_fnAt, 12);
		x_velocity(it, past[head].v);
		head = (head + 1) % B_PAST;
		if (count < B_PAST) ++count;
	}
}

static void batch_tick(void)
{
	static uint32_t before;
	static bool dead;
	static float died[3];
	s_bHeld = g_xPad;
	s_bPressed = s_bHeld & ~before;
	before = s_bHeld;
	int what = g_xReq >= 100 ? g_xReq : 0;
	if (what) g_xReq = 0;

	/* Nothing on: a while longer to put things back, then no work at all. */
	static int linger;
	if (B_WANTED || what) linger = 200;
	else if (!linger) return;
	else --linger;

	s_fnMe = veh_player();
	s_fnMine = veh_resolve(&s_fnMe);
	if (!s_fnMine) return;
	s_fnNow = *(volatile uint32_t*)(uintptr_t)(MALICE_GAME_BASE + UINT64_C(0xe6b5d30));
	ped_world(s_fnMine, s_fnAt);
	s_fnCar = veh_current(s_fnMe);
	NativeResult last = nat_result(FN_LAST_CAR, 0, 0);
	s_fnLast = (Entity){{last.slot[0], last.slot[1]}};
	Entity me = s_fnMe, car = veh_resolve(&s_fnCar) ? s_fnCar : (Entity){{0, 0}};

	/* respawn where I died */
	if (b_respawnHere) {
		if (ped_dead(s_fnMine)) {
			if (!dead) memcpy(died, s_fnAt, 12);
			dead = true;
		} else if (dead) {
			dead = false;
			x_move(me, died[0], died[1], died[2] + 0.5f);
		}
	} else
		dead = false;

	bool driving = veh_valid(car);
	bool air = !driving && (ped2(X_IN_AIR, me) & 1);
	bool jumping = !driving && (ped2(X_JUMPING, me) & 1);
	if (what) batch_button(what, car);
	b_self_tick(me, car, air, jumping);
	b_car_tick(me, car);
	b_weapon_tick(me, car);
	b_world_tick(me);
	b_camera_tick(me, car);
	b_rewind_tick(me, car);
	b_fx_tick(car);
}
