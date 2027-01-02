/* Settings, Stats and Particles. Included by hooks.c after hook_object.inc.
 * Addresses: natives by hash; the wallet walk is the game's own balance function
 * (0x1a477c0) with the visitor swapped for one that remembers the cash item. The
 * effect list and the cash and relationship methods come from Kerosene (MIT). */

/* ---- Settings: the loader stays behind as a file helper and polls g_cfg. ---- */
typedef struct CfgRow {
	const char* key;
	int32_t* value;
	int32_t min, max; /* 0, 1 = toggle */
	bool toggle;
} CfgRow;
#define CFG_ON(k, v) {k, &v, 0, 1, true}
#define CFG_NUM(k, v, lo, hi) {k, &v, lo, hi, false}
#include "batch_vars.h"
static const CfgRow kCfg[] = {
    CFG_ON("loadOnStart", g_cfgAuto),
    CFG_ON("infiniteHealth", g_pHealth),
    CFG_ON("plugins", g_plOn),
    CFG_ON("noRagdoll", g_pNoRagdoll),
    CFG_ON("infiniteStamina", g_pStamina),
    CFG_ON("stealthInvisibilityInvisible", g_pInvisible),
    CFG_NUM("movementNoClipSpeed", g_pNoclipSpeed, 1, 20),
    CFG_ON("neverWanted", g_wdNever),
    CFG_ON("wantedLevelFreezeWantedLevel", g_wdLock),
    CFG_NUM("wantedLevelMaxWantedLevel", g_wdMax, 1, 6),
    CFG_ON("policeIgnoreMe", g_wdIgnore),
    CFG_ON("infiniteAmmo", g_wpInfAmmo),
    CFG_ON("noReload", g_wpNoReload),
    CFG_ON("vehicleGodMode", g_vGod),
    CFG_ON("bulletproofTyres", g_vTyres),
    CFG_ON("spawnInside", g_vsInside),
    CFG_ON("deletePreviousSpawn", g_vsReplace),
    CFG_NUM("spawnLimit", g_vsLimit, 2, 50),
    CFG_ON("vehicleUnlimitedNitrous", g_dvNitro),
    CFG_ON("radio", g_rdOn),
    CFG_ON("radioShuffle", g_rdShuffle),
    CFG_ON("radioAdverts", g_rdAds),
    CFG_ON("radioNews", g_rdNews),
    CFG_NUM("radioSongsBetween", g_rdEvery, 1, 10),
    CFG_ON("radioSameVolume", g_rdEven),
    CFG_NUM("radioVolume", g_rdVolume, 0, 100),
    CFG_ON("vehiclePreloadHighlighted", g_vsPrefetch),
    CFG_ON("vehicleLongSpawnWait", g_vsLongWait),
    CFG_ON("weatherHoldThePickedWeather", g_wxHold),
    CFG_NUM("weatherWavesWind", g_wxWind, 0, 6),
    CFG_NUM("weatherClouds", g_wxClouds, 0, 9),
    CFG_ON("timeSyncWithConsoleClock", g_tmSync),
    CFG_NUM("waterWaterLevel", g_wFlood, -50, 300),
    CFG_NUM("waterWaterLook", g_wLook, 0, 10),
    CFG_NUM("waterWaveHeight", g_wWave, 0, 120),
    CFG_NUM("bodyguardModel", g_gdModel, 0, 7),
    CFG_NUM("bodyguardWeapon", g_gdGun, 0, 6),
    CFG_NUM("bodyguardHealth", g_gdHealth, 0, 3),
    CFG_ON("bodyguardAttackMyTarget", g_gdFight),
    CFG_ON("bodyguardRideWithMe", g_gdRide),
    CFG_NUM("animationsPlayOn", g_anWho, 0, 2),
    CFG_ON("animationsPlayTheIntro", g_anIntro),
    CFG_ON("settingsFreezeSpawnedObjects", g_obFreeze),
    CFG_ON("noVignette", g_visVignette),
    CFG_ON("noDarkEdges", g_visDarkEdges),
    CFG_ON("noDepthOfField", g_visDof),
    CFG_ON("noLensFlare", g_visLensFlare),
    CFG_NUM("particlesPlace", g_ptWhere, 0, 1),
    CFG_NUM("particlesSize", g_ptSize, 10, 500),
    CFG_ON("selfFastHealthRegeneration", g_slRegen),
    CFG_ON("selfNeverKnockedOffBikes", g_slBike),
    CFG_ON("selfUnlimitedFocus", g_slFocus),
    CFG_ON("selfEveryoneIgnoresMe", g_slIgnore),
    CFG_ON("movementSuperJump", g_slJump),
    CFG_ON("movementJumpForward", g_slForward),
    CFG_ON("movementExplosiveLanding", g_slBlast),
    CFG_NUM("movementRunSpeed", g_slRun, 100, 500),
    CFG_NUM("movementJumpHeight", g_slJumpHeight, 2, 50),
    CFG_NUM("worldTraffic", g_trCars, 0, 6),
    CFG_NUM("worldPeople", g_trPeople, 0, 6),
    CFG_ON("worldPeopleFlee", g_trFlee),
    CFG_ON("worldNoRandomPolice", g_trNoCops),
    CFG_NUM("vehicleEnginePower", g_dvPower, 0, 7),
    CFG_NUM("vehicleTopSpeedBoost", g_dvTop, 0, 100),
    CFG_NUM("vehicleBrakePower", g_dvBrake, 0, 5),
    CFG_NUM("vehicleExtraGrip", g_dvGrip, 0, 4),
    CFG_NUM("vehicleJumpHeight", g_dvHop, 1, 10),
    CFG_ON("vehicleAutoRepair", g_dvRepair),
    CFG_ON("vehicleAlwaysClean", g_dvClean),
    CFG_ON("vehicleNoVisibleDamage", g_dvSolid),
    CFG_ON("vehicleInfiniteFuel", g_dvFuelOn),
    CFG_ON("vehicleNoKeyNeeded", g_dvNoKey),
    CFG_NUM("autoDriveSpeed", g_adSpeed, 30, 200),
    CFG_NUM("autoDriveStyle", g_adStyle, 0, 3),
    CFG_ON("speedometer", g_spOn),
    CFG_ON("noVignette", g_visVignette),
    CFG_ON("noDarkEdges", g_visDarkEdges),
    CFG_ON("noDepthOfField", g_visDof),
    CFG_ON("noLensFlare", g_visLensFlare),
    CFG_ON("noBloom", g_lkBloom),
    CFG_ON("noMotionBlur", g_lkBlur),
    CFG_ON("noCameraShake", g_lkShake),
    CFG_ON("noHeatHaze", g_lkHaze),
    CFG_ON("noYellowTint", g_lkTint),
    CFG_ON("fpsCounter", g_fpsOn),
    CFG_NUM("fovThirdPerson", g_fovThird, 20, 160),
    CFG_NUM("fovFirstPerson", g_fovFirst, 20, 160),
    CFG_ON("firstPerson", g_fpOn),
    CFG_ON("firstPersonInVehicles", g_fpCar),
    CFG_ON("firstPersonTouchpad", g_fpCycle),
    CFG_ON("touchpadHoldMap", g_tpMap),
    CFG_ON("missionReplay", g_rpOn),
    CFG_ON("stayJasonOrLucia", g_lookStay),
    CFG_ON("prone", g_prOn),
    CFG_ON("gyroAim", g_gyOn),
    CFG_NUM("gyroAimSensitivity", g_gySens, 1, 10),
    CFG_ON("goreDeadBodies", g_gdBodies),
    CFG_NUM("goreDismembermentChance", g_gdChance, 0, 100),
    CFG_ON("goreExplosions", g_gdBlast),
    CFG_ON("smoothSteering", g_stSmooth),
    CFG_ON("noCriminalProfile", g_ncpOn),
    CFG_ON("noClothingButtons", g_ncPad),
    CFG_ON("friendlyFire", g_ffOn),
    CFG_NUM("mouseSpeed", g_kmSpeed, 1, 40),
    CFG_NUM("pointerSpeed", g_kmPoint, 0, 40),
    CFG_NUM("mouseSpeedAiming", g_kmAimSpeed, 10, 200),
    CFG_ON("mouseInvert", g_kmInvert),
    CFG_NUM("keys0", g_kmSaved[0], 0, 0xffff),
    CFG_NUM("keys1", g_kmSaved[1], 0, 0xffff),
    CFG_NUM("keys2", g_kmSaved[2], 0, 0xffff),
    CFG_NUM("keys3", g_kmSaved[3], 0, 0xffff),
    CFG_NUM("keys4", g_kmSaved[4], 0, 0xffff),
    CFG_NUM("keys5", g_kmSaved[5], 0, 0xffff),
    CFG_NUM("keys6", g_kmSaved[6], 0, 0xffff),
    CFG_NUM("keys7", g_kmSaved[7], 0, 0xffff),
    CFG_NUM("keys8", g_kmSaved[8], 0, 0xffff),
    CFG_NUM("keys9", g_kmSaved[9], 0, 0xffff),
    CFG_NUM("keys10", g_kmSaved[10], 0, 0xffff),
    CFG_NUM("keys11", g_kmSaved[11], 0, 0xffff),
    CFG_NUM("keys12", g_kmSaved[12], 0, 0xffff),
    CFG_NUM("keys13", g_kmSaved[13], 0, 0xffff),
    CFG_NUM("keys14", g_kmSaved[14], 0, 0xffff),
    CFG_NUM("keys15", g_kmSaved[15], 0, 0xffff),
    CFG_NUM("keys16", g_kmSaved[16], 0, 0xffff),
    CFG_NUM("keys17", g_kmSaved[17], 0, 0xffff),
    CFG_NUM("keys18", g_kmSaved[18], 0, 0xffff),
    CFG_NUM("speedometerUnit", g_spUnit, 0, 1),
    CFG_NUM("speedometerPlace", g_spPlace, 0, 2),
    CFG_NUM("quickSpeedBoost", g_qkBoost, 0, 5),
    CFG_NUM("quickVehicleJump", g_qkJump, 0, 5),
    CFG_NUM("quickAutoDrive", g_qkAuto, 0, 5),
    CFG_NUM("quickRepair", g_qkRepair, 0, 5),
#include "batch_cfg.inc"
};
#define CFG_ROWS (sizeof kCfg / sizeof kCfg[0])

