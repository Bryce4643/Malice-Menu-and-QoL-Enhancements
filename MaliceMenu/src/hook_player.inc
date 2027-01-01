/* Self, Wanted Level and Weapon menus. Not part of the v0.7 reconstruction this
 * tree started from: call sequences and slot counts follow v0.7's own code, with
 * every native mapped to 01.003.001 by its hash. Included by hooks.c. */
#define PN(rva) (MALICE_GAME_BASE + UINT64_C(rva))
#define PN_KNOCKED_OFF PN(0x6a171c0)
#define PN_GET_HEALTH PN(0x6a7ec30)
#define PN_GET_PROOFS PN(0x6a7f770)
#define PN_SET_HEALTH PN(0x6a7fed0)
#define PN_SET_PROOFS PN(0x6a802d0)
#define PN_SET_VISIBLE PN(0x6a81950)
#define PN_GET_CAN_BE_DAMAGED PN(0x6a86bb0)
#define PN_SET_CAN_BE_DAMAGED PN(0x6a87420)
#define PN_WANTED_FORGET PN(0x6ab5f80)
#define PN_GET_WANTED PN(0x6adb5f0)
#define PN_SET_WANTED PN(0x6adba10)
#define PN_POLICE_IGNORE PN(0x6adc8c0)
#define PN_CLEAR_WANTED PN(0x6adcc50)
#define PN_GET_MAX_WANTED PN(0x6add9b0)
#define PN_SET_MAX_WANTED PN(0x6addd30)
#define PN_SET_WANTED_SCORE_CAP PN(0x6addd90)
#define PN_DISABLE_WANTED PN(0x6ae0f60)
#define PN_WANTED_RESET_A PN(0x6ae1ec0)
#define PN_WANTED_RESET_B PN(0x6ae3b90)
#define PN_CLEAN_A PN(0x6b59210)
#define PN_CLEAN_B PN(0x6b59330)
#define PN_GET_MAX_HEALTH PN(0x6b59890)
#define PN_CAN_RAGDOLL PN(0x6b5bcc0)
#define PN_STAMINA PN(0x6b5e8a0)
#define PN_CLEAN_BLOOD PN(0x6b60c50)
#define PN_CLEAN_DECALS PN(0x6b73060)
#define PN_GET_MAX_AMMO PN(0x6c92d90)
#define PN_HAS_WEAPON PN(0x6c94d60)
#define PN_SET_AMMO PN(0x6c96340)
#define PN_INFINITE_AMMO PN(0x6c987c0)
#define PN_REFILL_CURRENT PN(0x6c9a700)
#define PN_REMOVE_WEAPON_CLASS PN(0x6c9e8a0)
#define PN_INFINITE_CLIP PN(0x6c9f1c0)
#define PN_AMMO_TYPE PN(0x6ca19f0)
/* Internal functions, matched instruction for instruction in both directions. */
#define PF_PED_DATA PN(0x1a43bc0)      /* (u32 entity->0x9c) -> component, ped at +0x18 */
#define PF_INVENTORY_ADD PN(0x3928d20) /* (out, inventory, item, extra) */
#define PF_INVENTORY_COUNT PN(0x3b1860) /* (inventory, item hash) -> count */

static uint64_t ped2(uintptr_t h, Entity e)
{
	return nat2(h, e.slot[0], e.slot[1]);
}
static uint64_t ped3(uintptr_t h, Entity e, uint64_t a)
{
	return nat3(h, e.slot[0], e.slot[1], a);
}
static bool same_ped(Entity a, Entity b)
{
	return a.slot[0] == b.slot[0] && a.slot[1] == b.slot[1];
}

/* Toggles that change the player ped and must be undone on that same ped. */
enum { P_GOD, P_RAGDOLL, P_INVISIBLE, P_IGNORE, P_NEVER, P_AMMO, P_CLIP, P_EVERYONE, P_HEALTH, P_COUNT };
/* Something else that made the player invincible for a moment must not end this. */
#define STAYS_ALIVE (g_pGod || g_pHealth)

/* What is asked of a ped (hidden, no collision, invincible ...) is kept in eight lists of
 * {script id, reason}, and a request only goes away for the same pair.  Our hook runs under
 * whichever script calls it, so the native's "off" often misses our own "on"; and the story
 * script parks the other lead this way.  Take requests back with the engine's own call,
 * which also applies the result.  lists: bit per list; reason 0: any.  Returns how many.
 * The other lead keeps HOLD_INVINCIBLE: a dead lead fails the story. */
