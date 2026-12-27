/* Vehicle performance and care ported from Kerosene (MIT, (c) ACDevkit),
 * src/vehicles.cpp, src/fuel.cpp and src/nokey.cpp. */
#define DN_POWER PN(0x6cd4af0)
#define DN_TOP_SPEED PN(0x6cbf030)
#define DN_FORWARD_SPEED PN(0x6cc2500)
#define DN_SPEED PN(0x6a7da40)
#define DN_UPRIGHT PN(0x6a86c80)
#define DN_IN_WATER PN(0x6a7faa0)
#define DN_CENTRE_FORCE PN(0x6a932c0)
#define DN_SEAT PN(0x6cb8560)
#define DN_TYRE_BURST PN(0x6cb5b00)
#define DN_TYRE_FIX PN(0x6cba520)
#define DN_SHOW_DAMAGE PN(0x6cd6890)
#define DN_CAN_BREAK PN(0x6cb64a0)
#define DN_DECALS PN(0x6a72660)
#define DN_FUEL_SET PN(0x6cb6370)
#define DN_FUEL_MIN PN(0x6cb9b80)
#define DN_FUEL_READ PN(0x6cbe220)
#define DN_LOCK PN(0x6cbf8f0)
#define DN_KEY_A PN(0x6cdf080)
#define DN_KEY_B PN(0x6cd33d0)

static void car_push(Entity car, float z, bool p4)
{
	uint64_t args[9] = {car.slot[0], car.slot[1], 1, 0, nat_float(z), 0, p4, 1, 0};
	nat_call(DN_CENTRE_FORCE, args, 9);
}
static void car_unlock(Entity car)
{
	ped3(DN_LOCK, car, 1);
	ped3(DN_KEY_A, car, 0);
	ped3(DN_KEY_B, car, 0);
}
static bool car_fuel(Entity car, float* share)
{
	_Alignas(16) float size[4] = {0}, level[4] = {0};
	nat4(DN_FUEL_READ, car.slot[0], car.slot[1], (uintptr_t)size, (uintptr_t)level);
	if (!(size[0] > 0) || !(level[0] >= 0)) return false;
	*share = clampf(level[0] / size[0], 0, 1.0f);
	return true;
}
/* Health reads 0 to 1 (0 to 1000 on some builds); a tiny scrape on a parked car waits. */
static bool car_hurt(Entity car)
{
	static const uintptr_t kind[3] = {0x6cc1250, 0x6cbb0f0, 0x6ccd830}; /* engine, body, tank */
	float worst = 1.0f;
	for (int i = 0; i < 3; ++i) {
		float v = as_float(ped2(MALICE_GAME_BASE + kind[i], car));
		if (v > 1.5f) v *= 0.001f;
		if (v < worst) worst = v;
	}
	for (uint32_t t = 0; t < 8; ++t)
		if (nat4(DN_TYRE_BURST, car.slot[0], car.slot[1], t, 0) & 1) return true;
	return worst < 0.975f || (worst < 0.999f && as_float(ped2(DN_SPEED, car)) > 1.0f);
}
static Entity car_seat(Entity car, int seat)
{
	NativeResult r = nat_result(DN_SEAT, (uint64_t[4]){car.slot[0], car.slot[1], (uint32_t)seat}, 3);
	return (Entity){{r.slot[0], r.slot[1]}};
}

static struct {
	Entity car;
	float want, added, time;
	bool on, rose;
} s_hop;
static void hop_tick(Entity car, float dt)
{
	if (!s_hop.on) return;
	if (!same_ped(s_hop.car, car) || g_pNoclip) {
		s_hop.on = false;
		return;
	}
	s_hop.time += dt;
	NativeVector3 v = self_speed(car);
	if (v.z > 0.2f * s_hop.want) s_hop.rose = true;
	if (s_hop.time > 0.25f) {
		s_hop.on = false;
		return;
	}
	/* The springs swallow part of the kick: give back what is missing, up to half. */
	float missing = s_hop.want - 9.81f * s_hop.time - v.z, room = 0.5f * s_hop.want - s_hop.added;
	if (!s_hop.rose || missing <= 0.25f || room <= 0) return;
	float add = missing < room ? missing : room;
	car_push(car, add, false);
	s_hop.added += add;
}