static char* number_append(char* out, int64_t n)
{
	char digits[24];
	int count = 0;
	uint64_t v = n < 0 ? (uint64_t)-n : (uint64_t)n;
	if (n < 0) *out++ = '-';
	do digits[count++] = (char)('0' + v % 10);
	while (v /= 10);
	while (count) *out++ = digits[--count];
	*out = 0;
	return out;
}

static char* money_append(char* out, int64_t n)
{
	if (n < 0) return text_append(out, "not available");
	char plain[24];
	int length = (int)(number_append(plain, n) - plain);
	*out++ = '$';
	for (int i = 0; i < length; ++i) {
		if (i && (length - i) % 3 == 0) *out++ = ',';
		*out++ = plain[i];
	}
	*out = 0;
	return out;
}

static void cfg_say(const char* text)
{
	text_append(g_cfgText, text);
	++g_rev;
}

static void cfg_build(void)
{
	char* out = text_append(g_cfg.text, "{\n");
	for (unsigned i = 0; i < CFG_ROWS; ++i) {
		out = text_append(out, "  \"");
		out = text_append(out, kCfg[i].key);
		out = text_append(out, "\": ");
		out = kCfg[i].toggle ? text_append(out, *kCfg[i].value ? "true" : "false") : number_append(out, *kCfg[i].value);
		out = text_append(out, i + 1 < CFG_ROWS ? ",\n" : "\n");
	}
	out = text_append(out, "}\n");
	g_cfg.length = (int32_t)(out - g_cfg.text);
}

