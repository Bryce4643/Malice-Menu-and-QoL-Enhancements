/* Malice on the 0.8 base: features 0.8 has not, as Malice does them.  Called every frame on the script thread.
 * Game 01.003.001 only.  GPL-3. */
#if __has_include("../../Malice-Menu/MaliceMenu/src/natives.h") /* the working folder */
#include "../../Malice-Menu/MaliceMenu/src/natives.h"
#else
#include "../../MaliceMenu/src/natives.h"
#endif

uint64_t g_game_base;
#include "extra.h"
extern Extra malice_extra;
int64_t write_log_line(const char* fmt, ...);
typedef struct {
	uint64_t slot[2];
} Entity;
int32_t g_bikes, g_rain, g_beams;

#define G(rva) (g_game_base + UINT64_C(rva))
#define PLAYER_PED G(0x6b98eb0)
#define PLAYER_INDEX G(0x6b99230)
#define VEHICLE_OF G(0x6a10cc0)
#define KNOCKED_OFF G(0x6a171c0)
#define ON_BIKE G(0x6b84340)
#define FULL_BEAM G(0x6cb6810)
#define ENTITY_FROM_HANDLE G(0x05c6ca0)
#define HANDLE_FROM_ENTITY G(0x0740400)
#define ENTITY_DELETE G(0x2707b70)
#define CREATE_VEHICLE G(0x6cf8d50)
#define VEHICLE_POOL G(0xd742fc0)
#define PED_POOL G(0xdc092b0)
#define FREEZE G(0x6a85ba0)
#define SET_DYNAMIC G(0x6a81150)
#define WAKE G(0x6baba00)
#define SET_VELOCITY G(0x6a82dd0)
#define CAN_RAGDOLL G(0x6b5bcc0)
#define BUMP_RAGDOLL G(0x6b861a0)
#define RAGDOLL_BLOCK G(0x6b72a90)
#define RAGDOLL_FREE G(0x6b76c00)

static void call3(uintptr_t h, Entity e, uint64_t a) { nat3(h, e.slot[0], e.slot[1], a); }
static uint8_t* resolve(Entity* e)
{
	return e->slot[0] | e->slot[1] ? ((uint8_t * (*)(Entity*))(uintptr_t) ENTITY_FROM_HANDLE)(e) : 0;
}
static void place(const uint8_t* object, float* out)
{
	const float* at = (const float*)(object + 0x70);
	const int16_t* sector = (const int16_t*)(object + 0x7c);
	out[0] = at[0] + (float)sector[0] * 32.0f;
	out[1] = at[1] + (float)sector[1] * 32.0f;
	out[2] = at[2];
}

/* the pool's objects one by one: index in, object or 0 */
typedef struct {
	uint8_t* base;
	uint32_t count, stride, *slots;
} Pool;
static Pool pool_at(uintptr_t where)
{
	uint8_t* p = *(uint8_t**)where;
	Pool r = {0, 0, 0, 0};
	if (p) r = (Pool){*(uint8_t**)p, *(uint32_t*)(p + 0xc), *(uint32_t*)(p + 8), *(uint32_t**)(p + 0x20)};
	if (!r.base || !r.slots || r.count - 1 >= 0xfff) r.count = 0;
	return r;
}
static uint8_t* pool_object(const Pool* p, uint32_t i, uint8_t type)
{
	if (~p->slots[i] & 0x1ffff) return 0;
	uint8_t* object = p->base + (uintptr_t)p->stride * i;
	return *(object + 0x30) == type && *(uint8_t**)(object + 0x20) ? object : 0;
}
static Entity handle_of(uint8_t* object)
{
	Entity e = {{0, 0}};
	((void (*)(uint8_t*, uint64_t*, int))(uintptr_t)HANDLE_FROM_ENTITY)(object, e.slot, 2);
	return e;
}

/* Cars from the sky: copies of vehicles that are in the world already, so their models are loaded.  Twelve at most,
 * the oldest goes first. */