/* Everyone out, you beside it, then the engine's own delete once it is empty. */
static void scrap_tick(bool start, Entity me, Entity car)
{
	static Entity doomed;
	static uint32_t begun;
	uint32_t now = (uint32_t)g_frame;
	if (start) {
		intptr_t body = veh_resolve(&car);
		if (!body || g_pNoclip) {
			hook_sound(0xc9206cac);
			return;
		}
		const float* right = (const float*)(body + 0x40);
		float p[3];
		ped_world(body, p);
		p[0] -= right[0] * 2.5f;
		p[1] -= right[1] * 2.5f;
		for (int seat = -1; seat < 8; ++seat) {
			Entity who = car_seat(car, seat);
			if (veh_resolve(&who)) nat4(GN_CLEAR_TASKS_NOW, who.slot[0], who.slot[1], 0, 0);
		}
		entity_coords(me, p);
		doomed = car;
		begun = now;
		return;
	}
	if (!veh_valid(doomed) || now - begun < 8 || (now - begun) % 4) return;
	intptr_t body = veh_resolve(&doomed);
	bool taken = false;
	for (int seat = -1; seat < 8 && body && !taken; ++seat) {
		Entity who = car_seat(doomed, seat);
		taken = veh_resolve(&who) != 0;
	}
	if (taken && now - begun < 60) return;
	if (body && !taken && *(uint8_t*)(body + 0x30) == 2) ((void (*)(intptr_t))(uintptr_t)GAME_ENTITY_DELETE)(body);
	hook_sound(taken ? 0xc9206cac : 0x45021b6f);
	doomed = (Entity){{0, 0}};
}

/* ---- Nitrous, after Kerosene's src/vehcustom.cpp (MIT, (c) ACDevkit) ---- */
#define DN_SLOT_ITEM PN(0x6cd3cc0)
#define DN_HAS_NITROUS PN(0x6cb55c0)
#define DN_NITROUS_LEVEL PN(0x6cb0a60)
#define DN_NITROUS_CAPACITY PN(0x6cc4f50)
#define SLOT_BOOST UINT32_C(0xcf237743)
#define ITEM_NITROUS UINT32_C(0x587b20f4)

/* The part in the boost slot; 0 none or unknown (the native then leaves its argument as the answer). */
static uint32_t nitro_part(Entity car)
{
	uint32_t item = (uint32_t)ped3(DN_SLOT_ITEM, car, SLOT_BOOST);
	return item == SLOT_BOOST ? 0 : item;
}
static struct {
	Entity car;       /* the one kept full */
	bool fitted, own; /* the menu gave it the part / a capacity of its own */
	uint32_t at;
} s_nitro;
static void nitro_release(void)
{
	if (veh_resolve(&s_nitro.car)) {
		if (s_nitro.own) ped3(DN_NITROUS_CAPACITY, s_nitro.car, 0);
		if (s_nitro.fitted && nitro_part(s_nitro.car) == ITEM_NITROUS)
			ped3(NATIVE_0xBAF45734DD937C4E, s_nitro.car, ITEM_NITROUS);
	}
	s_nitro.car = (Entity){{0, 0}};
	s_nitro.fitted = s_nitro.own = false;
}
static bool nitro_switch(Entity car)
{
	uint32_t part = nitro_part(car);
	if (part)
		ped3(NATIVE_0xBAF45734DD937C4E, car, part);
	else
		nat4(NATIVE_0xF8D9720AB9633C40, car.slot[0], car.slot[1], ITEM_NITROUS, 0);
	if (same_ped(s_nitro.car, car)) s_nitro.fitted = false; /* the player's choice now */
	return true;
}
static void nitro_tick(Entity car, bool in)
{
	uint32_t now = (uint32_t)g_frame;
	bool held = veh_valid(s_nitro.car);
	if (held && (!g_dvNitro || !in || !same_ped(s_nitro.car, car))) nitro_release();
	if (!g_dvNitro || !in || now % 8 != 3) return;
	if (!veh_valid(s_nitro.car)) s_nitro.car = car;
	if (!(ped2(DN_HAS_NITROUS, car) & 1)) {
		if (!s_nitro.fitted && !s_nitro.own && !nitro_part(car)) {
			nat4(NATIVE_0xF8D9720AB9633C40, car.slot[0], car.slot[1], ITEM_NITROUS, 0);
			s_nitro.fitted = true;
			s_nitro.at = now;
			return;
		}
		if (!s_nitro.own && (!s_nitro.fitted || now - s_nitro.at > 30)) {
			ped3(DN_NITROUS_CAPACITY, car, nat_float(100.0f)); /* the part did not take */
			s_nitro.own = true;
		}
	}
	ped3(DN_NITROUS_LEVEL, car, nat_float(1.0f));
}