/* The number after "key": in the text; false when the key is missing or odd. */
static bool cfg_find(const char* key, int32_t* value)
{
	for (const char* p = g_cfg.text; *p; ++p) {
		if (*p != '"') continue;
		const char *a = p + 1, *b = key;
		while (*b && *a == *b) ++a, ++b;
		if (*b || *a != '"') continue;
		++a;
		while (*a == ' ' || *a == '\t') ++a;
		if (*a++ != ':') continue;
		while (*a == ' ' || *a == '\t') ++a;
		if (*a == 't' || *a == 'f') {
			*value = *a == 't';
			return true;
		}
		bool minus = *a == '-';
		if (minus) ++a;
		if (*a < '0' || *a > '9') return false;
		int32_t n = 0;
		while (*a >= '0' && *a <= '9' && n < 100000) n = n * 10 + (*a++ - '0');
		*value = minus ? -n : n;
		return true;
	}
	return false;
}

static int cfg_apply(void)
{
	int found = 0;
	g_cfg.text[sizeof g_cfg.text - 1] = 0;
	for (unsigned i = 0; i < CFG_ROWS; ++i) {
		int32_t n;
		if (!cfg_find(kCfg[i].key, &n)) continue;
		*kCfg[i].value = n < kCfg[i].min ? kCfg[i].min : n > kCfg[i].max ? kCfg[i].max : n;
		++found;
	}
	kbm_ask(-1);
	++g_valRev;
	return found;
}