#define HOLDS_OF PN(0x1899b30)
#define HOLD_RELEASE PN(0x35b11e0)
#define HOLD_BY_NATIVE 0x48391b87u /* the reason every script native gives */
enum { HOLD_FROZEN = 0, HOLD_INVINCIBLE = 1, HOLD_NO_COLLISION = 2, HOLD_HIDDEN = 3 };
static int holds_release(intptr_t ped, uint32_t lists, uint32_t reason)
{
	uint64_t keys[24];
	uint8_t list[24];
	int n = 0;
	((void (*)(uintptr_t))(uintptr_t)GAME_LOCK)(GAME_SCRIPT_LOCK);
	uintptr_t record = ((uintptr_t (*)(intptr_t))HOLDS_OF)(ped);
	if (record) {
		uintptr_t holds = record + 0x10;
		for (int i = 0; i < 8; ++i) {
			uint32_t groups = *(uint32_t*)(holds + 8 + i * 16), used = *(uint32_t*)(holds + 12 + i * 16);
			uintptr_t table = *(uintptr_t*)(holds + 16 + i * 16);
			if (!(lists >> i & 1) || !groups || groups > 64 || !used || !table) continue;
			for (uint32_t g = 0; g < groups; ++g)
				for (int k = 0; k < 16 && n < 24; ++k) {
					uintptr_t group = table + g * 0x90;
					if (*(uint8_t*)(group + k) & 0x80) continue;
					uint64_t key = *(uint64_t*)(group + 0x10 + k * 8);
					if (reason && (uint32_t)(key >> 32) != reason) continue;
					keys[n] = key;
					list[n++] = (uint8_t)i;
				}
		}
		for (int i = 0; i < n; ++i) ((void (*)(uintptr_t, int, uint64_t))HOLD_RELEASE)(holds, list[i], keys[i]);
	}
	((void (*)(uintptr_t))(uintptr_t)GAME_UNLOCK)(GAME_SCRIPT_LOCK);
	return n;
}

/* The player can move and bump into things again, whichever script our "on" went to.  In a mission that is the mission's own
 * script: noclip off left the player hanging in the air (2026-12-27). */
static void player_let_go(Entity me, uint32_t lists)
{
	intptr_t body = veh_resolve(&me);
	if (body) holds_release(body, lists, HOLD_BY_NATIVE);
}

/* again: the last "off" may not have arrived yet, so what is there now is not the original. */
static void player_apply(int kind, Entity ped, bool on, bool again)
{
	static uint32_t proofs, damageable;
	static bool saved;
	switch (kind) {
	case P_GOD:
		if (on && !saved && !again) {
			proofs = (uint32_t)ped2(PN_GET_PROOFS, ped);
			damageable = (uint32_t)ped2(PN_GET_CAN_BE_DAMAGED, ped) & 1;
		}
		if (on) saved = true;
		ped3(NATIVE_SET_ENTITY_INVINCIBLE, ped, on);
		ped3(PN_KNOCKED_OFF, ped, on);
		nat4(PN_SET_PROOFS, ped.slot[0], ped.slot[1], on ? 0xff : proofs, 0);
		ped3(PN_SET_CAN_BE_DAMAGED, ped, on ? 0 : damageable);
		if (!on) saved = false;
		break;
	case P_RAGDOLL: ped3(PN_CAN_RAGDOLL, ped, !on); break;
	case P_INVISIBLE: ped3(PN_SET_VISIBLE, ped, !on); break;
	case P_IGNORE: ped3(PN_POLICE_IGNORE, ped, on); break;
	case P_NEVER: ped3(PN_DISABLE_WANTED, ped, on); break;
	case P_AMMO: ped3(PN_INFINITE_AMMO, ped, on); break;
	case P_CLIP: ped3(PN_INFINITE_CLIP, ped, on); break;
	case P_EVERYONE: ped3(PN(0x6addbd0), ped, on); break;
	/* Refilling alone loses to one hit that takes everything: a long fall, a blast.  Without the proofs of P_GOD the
	 * player is still thrown about. */
	case P_HEALTH: {
		static uint32_t could = 1;
		static bool kept;
		if (on && !kept && !again) could = (uint32_t)ped2(PN_GET_CAN_BE_DAMAGED, ped) & 1;
		kept = on;
		ped3(NATIVE_SET_ENTITY_INVINCIBLE, ped, on);
		ped3(PN_SET_CAN_BE_DAMAGED, ped, on ? 0 : could);
		break;
	}
	}
	intptr_t body = !on && (kind == P_GOD || kind == P_HEALTH || kind == P_INVISIBLE) ? veh_resolve(&ped) : 0;
	if (body) holds_release(body, 1u << (kind == P_INVISIBLE ? HOLD_HIDDEN : HOLD_INVINCIBLE), HOLD_BY_NATIVE);
}