#define RAIN 12
static void rain(const float* me)
{
	static Entity made[RAIN];
	static uint32_t next, dice, wait;
	static int pending;
	static uint64_t model;
	static float where[3];
	static uint32_t falling[RAIN];
	static uint8_t taken[512];
	if (!g_rain) {
		for (int i = 0; i < RAIN; ++i) {
			uint8_t* body = resolve(&made[i]);
			if (body && body[0x30] == 2) ((void (*)(uint8_t*))(uintptr_t)ENTITY_DELETE)(body);
			made[i] = (Entity){{0, 0}};
			falling[i] = 0;
		}
		pending = 0;
		return;
	}
	Pool p = pool_at(VEHICLE_POOL);
	if (!p.count) return;
	for (int i = 0; i < RAIN; ++i) {
		if (!falling[i] || !resolve(&made[i])) continue;
		--falling[i];
		call3(FREEZE, made[i], 0);
		call3(SET_DYNAMIC, made[i], 1);
		nat2(WAKE, made[i].slot[0], made[i].slot[1]);
		if (falling[i] > 30) nat4(SET_VELOCITY, made[i].slot[0], made[i].slot[1], 0, nat_float(-12.0f));
	}
	static uint64_t kinds[4];
	for (uint32_t i = 0; i < p.count; ++i) {
		uint8_t* object = pool_object(&p, i, 2);
		if (!object) continue;
		uint64_t kind = *(uint64_t*)(*(uint8_t**)(object + 0x20) + 0x60);
		if (kind != kinds[0] && kind != kinds[1] && kind != kinds[2] && kind != kinds[3]) continue;
		float at[3];
		place(object, at);
		float dx = at[0] - me[0], dy = at[1] - me[1];
		if (at[2] < me[2] + 5.0f || dx * dx + dy * dy > 900.0f) continue;
		Entity e = handle_of(object);
		call3(FREEZE, e, 0);
		call3(SET_DYNAMIC, e, 1);
		nat2(WAKE, e.slot[0], e.slot[1]);
		nat4(SET_VELOCITY, e.slot[0], e.slot[1], 0, nat_float(-14.0f));
	}
	if (pending) { /* it was asked for: find it, to be able to take it away again */
		float close = 40.0f * 40.0f;
		uint8_t* best = 0;
		for (uint32_t i = 0; i < p.count; ++i) {
			uint8_t* object = pool_object(&p, i, 2);
			if (!object || (i < 4096 && taken[i >> 3] >> (i & 7) & 1) || *(uint64_t*)(*(uint8_t**)(object + 0x20) + 0x60) != model) continue;
			float at[3];
			place(object, at);
			float dx = at[0] - where[0], dy = at[1] - where[1], dz = at[2] - where[2], d = dx * dx + dy * dy + dz * dz;
			if (d < close) close = d, best = object;
		}
		if (best) made[next % RAIN] = handle_of(best), falling[next++ % RAIN] = 45, pending = 0;
		else if (!--pending) return;
		return;
	}
	if (++wait < 30) return;
	wait = 0;
	dice = dice * 1664525u + 1013904223u + (uint32_t)__builtin_ia32_rdtsc();
	uint32_t from = (dice >> 8) % p.count;
	model = 0;
	for (uint32_t i = 0; i < p.count && !model; ++i) {
		uint8_t* object = pool_object(&p, (from + i) % p.count, 2);
		if (object) model = *(uint64_t*)(*(uint8_t**)(object + 0x20) + 0x60);
	}
	if (!model) return;
	kinds[next % 4] = model;
	uint8_t* old = resolve(&made[next % RAIN]);
	if (old && old[0x30] == 2) ((void (*)(uint8_t*))(uintptr_t)ENTITY_DELETE)(old);
	made[next % RAIN] = (Entity){{0, 0}};
	where[0] = me[0] + (float)((int)(dice >> 4 & 31) - 16);
	where[1] = me[1] + (float)((int)(dice >> 12 & 31) - 16);
	where[2] = me[2] + 30.0f;
	uint8_t request[0xc0], result[96];
	for (int i = 0; i < 0xc0; ++i) request[i] = 0;
	for (int i = 0; i < 96; ++i) result[i] = 0;
	*(uint64_t*)request = model;
	*(uint32_t*)(request + 0x1c) = UINT32_MAX;
	for (int i = 0; i < 3; ++i) ((float*)(request + 0x20))[i] = where[i];
	*(float*)(request + 0x30) = (float)(dice % 360);
	request[0x3a] = 1;
	request[0x45] = 1;
	*(float*)(request + 0x54) = 3.0f;
	for (int i = 0; i < 512; ++i) taken[i] = 0; /* the ones there before the new one */
	for (uint32_t i = 0; i < p.count && i < 4096; ++i)
		if (pool_object(&p, i, 2)) taken[i >> 3] |= (uint8_t)(1u << (i & 7));
	int status = 0;
	int done = ((int (*)(void*, void*, int*))(uintptr_t)CREATE_VEHICLE)(request, result, &status);
	write_log_line("rain: asked at height %d, status %d", (int)where[2], status);
	if (status == 1 || (status == 5 && done != -1)) pending = 60;
}