static void cfg_tick(void)
{
	static int waiting;
	static uint32_t asked;
	int press = g_cfgReq;
	g_cfgReq = 0;
	if (press && !waiting) {
		if (press == 3) g_cfgAuto = 0;
		if (press == 1) cfg_build();
		if (press == 3) g_cfg.length = (int32_t)(text_append(g_cfg.text, "{}\n") - g_cfg.text);
		g_cfg.status = 0;
		waiting = press;
		asked = (uint32_t)g_frame;
		__atomic_store_n(&g_cfg.request, press == 2 ? 2 : 1, __ATOMIC_RELEASE);
		cfg_say("working...");
	}
	int status = __atomic_load_n(&g_cfg.status, __ATOMIC_ACQUIRE);
	if (waiting && status) {
		if (status == 1) {
			if (waiting == 2) cfg_apply();
			cfg_say(waiting == 1 ? "saved" : waiting == 2 ? "loaded" : "deleted");
		} else
			cfg_say(status == 2 ? "nothing saved yet" : "file error");
		hook_sound(status == 1 ? 0x45021b6f : 0xc9206cac);
		waiting = 0;
		g_cfg.status = 0;
	} else if (waiting && (uint32_t)g_frame - asked > 600) {
		waiting = 0;
		g_cfg.request = 0;
		cfg_say("the file helper is not running");
		hook_sound(0xc9206cac);
	}
	/* The helper's own message at start: 1 apply this text, 2 it was not applied. */
	int push = __atomic_load_n(&g_cfg.push, __ATOMIC_ACQUIRE);
	if (push && !waiting) {
		if (push == 1) cfg_apply();
		cfg_say(push == 1 ? "loaded at start" : "not loaded: the game closed right after last time");
		g_cfg.push = 0;
	}
}

/* ---- Particles ---- */
#define PT_USE_ASSET PN(0x6a710b0)
#define PT_START PN(0x6a70390)
#define PT_ONCE PN(0x6a70f60)
#define PT_EXISTS PN(0x6a6fb70)
#define PT_STOP PN(0x6a6f840)
#define PT_REMOVE PN(0x6a6f990)
#define PT_MOVE PN(0x6a70b50)
#define PT_SCALE PN(0x6a70200)
#define PT_LOADED PN(0x6bed4e0)
#define PT_REQUEST PN(0x6becf60)
#define PT_SCRIPT PN(0x81fda0)
#define PT_CORE 0xc27bfea1u
#define PT_MAX 12

/* Starting a looped effect files it under the running script and reads that
 * script without a check, so make the same walk first and refuse if it fails. */
static bool pt_script(void)
{
	uintptr_t tls;
	__asm__("movq %%fs:0, %0" : "=r"(tls));
	uintptr_t thread = *(uintptr_t*)(tls - 0x180);
	uintptr_t context = thread ? *(uintptr_t*)(thread + 8) : 0;
	uint32_t id = context ? *(uint32_t*)(context + 0x350) : 0;
	uintptr_t script = id ? ((uintptr_t (*)(uint32_t))PT_SCRIPT)(id) : 0;
	if (!script || *(uint8_t*)(script + 0x34c) == 7) return false;
	uintptr_t table = *(uintptr_t*)script;
	if (*(uintptr_t*)(table + 0x60) != PN(0x810790) && table != PN(0xa30cb70)) return false;
	uint32_t own = *(uint32_t*)(script + 0x350);
	script = own ? ((uintptr_t (*)(uint32_t))PT_SCRIPT)(own) : 0;
	return script && *(uintptr_t*)(script + 0x380);
}

static struct {
	int32_t handle, effect, lost;
	bool follow;
	float at[3];
} s_pt[PT_MAX];
static int s_ptN;

static int32_t pt_start(uintptr_t native, uint32_t effect, const float* at, float scale)
{
	nat1(PT_USE_ASSET, PT_CORE);
	uint64_t args[11] = {effect, pair_xy(at[0], at[1]), nat_float(at[2]), 0, 0, nat_float(scale)};
	return (int32_t)nat_call(native, args, 11);
}

