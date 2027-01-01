/* Auto Drive, ported from Kerosene (MIT, (c) ACDevkit), src/autodrive.cpp: the game's own
 * driver takes the wheel.  To the waypoint it follows the GPS line; when that stops getting
 * closer, the road nearest the waypoint is the target instead. */
#define AD_TO_COORD PN(0x6c50a50)
#define AD_WANDER PN(0x6c4edc0)
#define AD_SPEED PN(0x6c501f0)
#define AD_STYLE PN(0x6c515f0)
#define AD_NODE PN(0x6bf7c70)
#define AD_ABILITY PN(0x6b5bbd0)
#define AD_AGGRESSION PN(0x6b6fd80)
#define AD_GPS 0x4000000

/* Bits as in GTA V: 256 off-road, 512 oncoming lane, 2097152 dirt tracks, 4194304 straight across. */
static const struct {
	int32_t flags;
	float aggression;
} kAutoStyle[4] = {{786603, 0},
                   {786468, 0.5f},
                   {1074528293 | 256 | 512 | 2097152, 1.0f},
                   {786468 | 256 | 512 | 2097152 | 4194304, 1.0f}};

enum { AD_OFF, AD_DRIVE, AD_BACK, AD_ARRIVE };
static struct {
	int phase, stuck, style, speed;
	bool wander, road, slow; /* road: the GPS line did not get closer */
	Entity car;
	float wp[2], to[3];
	float best, mark, still, lost, time, until;
} s_ad;

static bool auto_waypoint(float* out)
{
	uintptr_t waypoint = *(uintptr_t*)(uintptr_t)GAME_WAYPOINT_BLIP;
	if (!waypoint || *(uint8_t*)(waypoint + 0x14a)) return false;
	out[0] = *(const float*)(waypoint + 0xd0);
	out[1] = *(const float*)(waypoint + 0xd4);
	return true;
}

static float auto_kmh(void)
{
	int kmh = s_ad.slow && g_adSpeed > 40 ? 40 : g_adSpeed;
	return (float)kmh / 3.6f;
}

static void auto_say(const char* text)
{
	text_append(g_adText, text);
	++g_rev;
}

static void auto_off(Entity me, const char* why, bool good)
{
	if (s_ad.phase == AD_OFF) return;
	s_ad.phase = AD_OFF;
	nat4(GN_CLEAR_TASKS, me.slot[0], me.slot[1], 0, 0);
	auto_say(why);
	hook_sound(good ? 0x45021b6f : 0xc9206cac);
}

static void auto_task(Entity me)
{
	uint32_t style = (uint32_t)g_adStyle < 4 ? (uint32_t)g_adStyle : 0;
	uint32_t flags = (uint32_t)kAutoStyle[style].flags;
	s_ad.style = g_adStyle;
	s_ad.speed = g_adSpeed;
	ped3(AD_ABILITY, me, nat_float(1.0f));
	ped3(AD_AGGRESSION, me, nat_float(kAutoStyle[style].aggression));
	bool line = !s_ad.wander && !s_ad.road && style != 3;
	if (s_ad.wander || line) {
		if (line) flags |= AD_GPS;
		uint64_t args[7] = {me.slot[0],  me.slot[1], s_ad.car.slot[0], s_ad.car.slot[1], nat_float(auto_kmh()),
		                    flags,       line};
		nat_call(AD_WANDER, args, 7);
	} else {
		uint64_t args[12] = {me.slot[0], me.slot[1], s_ad.car.slot[0], s_ad.car.slot[1], pair_xy(s_ad.to[0], s_ad.to[1]),
		                     nat_float(s_ad.to[2]), nat_float(auto_kmh()), 1, 0, flags, nat_float(7.5f), nat_float(-1.0f)};
		nat_call(AD_TO_COORD, args, 12);
	}
	if (!s_ad.wander) ped3(AD_STYLE, me, flags);
	ped3(AD_SPEED, me, nat_float(auto_kmh()));
}