static void player_toggles(Entity ped)
{
	static Entity owner[P_COUNT];
	static bool active[P_COUNT];
	/* An "off" can be lost, see holds_release: repeated for a second.  At the start, free
	 * someone the menu before this one left invincible or hidden. */
	static uint32_t undo[P_COUNT];
	static bool begun;
	if (!begun) {
		begun = true;
		intptr_t body = veh_resolve(&ped);
		if (body) holds_release(body, 1u << HOLD_INVINCIBLE | 1u << HOLD_HIDDEN, HOLD_BY_NATIVE);
	}
	const int32_t want[P_COUNT] = {g_pGod,    g_pNoRagdoll, g_pInvisible, g_wdIgnore,
	                               g_wdNever, g_wpInfAmmo,  g_wpNoReload, g_slIgnore,
	                               g_pHealth};
	for (int i = 0; i < P_COUNT; ++i) {
		/* Not spread over one frame: each state gets its own slot in the half second. */
		bool refresh = (uint32_t)g_frame % 30 == (uint32_t)i * 3;
		if (active[i] && (!want[i] || !same_ped(owner[i], ped))) {
			player_apply(i, owner[i], false, true);
			active[i] = false;
			undo[i] = ((uint32_t)g_frame + 30) | 1;
		} else if (undo[i] && !want[i]) {
			if ((int32_t)((uint32_t)g_frame - undo[i]) >= 0)
				undo[i] = 0;
			else if ((uint32_t)g_frame % 4 == (uint32_t)i % 4 && veh_resolve(&owner[i]))
				player_apply(i, owner[i], false, true);
		}
		if (want[i] && (!active[i] || refresh)) {
			player_apply(i, ped, true, undo[i] != 0);
			undo[i] = 0;
			owner[i] = ped;
			active[i] = true;
		}
	}
}

static void player_heal(Entity ped)
{
	int32_t max = (int32_t)ped2(PN_GET_MAX_HEALTH, ped), now = (int32_t)ped2(PN_GET_HEALTH, ped);
	if (now <= 0 || max <= 0 || now >= max) return;
	uint64_t args[7] = {ped.slot[0], ped.slot[1], (uint32_t)max};
	nat_call(PN_SET_HEALTH, args, 7);
}

static void wanted_clear(Entity ped)
{
	nat5(PN_WANTED_FORGET, ped.slot[0], ped.slot[1], 0x11ca4541, 0, 0);
	ped2(PN_WANTED_RESET_B, ped);
	ped2(PN_CLEAR_WANTED, ped);
	ped3(PN_WANTED_RESET_A, ped, 0);
	ped3(PN_SET_WANTED, ped, 0);
}

/* The sixth star also needs the score cap lifted: the default stops one point short. */
static void wanted_cap(int32_t level)
{
	nat1(PN_SET_MAX_WANTED, (uint32_t)level);
	if (level >= 6) nat1(PN_SET_WANTED_SCORE_CAP, 20000);
}

static void wanted_tick(Entity ped)
{
	static bool blocked;
	static int32_t old_max, applied_max = 5, locked = -1;
	uint32_t phase = (uint32_t)g_frame % 30;

	if (g_wdNever) {
		int32_t max = (int32_t)nat0(PN_GET_MAX_WANTED);
		if (!blocked) {
			old_max = max;
			blocked = true;
		}
		if (max) nat1(PN_SET_MAX_WANTED, 0);
		if ((int32_t)ped2(PN_GET_WANTED, ped) > 0) ped3(PN_SET_WANTED, ped, 0);
		if (phase == 11) ped3(PN_WANTED_RESET_A, ped, 0);
	} else if (blocked) {
		wanted_cap(old_max);
		blocked = false;
	}

	if (!blocked && g_wdMax != applied_max) {
		applied_max = g_wdMax;
		wanted_cap(g_wdMax);
	}

	int request = g_wantedReq;
	g_wantedReq = 0;
	if (request == 1) {
		wanted_clear(ped);
		locked = 0;
		hook_sound(0x45021b6f);
	} else if (request == 2) {
		if (g_wdNever)
			hook_sound(0xc9206cac);
		else {
			if ((int32_t)nat0(PN_GET_MAX_WANTED) < g_wdStars) wanted_cap(g_wdStars);
			ped3(PN_SET_WANTED, ped, (uint32_t)g_wdStars);
			locked = g_wdStars;
			hook_sound(0x45021b6f);
		}
	}

	if (!g_wdLock || g_wdNever)
		locked = -1;
	else if (locked < 0)
		locked = (int32_t)ped2(PN_GET_WANTED, ped);
	else if (phase == 13 && (int32_t)ped2(PN_GET_WANTED, ped) != locked)
		ped3(PN_SET_WANTED, ped, (uint32_t)locked);
}