static void pt_remove(int i)
{
	if (s_pt[i].handle > 0) {
		nat2(PT_STOP, (uint32_t)s_pt[i].handle, 0);
		nat2(PT_REMOVE, (uint32_t)s_pt[i].handle, 0);
	}
	for (--s_ptN; i < s_ptN; ++i) s_pt[i] = s_pt[i + 1];
}

static void particles_tick(void)
{
	static int size;
	int press = g_ptReq;
	if (!press && !s_ptN) return;
	Entity me = veh_player();
	intptr_t ped = veh_resolve(&me);
	if (!ped || !pt_script()) {
		g_ptWait += press != 0;
		if (press && g_ptWait > 120) {
			g_ptReq = g_ptWait = 0;
			++g_ptFail;
			hook_sound(0xc9206cac);
		}
		return;
	}
	if (!(nat1(PT_LOADED, PT_CORE) & 1)) {
		nat1(PT_REQUEST, PT_CORE);
		return;
	}
	g_ptReq = g_ptWait = 0;
	float scale = (float)g_ptSize * 0.01f, feet[3];
	ped_world(ped, feet);
	feet[2] -= 1.0f;
	if (press == 1 && s_ptN) {
		pt_remove(s_ptN - 1);
		hook_sound(0x45021b6f);
	} else if (press == 2) {
		while (s_ptN) pt_remove(s_ptN - 1);
		hook_sound(0x45021b6f);
	} else if (press >= 10 && press < 10 + PARTICLE_ROWS) {
		const ParticleRow* row = &kParticles[press - 10];
		float at[3] = {feet[0], feet[1], feet[2]};
		if (!g_ptWhere) {
			const float* f = (const float*)(ped + 0x50);
			at[0] += f[0] * 4.0f;
			at[1] += f[1] * 4.0f;
		}
		if (row->once) {
			pt_start(PT_ONCE, row->hash, at, scale);
			++g_ptMade;
			hook_sound(0x45021b6f);
		} else {
			if (s_ptN == PT_MAX) pt_remove(0);
			int32_t handle = pt_start(PT_START, row->hash, at, scale);
			g_ptLast = handle;
			if (handle > 0) {
				s_pt[s_ptN].handle = handle;
				s_pt[s_ptN].effect = press - 10;
				s_pt[s_ptN].lost = 0;
				s_pt[s_ptN].follow = g_ptWhere == 1;
				memcpy(s_pt[s_ptN].at, at, sizeof at);
				++s_ptN;
				++g_ptMade;
			} else
				++g_ptFail;
			hook_sound(handle > 0 ? 0x45021b6f : 0xc9206cac);
		}
	}
	bool resize = size != g_ptSize;
	size = g_ptSize;
	for (int i = 0; i < s_ptN; ++i) {
		if (s_pt[i].follow) memcpy(s_pt[i].at, feet, sizeof feet);
		if ((uint32_t)g_frame % 30 == (uint32_t)i && !(nat1(PT_EXISTS, (uint32_t)s_pt[i].handle) & 1)) {
			/* The script it belonged to ended: start it again, but not for ever. */
			if (++s_pt[i].lost > 20) {
				s_pt[i].handle = 0;
				pt_remove(i--);
				continue;
			}
			s_pt[i].handle = pt_start(PT_START, kParticles[s_pt[i].effect].hash, s_pt[i].at, scale);
		}
		if (s_pt[i].handle <= 0) continue;
		if (s_pt[i].follow) {
			uint64_t args[5] = {(uint32_t)s_pt[i].handle, pair_xy(s_pt[i].at[0], s_pt[i].at[1]), nat_float(s_pt[i].at[2])};
			nat_call(PT_MOVE, args, 5);
		}
		if (resize) nat2(PT_SCALE, (uint32_t)s_pt[i].handle, nat_float(scale));
	}
}

/* ---- Stats ---- */
#define ST_CASH 0x7c407083u
#define ST_WALLET 0x96f2de61u
#define ST_BALANCE PN(0x1a477c0) /* (inventory, item, bucket) -> amount */
#define ST_LIMIT 20000           /* shops refuse to sell when the pocket holds more */
#define ST_RELATION PN(0xc282b30)

typedef struct WalkCallback {
	_Alignas(16) void* payload[10];
	uintptr_t invoke, copy, destroy;
} WalkCallback;
typedef struct WalkFound {
	uint8_t* item;
} WalkFound;