/* ---- The spawner's vehicles: the limit, and deleting them all ---- */
static bool made_free(Entity made, Entity mine)
{
	if (same_ped(made, mine)) return false;
	for (int seat = -1; seat < 8; ++seat) {
		Entity who = car_seat(made, seat);
		if (veh_resolve(&who)) return false; /* a bodyguard's, or someone took it */
	}
	return true;
}
static void spawned_tick(Entity car)
{
	static bool all;
	if (g_vsDelete == 2) {
		g_vsDelete = 0;
		all = s_madeN > 0;
		hook_sound(all ? 0x45021b6f : 0xc9206cac);
	}
	if ((uint32_t)g_frame % 4 != 1) return;
	int kept = 0;
	for (int i = 0; i < s_madeN; ++i)
		if (veh_resolve(&s_made[i])) s_made[kept++] = s_made[i];
	s_madeN = kept;
	bool over = !g_vsReplace && kept > g_vsLimit;
	if (all || over) {
		int at = 0;
		while (at < kept && !made_free(s_made[at], car)) ++at;
		if (at == kept)
			all = false;
		else { /* one at a time */
			intptr_t body = veh_resolve(&s_made[at]);
			if (*(uint8_t*)(body + 0x30) == 2) ((void (*)(intptr_t))(uintptr_t)GAME_ENTITY_DELETE)(body);
			for (int i = at + 1; i < kept; ++i) s_made[i - 1] = s_made[i];
			s_madeN = kept - 1;
		}
	}
	static int shown = -1;
	if (shown != s_madeN) {
		shown = s_madeN;
		number_append(g_vsText, shown);
		++g_rev;
	}
}

static bool drive_action(int request, Entity me, Entity car)
{
	if (!veh_resolve(&car)) return false;
	switch (request) {
	case 1: /* max performance */
		g_dvPower = 4;
		g_dvTop = 40;
		g_vGod = 1;
		ped2(SN_REPAIR, car);
		return true;
	case 2:
	case 3: {
		float speed = request == 2 ? as_float(ped2(DN_SPEED, car)) + 15.0f : 0.0f;
		nat4(DN_FORWARD_SPEED, car.slot[0], car.slot[1], nat_float(speed), 0);
		return true;
	}
	case 4:
		if (s_hop.on || g_pNoclip || !same_ped(car_seat(car, -1), me) || ask(SN_IN_AIR, car) || ask(DN_IN_WATER, car))
			return false;
		s_hop.on = true;
		s_hop.rose = false;
		s_hop.car = car;
		s_hop.added = s_hop.time = 0;
		s_hop.want = esp_sqrt(2.0f * 9.81f * (float)g_dvHop);
		car_push(car, s_hop.want, false);
		return true;
	case 5:
		for (uint32_t t = 0; t < 8; ++t) ped3(DN_TYRE_FIX, car, t);
		return true;
	case 6: ped3(DN_FUEL_SET, car, nat_float(1.0f)); return true;
	case 7: car_unlock(car); return true;
	case 9: return nitro_switch(car);
	case 10:
		if (!(ped2(DN_HAS_NITROUS, car) & 1)) return false;
		ped3(DN_NITROUS_LEVEL, car, nat_float(1.0f));
		return true;
	}
	return false;
}