static bool weapon_owned(Entity ped, uint32_t hash)
{
	return nat5(PN_HAS_WEAPON, ped.slot[0], ped.slot[1], hash, 0, 0) & 1;
}

/* Ammo type and the most the player can carry of it. */
static uint32_t weapon_ammo(Entity ped, uint32_t hash, int32_t* max)
{
	*max = 0;
	uint32_t type = (uint32_t)ped3(PN_AMMO_TYPE, ped, hash);
	nat4(PN_GET_MAX_AMMO, ped.slot[0], ped.slot[1], (uintptr_t)max, hash);
	return type;
}

static void weapon_refill(Entity ped, uint32_t hash)
{
	int32_t max;
	uint32_t type = weapon_ammo(ped, hash, &max);
	if (type && max > 0) nat5(PN_SET_AMMO, ped.slot[0], ped.slot[1], type, (uint32_t)max, 0);
}

/* v0.7 passes reason 0xbc9403c8 and no flags for the player, no reason and
 * 0x100000001 (equip) for other peds. */
static bool weapon_add(Entity ped, uint32_t hash, int32_t ammo, uint32_t reason, uint64_t flags)
{
	static _Alignas(16) uint8_t item[0x90], extra[0x80], out[0x40];
	intptr_t entity = veh_resolve(&ped);
	if (!entity) return false;
	uintptr_t data = ((uintptr_t (*)(uint32_t))PF_PED_DATA)(*(uint32_t*)(entity + 0x9c));
	uintptr_t object = data ? *(uintptr_t*)(data + 0x18) : 0;
	if (!object) return false;
	memset(item, 0, sizeof item);
	memset(extra, 0, sizeof extra);
	memset(out, 0, sizeof out);
	*(uint64_t*)(item + 0x28) = flags;
	*(uint32_t*)(item + 0x64) = hash;
	*(uint32_t*)(item + 0x70) = reason;
	*(uint32_t*)(item + 0x74) = (uint32_t)ammo;
	*(uint32_t*)(item + 0x78) = 0xa1212100;
	((void (*)(uintptr_t))(uintptr_t)GAME_LOCK)(GAME_SCRIPT_LOCK);
	((void (*)(void*, uintptr_t, void*, void*))PF_INVENTORY_ADD)(out, object + 0x190, item, extra);
	((void (*)(uintptr_t))(uintptr_t)GAME_UNLOCK)(GAME_SCRIPT_LOCK);
	g_wpLast = hash;
	g_wpResult = *(uint32_t*)out;
	return true;
}

static bool weapon_give(Entity ped, int index)
{
	uint32_t hash = kWeapons[index].hash;
	intptr_t entity = veh_resolve(&ped);
	if (!entity) return false;
	uintptr_t data = ((uintptr_t (*)(uint32_t))PF_PED_DATA)(*(uint32_t*)(entity + 0x9c));
	uintptr_t object = data ? *(uintptr_t*)(data + 0x18) : 0;
	if (!object) return false;

	int32_t max, ammo = 0;
	uint32_t type = weapon_ammo(ped, hash, &max);
	if (index >= 55 && index <= 58)
		ammo = 5; /* thrown weapons are their own ammunition */
	else if (type && max) {
		ammo = 250;
		if (max > 0) {
			int32_t left = max - ((int32_t(*)(uintptr_t, uint32_t))PF_INVENTORY_COUNT)(object + 0x190, type);
			if (left < ammo) ammo = left;
			if (ammo < 0) ammo = 0;
		}
	}

	return weapon_add(ped, hash, ammo, 0xbc9403c8, 0);
}