static uint32_t cash_visit(void** payload, uint8_t* element, uint32_t variant)
{
	(void)variant;
	WalkFound* found = payload[0];
	uint8_t** items = *(uint8_t***)(element + 8);
	uint32_t count = *(uint16_t*)(element + 0x10);
	for (uint32_t i = 0; items && !found->item && i < count; ++i) {
		uint8_t* definition = items[i] ? *(uint8_t**)(items[i] + 0x38) : 0;
		if (definition && *(uint32_t*)(definition + 8) == ST_CASH) found->item = items[i];
	}
	return 1;
}

static uintptr_t stats_inventory(void)
{
	uintptr_t ped = *(uintptr_t*)(uintptr_t)GAME_LOCAL_PED_POINTER;
	uintptr_t data = ped ? ((uintptr_t (*)(uint32_t))PF_PED_DATA)(*(uint32_t*)(ped + 0x9c)) : 0;
	return data ? *(uintptr_t*)(data + 0x18) : 0;
}

static int64_t stats_balance(uintptr_t inventory, uint32_t bucket)
{
	return ((int64_t (*)(uintptr_t, uint32_t, uint32_t))ST_BALANCE)(inventory, ST_CASH, bucket);
}

/* Only after the balance function said there is cash: that proves every pointer used here. */
static uint8_t* cash_item(uintptr_t inventory)
{
	uint8_t* buckets = *(uint8_t**)PN(0xdc09f40);
	uint8_t* row = buckets ? *(uint8_t**)(buckets + 0xb0) : 0;
	uint32_t count = buckets ? *(uint16_t*)(buckets + 0xb8) : 0;
	while (row && count && *(uint32_t*)row != ST_WALLET) row += 0x20, --count;
	if (!row || !count) return 0;
	WalkFound found = {0};
	WalkCallback visit = {.payload = {&found}, .invoke = (uintptr_t)cash_visit, .copy = PN(0x45d690), .destroy = PN(0x2a10)};
	WalkCallback outer = {.payload = {(void*)inventory, &visit}, .invoke = PN(0x55ab7f0), .copy = PN(0x45d690), .destroy = PN(0x2a10)};
	_Alignas(32) uint8_t walk[0x100] = {0};
	uint32_t scope = *(uint32_t*)PN(0xdbf7a08);
	((void (*)(void*, uintptr_t, uint32_t*, void*))PN(0x2079a70))(walk, inventory, &scope, 0);
	((void (*)(void*, void*, void*))PN(0x55aab20))(walk, row + 8, &outer);
	((void (*)(void*))PN(0x2079e60))(walk);
	return found.item;
}

static bool cash_change(int64_t by)
{
	uintptr_t inventory = stats_inventory();
	if (!inventory) return false;
	bool done = false;
	((void (*)(uintptr_t))(uintptr_t)GAME_LOCK)(GAME_SCRIPT_LOCK);
	int64_t now = stats_balance(inventory, ST_WALLET);
	uint8_t* item = now > 0 ? cash_item(inventory) : 0;
	if (item) {
		int64_t want = now + by;
		if (by > 0 && want > ST_LIMIT) want = now > ST_LIMIT ? now : ST_LIMIT;
		if (want < 1) want = 1; /* at 0 the game deletes the item */
		int64_t held = *(int64_t*)(item + 0x18), next = held + want - now;
		if (held > 0 && held <= now && next > 0 && next != held) {
			*(int64_t*)(item + 0x18) = next;
			done = stats_balance(inventory, ST_WALLET) == want;
			if (!done) *(int64_t*)(item + 0x18) = held;
		}
	}
	((void (*)(uintptr_t))(uintptr_t)GAME_UNLOCK)(GAME_SCRIPT_LOCK);
	return done;
}

static uint32_t stats_character(void)
{
	return (uint32_t)nat1(PN(0x6bca6f0), (uint32_t)nat1(PN(0x6b995b0), (uint32_t)nat0(PN(0x6b99230))));
}

static bool body_set(uint32_t which, int32_t rank)
{
	uint32_t who = stats_character();
	int32_t old = (int32_t)nat2(PN(0x6a07290), who, which);
	Entity me = veh_player();
	if (old < 1 || old > 100 || !veh_resolve(&me)) return false;
	nat3(PN(0x6a073e0), who, which, (uint32_t)rank);
	nat4(PN(0x6a071d0), me.slot[0], me.slot[1], which, (uint32_t)rank);
	return true;
}