/* ---- Quality of Life ---- */
#define AIMING_FREE G(0x6b9a810)
#define SHOOTING G(0x6b56250)
#define IN_MELEE G(0x6b5f780)
#define SET_WEAPON G(0x6c9a7c0)
#define DOORS G(0x6cbf8f0)
#define INDICATOR G(0x6ccc3d0)
#define WAYPOINT_OFF G(0x6c2f360)
#define WAYPOINT_BLIP G(0xaeec338)
#define INTERIOR G(0x6af87b0)
#define MAX_BLEND G(0x6b703d0)
#define TSC_SECOND UINT64_C(1596300000)
extern int32_t int_2f46f0; /* the menu's Hide HUD */
extern int32_t malice_stick;

static void comforts(Entity me, uint8_t* mine, Entity car, const float* at, uint32_t frame)
{
	uint8_t* body = resolve(&car);
	uint64_t now = __builtin_ia32_rdtsc();

	static int hid;
	if (malice_extra.qol[Q_HUD_CAR]) int_2f46f0 = !body, hid = 1;
	else if (hid) int_2f46f0 = 0, hid = 0;

	static uint64_t busy;
	static int away;
	if (malice_extra.qol[Q_HOLSTER] && !body) {
		if ((nat2(SHOOTING, me.slot[0], me.slot[1]) & 1) || (nat2(IN_MELEE, me.slot[0], me.slot[1]) & 1) ||
		    (nat1(AIMING_FREE, nat0(PLAYER_INDEX)) & 1) || !busy)
			busy = now, away = 0;
		else if (!away && now - busy > 12 * TSC_SECOND)
			nat_call(SET_WEAPON, (uint64_t[]){me.slot[0], me.slot[1], 0xa2719263u, 1, 0, 0, 0, 0}, 8), away = 1;
	} else
		busy = 0;

	/* locked when you have walked off, open again when you come back */
	static Entity own;
	static int locked;
	if (body) own = car, locked = 0;
	else if (malice_extra.qol[Q_LOCK] && frame % 15 == 0) {
		uint8_t* it = resolve(&own);
		if (it && it[0x30] == 2) {
			float there[3];
			place(it, there);
			float dx = there[0] - at[0], dy = there[1] - at[1], far = dx * dx + dy * dy;
			if (!locked && far > 64.0f) call3(DOORS, own, 2), locked = 1;
			else if (locked && far < 25.0f) call3(DOORS, own, 1), locked = 0;
		}
	}
	if (!malice_extra.qol[Q_LOCK] && locked && resolve(&own)) call3(DOORS, own, 1), locked = 0;

	/* the indicator on the side the stick is steering to, until it has been straight for a moment */
	static int side; /* 0 none, 1 left, 2 right */
	static uint64_t straight;
	static Entity blinking;
	int want = !malice_extra.qol[Q_INDICATORS] || !body ? 0 : malice_stick < 50 ? 1 : malice_stick > 205 ? 2 : 0;
	if (want) straight = now;
	if ((want && want != side) || (side && !want && (now - straight > TSC_SECOND || !body || !malice_extra.qol[Q_INDICATORS]))) {
		if (side && resolve(&blinking)) nat_call(INDICATOR, (uint64_t[]){blinking.slot[0], blinking.slot[1], side == 1, 0}, 4);
		side = want;
		if (side) blinking = car, nat_call(INDICATOR, (uint64_t[]){car.slot[0], car.slot[1], side == 1, 1}, 4);
	}

	if (malice_extra.qol[Q_WAYPOINT] && frame % 30 == 0) {
		const uint8_t* blip = *(uint8_t* const*)WAYPOINT_BLIP;
		if (blip && !blip[0x14a]) {
			const float* p = (const float*)(blip + 0xd0);
			float dx = p[0] - at[0], dy = p[1] - at[1];
			if (dx * dx + dy * dy < 225.0f) nat0(WAYPOINT_OFF);
		}
	}

	if (malice_extra.qol[Q_INDOORS] && !body && (uint32_t)nat2(INTERIOR, me.slot[0], me.slot[1]))
		call3(MAX_BLEND, me, nat_float(3.0f));
	(void)mine;
}

/* ---- the radio ----
 * The set-station call is the one the menu itself uses to leave a station of its own (radio.c). */