/* For plugins: the 8 characters of a car's number plate, two blanks in the middle where its picture is; false: none yet. */
bool plugin_plate(const uint64_t id[2], char out[9])
{
	Entity car = *(const Entity*)id;
	intptr_t entity = veh_resolve(&car);
	const char* data = entity ? ((const char* (*)(uint32_t))(uintptr_t)GAME_VEHICLE_DATA_LOOKUP)(*(uint32_t*)(entity + 0x9c)) : 0;
	bool real = false;
	for (int i = 0; data && i < 8; ++i) {
		char c = out[i] = data[0x508 + i];
		if (!(c == ' ' || (c >= '0' && c <= '9') || (c >= 'A' && c <= 'Z'))) return false;
		real |= c != '0' && c != ' '; /* 00000000: not given one yet */
	}
	out[8] = 0;
	return real;
}
/* For plugins: 2 they have it (its ammunition is filled up), 1 on its way, 0 not possible. */
int plugin_arm(const uint64_t id[2], uint32_t hash)
{
	Entity ped = *(const Entity*)id;
	if (!weapon_owned(ped, hash)) return weapon_add(ped, hash, 0, 0, UINT64_C(0x100000001));
	weapon_refill(ped, hash);
	return 2;
}

static void weapon_tick(Entity ped)
{
	static int all = -1, pending = -1, strip = -1;
	static uint32_t due;
	uint32_t now = (uint32_t)g_frame;

	int request = g_wpReq;
	g_wpReq = 0;
	if (request == 1) {
		ped2(PN_REFILL_CURRENT, ped);
		hook_sound(0x45021b6f);
	} else if (request == 2) {
		for (int i = 0; i < 59; ++i)
			if (weapon_owned(ped, kWeapons[i].hash)) weapon_refill(ped, kWeapons[i].hash);
		hook_sound(0x45021b6f);
	} else if (request == 3 && all < 0 && strip < 0)
		all = 0;
	else if (request == 4 && strip < 0) {
		all = pending = -1;
		strip = 0;
	}
	else if (request >= 100 && request < 100 + 111) {
		int index = request - 100;
		if (weapon_owned(ped, kWeapons[index].hash)) {
			weapon_refill(ped, kWeapons[index].hash);
			hook_sound(0x45021b6f);
		} else if (weapon_give(ped, index)) {
			pending = index;
			due = now + 240;
		} else
			hook_sound(0xc9206cac);
	}

	/* The weapon arrives a few frames later; say whether it really did. */
	if (pending >= 0 && now % 4 == 0) {
		if (weapon_owned(ped, kWeapons[pending].hash)) {
			pending = -1;
			++g_wpOk;
			hook_sound(0x45021b6f);
		} else if ((int32_t)(now - due) >= 0) {
			pending = -1;
			++g_wpFail;
			hook_sound(0xc9206cac);
		}
	}

	/* The game removes one carried weapon of a class (1 melee, 2 handgun, 3 long gun)
	 * per call and takes a moment over it. */
	if (strip >= 0 && now % 12 == 0) {
		if (strip < 12)
			ped3(PN_REMOVE_WEAPON_CLASS, ped, (uint32_t)(3 - strip++ / 4));
		else {
			strip = -1;
			hook_sound(0x45021b6f);
		}
	}

	/* One weapon every four frames, firearms to special (melee has a single slot). */
	if (all >= 0 && now % 4 == 0) {
		while (all < 64 && weapon_owned(ped, kWeapons[all].hash)) ++all;
		if (all < 64)
			weapon_give(ped, all++);
		else {
			all = -1;
			hook_sound(0x45021b6f);
		}
	}
}

static void player_tick(void)
{
	Entity ped = veh_player();
	if (!veh_valid(ped) || !veh_resolve(&ped)) return;
	player_toggles(ped);
	if (g_pStamina) ped3(PN_STAMINA, ped, nat_float(1.0f));
	int request = g_pReq;
	g_pReq = 0;
	if (request == 1 || (g_pHealth && (g_frame & 1) == 0)) player_heal(ped);
	if (request == 2) {
		uint64_t args[4] = {ped.slot[0], ped.slot[1], 0x11, 0};
		nat_call(PN_CLEAN_BLOOD, args, 2);
		nat_call(PN_CLEAN_DECALS, args, 4);
		nat_call(PN_CLEAN_A, args, 2);
		nat_call(PN_CLEAN_B, args, 2);
	}
	if (request) hook_sound(0x45021b6f);
	wanted_tick(ped);
	weapon_tick(ped);
}