static void stats_tick(void)
{
	static bool open;
	static uint32_t grade_due;
	static int32_t grade;
	static const int32_t amount[6] = {100, 500, 1000, 5000, 10000, 20000};
	uint8_t* love = *(uint8_t**)ST_RELATION;
	int press = g_stReq;
	static uint32_t why_due; /* a failed press shows its reason in the value until then */
	g_stReq = 0;

	if (grade_due && (int32_t)((uint32_t)g_frame - grade_due) >= 0 && love) {
		uint8_t held[2] = {love[0x190], love[0x191]};
		love[0x190] = love[0x191] = 0;
		nat1(PN(0x6bc9680), (uint32_t)grade);
		love[0x190] = held[0];
		love[0x191] = held[1];
		grade_due = 0;
	}

	if (press) {
		bool ok = false;
		if (press == 1 || press == 2) {
			int64_t n = amount[(uint32_t)g_stAmount < 6 ? g_stAmount : 0];
			ok = cash_change(press == 1 ? n : -n);
		} else if (press == 3 && love) {
			/* The story keeps bounds and a lock; lift them for one call. */
			int32_t high = *(int32_t*)(love + 0x188), low = *(int32_t*)(love + 0x18c);
			uint8_t held[2] = {love[0x190], love[0x191]};
			*(int32_t*)(love + 0x188) = 100;
			*(int32_t*)(love + 0x18c) = 0;
			love[0x190] = love[0x191] = 0;
			nat2(PN(0x6bca960), (uint32_t)g_stLove, 0);
			*(int32_t*)(love + 0x188) = high;
			*(int32_t*)(love + 0x18c) = low;
			love[0x190] = held[0];
			love[0x191] = held[1];
			ok = *(int32_t*)(love + 0x17c) == g_stLove;
			grade = g_stLove < 21 ? 0 : g_stLove < 61 ? 1 : g_stLove < 86 ? 2 : 3;
			grade_due = ((uint32_t)g_frame + 20) | 1;
		} else if (press == 4) {
			ok = body_set(29, g_stMuscle);
			ok = body_set(14, g_stWeight) && ok;
		}
		if (ok)
			++g_stOk;
		else
			++g_stFail;
		why_due = 0;
		if (!ok && press != 4) {
			uintptr_t held = stats_inventory();
			int64_t now = held ? stats_balance(held, ST_WALLET) : -1;
			if (press == 3)
				text_append(g_stLoveText, "not changed");
			else
				text_append(g_stCashText, now == 0                         ? "$0 - visit an ATM first"
				                          : press == 1 && now >= ST_LIMIT ? "pocket is full"
				                          : press == 2 && now == 1        ? "$1 is the lowest"
				                                                          : "not changed");
			why_due = ((uint32_t)g_frame + 240) | 1;
			++g_rev;
		}
		hook_sound(ok ? 0x45021b6f : 0xc9206cac);
	}

	static bool body; /* muscle and weight are on the Appearance page */
	bool body_open = g_open && g_page == 19;
	if (body_open && !body) {
		uint32_t who = stats_character();
		int32_t muscle = (int32_t)nat2(PN(0x6a07290), who, 29), weight = (int32_t)nat2(PN(0x6a07290), who, 14);
		if (muscle >= 40 && muscle <= 100) g_stMuscle = muscle;
		if (weight >= 40 && weight <= 100) g_stWeight = weight;
		++g_rev;
	}
	body = body_open;

	bool now_open = g_open && g_page == 58;
	if (!now_open) {
		open = false;
		return;
	}
	if (why_due) {
		if (open && (int32_t)((uint32_t)g_frame - why_due) < 0) return;
		why_due = 0;
	} else if (open && !press && (uint32_t)g_frame % 60)
		return;
	uintptr_t inventory = stats_inventory();
	int64_t cash = -1, bank = -1;
	if (inventory) {
		cash = stats_balance(inventory, ST_WALLET);
		bank = stats_balance(inventory, 0x545aa73a) + stats_balance(inventory, 0x3cc9bcdc);
	}
	money_append(g_stCashText, cash);
	money_append(g_stBankText, bank);
	if (love)
		text_append(number_append(g_stLoveText, *(int32_t*)(love + 0x17c)), " of 100");
	else
		text_append(g_stLoveText, "not available");
	if (!open) {
		if (love) g_stLove = *(int32_t*)(love + 0x17c);
	}
	open = true;
	++g_rev;
}