#define STATION_INDEX G(0x69f62b0)
#define HAS_RADIO G(0x69f5a40)
#define TUNER G(0x1a95030) /* (radio, 1): what plays for the player */
int64_t get_radio_station_list(void);
int64_t get_station_count(int64_t list);
int64_t get_station_by_index(int64_t list, int index);
int64_t get_station_name_hash(int64_t station);
int64_t query_station_track(int64_t tuner, int64_t station, int on);

static void radio(const uint8_t* body)
{
	static uint32_t seated;
	int32_t* qol = malice_extra.qol;
	if (!body || !(qol[Q_RADIO_OFF] | qol[Q_RADIO_KEEP])) {
		seated = 0;
		return;
	}
	if (seated < 1000) ++seated;
	/* a second in the seat: the car's own radio has started by then */
	if (seated != 60 && (seated < 180 || seated % 30)) return;
	if (!(nat0(HAS_RADIO) & 1)) return;
	int64_t list = get_radio_station_list();
	if (!list) return;
	uint32_t count = (uint32_t)get_station_count(list), index = (uint32_t)nat0(STATION_INDEX);
	uint32_t now = index < count ? (uint32_t)get_station_name_hash(get_station_by_index(list, (int)index)) : 0; /* 0: off */
	if (seated == 60) {
		int keep = qol[Q_RADIO_KEEP] && qol[Q_STATION_SET];
		uint32_t want = keep ? (uint32_t)qol[Q_STATION] : 0;
		if ((!keep && !qol[Q_RADIO_OFF]) || want == now) return;
		int64_t station = 0;
		for (uint32_t i = 0; want && i < count; ++i) {
			int64_t s = get_station_by_index(list, (int)i);
			if ((uint32_t)get_station_name_hash(s) == want) station = s;
		}
		if (want && !station) return;
		int64_t done = query_station_track(((int64_t (*)(int64_t, int))(uintptr_t)TUNER)(list, 1), station, 1);
		write_log_line("radio: tune %x -> %x: %d", now, want, (int)done);
	} else if (qol[Q_RADIO_KEEP]) {
		qol[Q_STATION] = (int32_t)now;
		qol[Q_STATION_SET] = 1;
	}
}

void malice_feats(uint64_t game, uint8_t* mine_object)
{
	static uint32_t frame;
	static Entity rider, lit;
	static int was_bikes, was_beams, was_rain, was_riding;
	g_game_base = game;
	++frame;
	int qol = 0;
	for (int i = Q_HUD_CAR; i <= Q_RADIO_KEEP; ++i) qol |= malice_extra.qol[i];
	static int was_qol;
	if (!(qol | was_qol | g_bikes | g_rain | g_beams | was_bikes | was_beams | was_rain | was_riding)) return;
	NativeResult r = nat_result(PLAYER_PED, 0, 0);
	Entity me = {{r.slot[0], r.slot[1]}};
	uint8_t* mine = resolve(&me);
	if (!mine) mine = mine_object;
	if (!mine) return;
	float at[3];
	place(mine, at);
	uint64_t args[3] = {me.slot[0], me.slot[1], 0};
	r = nat_result(VEHICLE_OF, args, 3);
	Entity car = {{r.slot[0], r.slot[1]}};

	/* on a bike: not to be knocked off, and no going limp in a crash; both back when off it */
	int riding = g_bikes && resolve(&car) && (nat2(ON_BIKE, me.slot[0], me.slot[1]) & 1);
	if (g_bikes) call3(KNOCKED_OFF, me, 1), rider = me;
	if (riding) {
		call3(CAN_RAGDOLL, me, 0);
		call3(BUMP_RAGDOLL, me, 0);
		call3(RAGDOLL_BLOCK, me, 0x3efff);
		was_riding = 1;
	} else if (was_riding && !resolve(&car)) {
		call3(CAN_RAGDOLL, me, 1);
		call3(BUMP_RAGDOLL, me, 1);
		call3(RAGDOLL_FREE, me, 0x3efff);
		was_riding = 0;
	}
	if (!g_bikes && was_bikes && resolve(&rider)) call3(KNOCKED_OFF, rider, 0);
	was_bikes = g_bikes;

	if (g_beams && frame % 60 == 0 && resolve(&car)) call3(FULL_BEAM, car, 1), lit = car;
	if (!g_beams && was_beams && resolve(&lit)) call3(FULL_BEAM, lit, 0);
	was_beams = g_beams;

	if (g_rain || was_rain) rain(at), was_rain = g_rain;
	if (qol || was_qol) comforts(me, mine, car, at, frame), radio(resolve(&car)), was_qol = qol;
}