/* The road nearest the waypoint, within 120 m of it; the map gives no height, so the car's is tried. */
static void auto_target(const float* wp, const float* at)
{
	s_ad.wp[0] = s_ad.to[0] = wp[0];
	s_ad.wp[1] = s_ad.to[1] = wp[1];
	s_ad.to[2] = at[2];
	s_ad.slow = false;
	s_ad.best = s_ad.mark = flat(at[0] - wp[0], at[1] - wp[1]);
	s_ad.still = s_ad.lost = 0;
	if (g_adStyle == 3) return;
	_Alignas(16) float node[8] = {0}, heading[4] = {0};
	uint64_t args[7] = {pair_xy(wp[0], wp[1]), nat_float(at[2]), (uintptr_t)node, (uintptr_t)heading, 1, nat_float(3.0f), 0};
	if (!(nat_call(AD_NODE, args, 7) & 1) || !(flat(node[0] - wp[0], node[1] - wp[1]) < 120.0f)) return;
	for (int i = 0; i < 3; ++i) s_ad.to[i] = node[i];
}

static float auto_left(const float* at)
{
	float a = flat(at[0] - s_ad.wp[0], at[1] - s_ad.wp[1]), b = flat(at[0] - s_ad.to[0], at[1] - s_ad.to[1]);
	return a < b ? a : b;
}

static void auto_start(Entity me, Entity car, bool wander)
{
	float at[3], wp[2] = {0};
	intptr_t body = veh_resolve(&car);
	if (!body || g_pNoclip || !same_ped(car_seat(car, -1), me) || ask(DN_IN_WATER, car) || ask(SN_IN_AIR, car)) {
		auto_say("get in the driver's seat first");
		hook_sound(0xc9206cac);
		return;
	}
	if (!wander && !auto_waypoint(wp)) {
		auto_say("no waypoint on the map");
		hook_sound(0xc9206cac);
		return;
	}
	ped_world(body, at);
	s_ad.car = car;
	s_ad.wander = wander;
	s_ad.road = false;
	s_ad.stuck = 0;
	s_ad.time = s_ad.still = s_ad.lost = 0;
	if (!wander) {
		auto_target(wp, at);
		if (auto_left(at) < 15.0f) {
			auto_say("you are already there");
			hook_sound(0xc9206cac);
			return;
		}
	}
	s_ad.phase = AD_DRIVE;
	auto_task(me);
	auto_say(wander ? "cruising around" : "driving to the waypoint");
	hook_sound(0x45021b6f);
}