/* Extra brakes and grip: only while you drive, on the ground, out of the water. */
static void drive_grip(Entity me, Entity car, float dt)
{
	static const float brake[6] = {1.0f, 2.0f, 3.0f, 5.0f, 10.0f, 0}, grip[5] = {1.0f, 1.5f, 2.0f, 3.0f, 5.0f};
	uint32_t b = (uint32_t)g_dvBrake, k = (uint32_t)g_dvGrip;
	if ((!b && !k) || b > 5 || k > 4 || dt <= 0 || g_pNoclip) return;
	if (!same_ped(car_seat(car, -1), me) || ask(SN_IN_AIR, car) || ask(DN_IN_WATER, car)) return;
	NativeVector3 v = self_speed(car);
	if (k && as_float(ped2(DN_UPRIGHT, car)) >= 0.35f) {
		float share = clampf(as_float(ped2(DN_SPEED, car)) / 20.0f, 0, 1.0f);
		if (share > 0.05f) car_push(car, -(grip[k] - 1.0f) * 9.81f * share * share * dt, true);
	}
	intptr_t body = veh_resolve(&car);
	if (!b || !g_dvL2 || !body) return;
	const float* f = (const float*)(body + 0x50);
	float ground = flat(v.x, v.y);
	if (v.x * f[0] + v.y * f[1] < 1.0f || ground < 1.0f) return; /* stopped or reversing */
	float keep = brake[b] > 0 ? clampf(ground - (brake[b] - 1.0f) * 8.0f * dt, 0, ground) / ground : 0;
	self_velocity(car, v.x * keep, v.y * keep, v.z);
}

static void speedo_tick(Entity car, bool in, float dt);
static void drive_tick(Entity me, float dt)
{
	static const float power[8] = {1.0f, 1.5f, 2.0f, 3.0f, 5.0f, 10.0f, 25.0f, 50.0f};
	static Entity held; /* the car the settings below were put on */
	static bool powered, fuelled, solid;
	static int top, failed;
	static uint32_t rest, keyed;
	uint32_t now = (uint32_t)g_frame;
	Entity car = veh_current(me);
	bool in = veh_resolve(&car) != 0;
	speedo_tick(car, in, dt);
	nitro_tick(car, in);
	spawned_tick(car);

	int request = g_dvReq;
	g_dvReq = 0;
	scrap_tick(request == 8, me, car);
	if (request && request != 8) hook_sound(drive_action(request, me, car) ? 0x45021b6f : 0xc9206cac);

	if (veh_valid(held) && (!in || !same_ped(held, car))) {
		if (veh_resolve(&held)) {
			if (powered) ped3(DN_POWER, held, 0);
			if (top) ped3(DN_TOP_SPEED, held, 0);
			if (fuelled) ped3(DN_FUEL_MIN, held, 0);
			if (solid) {
				ped3(DN_SHOW_DAMAGE, held, 1);
				ped3(DN_CAN_BREAK, held, 1);
			}
		}
		powered = fuelled = solid = false;
		top = failed = 0;
		rest = 0;
		held = (Entity){{0, 0}};
	}
	if (g_open && g_page == 63 && now % 15 == 0) {
		float share;
		if (in && car_fuel(car, &share))
			text_append(number_append(g_dvFuel, (int64_t)(share * 100.0f + 0.5f)), "%");
		else
			text_append(g_dvFuel, in ? "not available" : "no vehicle");
		++g_rev;
	}
	if (!in) return;
	if (!veh_valid(held)) {
		held = car;
		keyed = now;
	}
	uint32_t p = (uint32_t)g_dvPower < 8 ? (uint32_t)g_dvPower : 0;
	if (p || powered) ped3(DN_POWER, car, nat_float(power[p] - 1.0f)); /* the game adds it to 1 */
	powered = p != 0;
	if (top != g_dvTop) {
		top = g_dvTop;
		ped3(DN_TOP_SPEED, car, nat_float((float)top));
	}
	hop_tick(car, dt);
	drive_grip(me, car, dt);

	uint32_t phase = now % 15;
	if (phase == 2 && (g_dvFuelOn || fuelled)) {
		ped3(DN_FUEL_MIN, car, nat_float(g_dvFuelOn ? 1.0f : 0.0f));
		fuelled = g_dvFuelOn;
	}
	if (phase == 4 && (g_dvSolid || solid)) {
		ped3(DN_SHOW_DAMAGE, car, !g_dvSolid);
		ped3(DN_CAN_BREAK, car, !g_dvSolid);
		solid = g_dvSolid;
	}
	if (phase == 6 && g_dvNoKey && now - keyed < 150) car_unlock(car);
	if (phase == 8 && g_dvClean) {
		ped2(DN_DECALS, car);
		ped2(NATIVE_0x64F3F1110638A77E, car);
	}
	if (phase == 10 && g_dvRepair && (int32_t)(now - rest) >= 0) {
		if (!car_hurt(car))
			failed = 0;
		else {
			ped2(SN_REPAIR, car);
			if (++failed > 3) rest = now + 300; /* something a repair doesn't cure */
		}
	}
}