static void auto_tick(Entity me, float dt)
{
	int request = g_adReq; /* 1 waypoint, 2 cruise, 3 stop, 4 on or off */
	g_adReq = 0;
	Entity car = veh_current(me);
	if (request == 4) request = s_ad.phase ? 3 : 1;
	if (request == 3) {
		if (!s_ad.phase) auto_say("off");
		auto_off(me, "stopped", true);
	} else if (request)
		auto_start(me, car, request == 2);
	if (!s_ad.phase) return;

	s_ad.time += dt;
	intptr_t body = veh_resolve(&car);
	if (!body || !same_ped(car, s_ad.car) || g_pNoclip) return auto_off(me, "off: you left the car", false);
	if (s_ad.time > 1.0f && !g_open && g_adPad) return auto_off(me, "off: you are driving", true);
	if ((uint32_t)g_frame % 6) return;
	dt *= 6.0f;
	if (!same_ped(car_seat(car, -1), me)) return auto_off(me, "off: you left the wheel", false);

	float speed = as_float(ped2(DN_SPEED, car)), at[3], wp[2];
	ped_world(body, at);
	if (s_ad.phase == AD_ARRIVE) {
		bool done = speed < 1.0f || s_ad.time > s_ad.until;
		nat4(DN_FORWARD_SPEED, car.slot[0], car.slot[1], nat_float(done ? 0 : speed * 0.6f), 0);
		if (done) auto_off(me, "you have arrived", true);
		return;
	}
	if (s_ad.phase == AD_BACK) {
		bool done = s_ad.time > s_ad.until;
		nat4(DN_FORWARD_SPEED, car.slot[0], car.slot[1], nat_float(done ? 0 : -4.0f), 0);
		if (!done) return;
		s_ad.phase = AD_DRIVE;
		s_ad.still = 0;
		return auto_task(me);
	}
	if (!s_ad.wander) {
		float left = auto_left(at);
		bool set = auto_waypoint(wp);
		if (left < 15.0f || (!set && left < 80.0f)) { /* the game takes a waypoint away when you reach it */
			nat4(GN_CLEAR_TASKS, me.slot[0], me.slot[1], 0, 0);
			s_ad.phase = AD_ARRIVE;
			s_ad.until = s_ad.time + 4.0f;
			return;
		}
		if (!set) return auto_off(me, "off: the waypoint is gone", false);
		if (flat(wp[0] - s_ad.wp[0], wp[1] - s_ad.wp[1]) > 25.0f) {
			s_ad.road = false;
			auto_target(wp, at);
			return auto_task(me);
		}
		if (left < s_ad.best) s_ad.best = left;
		if (left < s_ad.mark - 25.0f) {
			s_ad.mark = left;
			s_ad.lost = 0;
		} else if (speed > 3.0f)
			s_ad.lost += dt;
		if (!s_ad.road && (s_ad.lost > 45.0f || (s_ad.best < 80.0f && left > s_ad.best + 40.0f))) {
			s_ad.road = true;
			s_ad.lost = 0;
			s_ad.best = s_ad.mark = left;
			return auto_task(me);
		}
		if (!s_ad.slow && left < 80.0f) {
			s_ad.slow = true;
			ped3(AD_SPEED, me, nat_float(auto_kmh()));
		}
	}
	if (s_ad.style != g_adStyle) {
		if (!s_ad.wander) {
			wp[0] = s_ad.wp[0];
			wp[1] = s_ad.wp[1];
			auto_target(wp, at);
		}
		return auto_task(me);
	}
	if (s_ad.speed != g_adSpeed) {
		s_ad.speed = g_adSpeed;
		ped3(AD_SPEED, me, nat_float(auto_kmh()));
	}
	if (speed > 0.5f) {
		s_ad.still = 0;
		if (speed > 5.0f) s_ad.stuck = 0;
		return;
	}
	s_ad.still += dt;
	if (s_ad.still < (g_adStyle ? 10.0f : 30.0f)) return; /* Calm waits at red lights */
	if (++s_ad.stuck > 4) return auto_off(me, "off: the car is stuck", false);
	nat4(GN_CLEAR_TASKS, me.slot[0], me.slot[1], 0, 0);
	s_ad.phase = AD_BACK;
	s_ad.until = s_ad.time + 1.5f;
}

/* The number for the speedometer: the game's own speed, smoothed so it does not flicker. */
static void speedo_tick(Entity car, bool in, float dt)
{
	static float shown;
	static const float unit[2] = {3.6f, 2.2369363f};
	g_spIn = in;
	static Entity known;
	if (in && !same_ped(car, known)) { /* for the keys: an aircraft has its own */
		known = car;
		uint32_t model = (uint32_t)ped2(PN(0x6a7d970), car);
		g_kmRide = 1 + ((nat4(PN(0x6cb2060), model, 0, 0, 0) | nat4(PN(0x6cb3410), model, 0, 0, 0)) & 1);
	}
	if (!in) {
		shown = 0;
		return;
	}
	float speed = as_float(ped2(DN_SPEED, car));
	if (!(speed >= 0 && speed < 500.0f)) return;
	shown += (speed - shown) * clampf(dt / 0.12f, 0, 1.0f);
	g_spNow = (int32_t)(shown * unit[g_spUnit & 1] + 0.5f);
}
