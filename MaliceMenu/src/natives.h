#ifndef MALICE_NATIVES_H
#define MALICE_NATIVES_H

#include <stdint.h>
#include <stdbool.h>
#include <stddef.h>

/* ---- runtime image base (ASLR) ---------------------------------------
 * Ported to GTA VI PPSA01547 01.003.001 on PS5 firmware 14.23.  Unlike
 * 01.002.001, the main executable is mapped at a base that is randomised on
 * every launch, so a game address cannot be a compile-time constant.  Every
 * GAME_* and NATIVE_* macro therefore expands to MALICE_GAME_BASE plus the
 * address's eboot vaddr.  The loader discovers the base and passes it in
 * ControlBlock.game_base; menu_entry copies it here before anything else runs.
 */
extern uint64_t g_game_base;
#define MALICE_GAME_BASE g_game_base

/* GTA VI PPSA01547 01.003.001 direct-handler ABI. Arguments are 64-bit
 * slots, not source-level parameters: Entity values occupy two slots. */
typedef struct NativeCtx {
	const uint64_t* args;     /* 0x00 */
	void* result;             /* 0x08 */
	int32_t arg_count;        /* 0x10: slot count */
	uint32_t data_count;      /* 0x14: cleared by the menu */
	unsigned char data[0x30]; /* 0x18: zeroed context scratch */
} NativeCtx;

_Static_assert(offsetof(NativeCtx, args) == 0x00, "native args offset");
_Static_assert(offsetof(NativeCtx, result) == 0x08, "native result offset");
_Static_assert(offsetof(NativeCtx, arg_count) == 0x10, "native count offset");
_Static_assert(offsetof(NativeCtx, data_count) == 0x14, "native data count offset");
_Static_assert(offsetof(NativeCtx, data) == 0x18, "native scratch offset");
_Static_assert(sizeof(NativeCtx) == 0x48, "native context size");

typedef struct NativeResult {
	uint64_t slot[4];
} NativeResult;
typedef struct NativeVector3 {
	float x, y, z, w;
} NativeVector3;

/* Result storage is 32 zeroed bytes, sufficient for the observed results.
 * In particular, do not use nat_call for a two-slot Entity result. */
static inline NativeResult nat_result(uintptr_t handler, const uint64_t* args, int n)
{
	uint64_t empty_args[4] = {0};
	NativeResult result = {{0}};
	NativeCtx ctx = {.args = args ? args : empty_args, .result = &result, .arg_count = n};
	((void (*)(NativeCtx*))handler)(&ctx);
	return result;
}
static inline uint64_t nat_call(uintptr_t handler, const uint64_t* args, int n)
{
	return nat_result(handler, args, n).slot[0];
}
static inline uint64_t nat0(uintptr_t h)
{
	return nat_call(h, NULL, 0);
}
static inline uint64_t nat1(uintptr_t h, uint64_t a)
{
	return nat_call(h, (uint64_t[]){a}, 1);
}
static inline uint64_t nat2(uintptr_t h, uint64_t a, uint64_t b)
{
	return nat_call(h, (uint64_t[]){a, b}, 2);
}
static inline uint64_t nat3(uintptr_t h, uint64_t a, uint64_t b, uint64_t c)
{
	return nat_call(h, (uint64_t[]){a, b, c}, 3);
}
static inline uint64_t nat4(uintptr_t h, uint64_t a, uint64_t b, uint64_t c, uint64_t d)
{
	return nat_call(h, (uint64_t[]){a, b, c, d}, 4);
}
static inline uint64_t nat5(uintptr_t h, uint64_t a, uint64_t b, uint64_t c, uint64_t d, uint64_t e)
{
	return nat_call(h, (uint64_t[]){a, b, c, d, e}, 5);
}
static inline uint64_t nat6(uintptr_t h, uint64_t a, uint64_t b, uint64_t c, uint64_t d, uint64_t e, uint64_t f)
{
	return nat_call(h, (uint64_t[]){a, b, c, d, e, f}, 6);
}

/* The menu puts the IEEE binary32 bits in the low half of a zeroed slot. */
static inline uint64_t nat_float(float value)
{
	union {
		float f;
		uint32_t u;
	} bits = {.f = value};
	return bits.u;
}
static inline float nat_as_float(uint64_t value)
{
	union {
		uint32_t u;
		float f;
	} bits = {.u = (uint32_t)value};
	return bits.f;
}
/* This build's handler writes four contiguous floats directly to result;
 * there is no post-call vector fixup at the observed menu call sites. */
static inline NativeVector3 nat_vec3(uintptr_t handler, const uint64_t* args, int n)
{
	union {
		NativeResult raw;
		NativeVector3 vector;
	} result;
	result.raw = nat_result(handler, args, n);
	return result.vector;
}

#define NATIVE_0x61E3F9C208A4F29D (MALICE_GAME_BASE + UINT64_C(0x6a0f2b0))    /* 0x61E3F9C208A4F29D: () -> Any */
#define NATIVE_GET_VEHICLE_PED_IS_IN (MALICE_GAME_BASE + UINT64_C(0x6a10cc0)) /* 0xE5D157829F6B52FE: (Entity ped, BOOL includeLast) -> Entity */
#define NATIVE_SET_CLOCK_TIME                                                                                          \
	(MALICE_GAME_BASE + UINT64_C(0x6a35f90)) /* 0x04D21127C5AD3A60: (int hour, int minute, int second, BOOL fireEvent) -> void */
#define NATIVE_GET_ENTITY_COORDS (MALICE_GAME_BASE + UINT64_C(0x6a7eb20))     /* 0x6C660BB25792A0F9: (Entity p0, BOOL alive) -> Vector3 */
#define NATIVE_SET_ENTITY_INVINCIBLE (MALICE_GAME_BASE + UINT64_C(0x6a85440)) /* 0x3BD903475A3C78C9: (Entity p0, BOOL toggle) -> void */
#define NATIVE_0xEC63BA54940423B9 (MALICE_GAME_BASE + UINT64_C(0x6a95520))    /* 0xEC63BA54940423B9: () -> Any */
#define NATIVE_0xA3DF0FC3F6E71CA9 (MALICE_GAME_BASE + UINT64_C(0x6a96a20))    /* 0xA3DF0FC3F6E71CA9: () -> Any */
#define NATIVE_0x9F47B86CD5A28148 (MALICE_GAME_BASE + UINT64_C(0x6aa0dd0))    /* 0x9F47B86CD5A28148: () -> Any */
#define NATIVE_0xC55C0C33D58CEC75 (MALICE_GAME_BASE + UINT64_C(0x6aa1140))    /* 0xC55C0C33D58CEC75: () -> Any */
#define NATIVE_0x29CB6E04F1C0B50D (MALICE_GAME_BASE + UINT64_C(0x6aa5810))    /* 0x29CB6E04F1C0B50D: () -> Any */
#define NATIVE_0xDF6B189FEBC2F881 (MALICE_GAME_BASE + UINT64_C(0x6aa9110))    /* 0xDF6B189FEBC2F881: () -> Any */
#define NATIVE_0x3AB3C0C80248B363 (MALICE_GAME_BASE + UINT64_C(0x6aa99f0))    /* 0x3AB3C0C80248B363: () -> Any */
#define NATIVE_0x33E80177B03DA5B6 (MALICE_GAME_BASE + UINT64_C(0x6acee10))    /* 0x33E80177B03DA5B6: () -> Any */
#define NATIVE_0xFCB8DFE9665755DB (MALICE_GAME_BASE + UINT64_C(0x6acff50))    /* 0xFCB8DFE9665755DB: () -> Any */
#define NATIVE_0x8D7FC24751107432 (MALICE_GAME_BASE + UINT64_C(0x6ad1010))    /* 0x8D7FC24751107432: () -> Any */
#define NATIVE_0xF3C87E2F9F2FF6B1 (MALICE_GAME_BASE + UINT64_C(0x6ad1110))    /* 0xF3C87E2F9F2FF6B1: (Any out) -> void */
#define NATIVE_0x702229C7017811F7 (MALICE_GAME_BASE + UINT64_C(0x6ad1340))    /* 0x702229C7017811F7: () -> Any */
#define NATIVE_0x015459341C6A1F83 (MALICE_GAME_BASE + UINT64_C(0x6ad3970))    /* 0x015459341C6A1F83: () -> Any */
#define NATIVE_0xB50C7619AE6B8700 (MALICE_GAME_BASE + UINT64_C(0x6ad49c0))    /* 0xB50C7619AE6B8700: (Entity ped, Hash requestHandle) -> void */
#define NATIVE_0x720E1FEEB8C2F549 (MALICE_GAME_BASE + UINT64_C(0x6ae61a0))    /* 0x720E1FEEB8C2F549: () -> Any */
#define NATIVE_0x01F6A4A5A6E8B0E5 (MALICE_GAME_BASE + UINT64_C(0x6ae6dc0))    /* 0x01F6A4A5A6E8B0E5: (Hash weather, Any p1) -> void */
#define NATIVE_0xECE1B51627A201A3 (MALICE_GAME_BASE + UINT64_C(0x6aed660))    /* 0xECE1B51627A201A3: () -> Any */
#define NATIVE_0x2BA240376BEA9F2D (MALICE_GAME_BASE + UINT64_C(0x6af7530))    /* 0x2BA240376BEA9F2D: () -> Any */
#define NATIVE_0xA3B96F8F322C9361 (MALICE_GAME_BASE + UINT64_C(0x6af7ea0))    /* 0xA3B96F8F322C9361: () -> Any */
#define NATIVE_0x4097FE9742C2CC15 (MALICE_GAME_BASE + UINT64_C(0x6af8030))    /* 0x4097FE9742C2CC15: () -> Any */
#define NATIVE_0x11D6124E121B891A (MALICE_GAME_BASE + UINT64_C(0x6b4eae0))    /* 0x11D6124E121B891A: () -> Any */
#define NATIVE_0x066C9A3A33F10EBF (MALICE_GAME_BASE + UINT64_C(0x6b50990))    /* 0x066C9A3A33F10EBF: () -> Any */
#define NATIVE_SET_PED_CONFIG_FLAG (MALICE_GAME_BASE + UINT64_C(0x6b5be00))   /* 0x40BE3B9CE6EC01B3: (Entity ped, int flagId, BOOL p2) -> void */
#define NATIVE_PLAYER_PED_ID (MALICE_GAME_BASE + UINT64_C(0x6b98eb0))         /* 0x6471F11FF69D8A77: () -> Entity */
#define NATIVE_0xDA47D31E9BE29968 (MALICE_GAME_BASE + UINT64_C(0x6b99070))    /* 0xDA47D31E9BE29968: () -> Any */
#define NATIVE_IS_CUTSCENE_PLAYING (MALICE_GAME_BASE + UINT64_C(0x6a1aac0))           /* 0x5729033625EDA6F2: () -> BOOL */
#define NATIVE_IS_PLAYER_SWITCH_IN_PROGRESS (MALICE_GAME_BASE + UINT64_C(0x6bf0810))  /* 0xAD6886E212DF34E0: () -> BOOL */
#define NATIVE_IS_SCREEN_FADED_OUT (MALICE_GAME_BASE + UINT64_C(0x6a3a9e0))           /* 0x20D007B80AB8D37F: () -> BOOL */
#define NATIVE_CHANGE_PLAYER_PED                                                                                       \
	(MALICE_GAME_BASE + UINT64_C(0x6b99480)) /* 0x0AB768C90340657C: (Any player, Entity ped, BOOL p2, BOOL p3, BOOL p4) -> BOOL */
#define NATIVE_0xAEF704E212175383 (MALICE_GAME_BASE + UINT64_C(0x6be9460)) /* 0xAEF704E212175383: () -> Any */
#define NATIVE_0x5CE1AA79C886F927 (MALICE_GAME_BASE + UINT64_C(0x6beadf0)) /* 0x5CE1AA79C886F927: () -> Any */
#define NATIVE_0x1B6C104179335083 (MALICE_GAME_BASE + UINT64_C(0x6beb230)) /* 0x1B6C104179335083: () -> Any */
#define NATIVE_0x622A2E49ED7C4747 (MALICE_GAME_BASE + UINT64_C(0x6beb4f0)) /* 0x622A2E49ED7C4747: () -> Any */
#define NATIVE_0xAF2E76B07C5728E9 (MALICE_GAME_BASE + UINT64_C(0x6bebce0)) /* 0xAF2E76B07C5728E9: () -> Any */
#define NATIVE_0x99BABF1DDA091077 (MALICE_GAME_BASE + UINT64_C(0x6bec880)) /* 0x99BABF1DDA091077: () -> Any */
#define NATIVE_0xF848F103C6D37271 (MALICE_GAME_BASE + UINT64_C(0x6beca20)) /* 0xF848F103C6D37271: (Hash model) -> Any */
#define NATIVE_REQUEST_MODEL (MALICE_GAME_BASE + UINT64_C(0x6becba0))      /* 0x9DB903CF05D701C5: (Hash model) -> void */
#define NATIVE_IS_ENTITY_A_PED (MALICE_GAME_BASE + UINT64_C(0x6a7ccc0)) /* 0xD225B15A307E896E: (Entity) -> BOOL */
#define NATIVE_GET_PLAYER_INDEX (MALICE_GAME_BASE + UINT64_C(0x6b99230)) /* 0x26A8372BB81C7A4F: () -> int */
#define NATIVE_GET_ENTITY_PLAYER_IS_FREE_AIMING_AT (MALICE_GAME_BASE + UINT64_C(0x6ba16a0)) /* 0xF47CF152597E83EE: (int player, Entity* out) -> BOOL */
#define NATIVE_GET_PLAYER_TARGET_ENTITY (MALICE_GAME_BASE + UINT64_C(0x6b9c9a0)) /* 0x6637598F5199C222: (int player, Entity* out) -> BOOL */
#define NATIVE_SET_ENTITY_CAN_BE_DAMAGED (MALICE_GAME_BASE + UINT64_C(0x6a87420)) /* 0x46F179E0F2F92ADD: (Entity, BOOL) -> void */
#define NATIVE_SET_ENTITY_PROOFS (MALICE_GAME_BASE + UINT64_C(0x6a802d0)) /* 0x9076F4470511F663: (Entity, int proofs, BOOL) -> void */
#define NATIVE_IS_MODEL_A_PED (MALICE_GAME_BASE + UINT64_C(0x6bed140))     /* 0x292E82253C0F6216: (Hash model) -> Any */
#define NATIVE_IS_MODEL_A_VEHICLE (MALICE_GAME_BASE + UINT64_C(0x6bed8a0)) /* 0xD21824F5CAB09D98: (Hash model) -> Any */
#define NATIVE_0xD742B065B5269106 (MALICE_GAME_BASE + UINT64_C(0x6bf1680)) /* 0xD742B065B5269106: () -> Any */
#define NATIVE_0x34DBCCABDC3002B3 (MALICE_GAME_BASE + UINT64_C(0x6bf7c70)) /* 0x34DBCCABDC3002B3: () -> Any */
#define NATIVE_0x0AEFBBF666EBA88C (MALICE_GAME_BASE + UINT64_C(0x6c2a8c0)) /* 0x0AEFBBF666EBA88C: () -> Any */
#define NATIVE_0xDBAB40D05DCF1C47 (MALICE_GAME_BASE + UINT64_C(0x6c2abd0)) /* 0xDBAB40D05DCF1C47: () -> Any */
#define NATIVE_0x4B9BA7B224E42F80 (MALICE_GAME_BASE + UINT64_C(0x6c33be0)) /* 0x4B9BA7B224E42F80: () -> Any */
#define NATIVE_0xD462AAF772414BFB (MALICE_GAME_BASE + UINT64_C(0x6c6dc50)) /* 0xD462AAF772414BFB: () -> Any */
#define NATIVE_0xD884BE07200F2BE8 (MALICE_GAME_BASE + UINT64_C(0x6c7d620)) /* 0xD884BE07200F2BE8: () -> Any */
#define NATIVE_0x2138E9FF1666FAAD (MALICE_GAME_BASE + UINT64_C(0x6c7d700)) /* 0x2138E9FF1666FAAD: () -> Any */
#define NATIVE_0xE1CEBD1DD4CBAE05 (MALICE_GAME_BASE + UINT64_C(0x6c8f880)) /* 0xE1CEBD1DD4CBAE05: () -> Any */
#define NATIVE_0x64F3F1110638A77E (MALICE_GAME_BASE + UINT64_C(0x6cace10)) /* 0x64F3F1110638A77E: () -> Any */
#define NATIVE_0xF8D9720AB9633C40 (MALICE_GAME_BASE + UINT64_C(0x6caf590)) /* 0xF8D9720AB9633C40: (Entity veh, int token) -> void */
#define NATIVE_0x116EA2F58A73CB9F (MALICE_GAME_BASE + UINT64_C(0x6cb9db0)) /* 0x116EA2F58A73CB9F: () -> Any */
#define NATIVE_0x4696A1E656B0C1F5 (MALICE_GAME_BASE + UINT64_C(0x6cbab40)) /* 0x4696A1E656B0C1F5: () -> Any */
#define NATIVE_0xBAF45734DD937C4E (MALICE_GAME_BASE + UINT64_C(0x6cbc280)) /* 0xBAF45734DD937C4E: (Entity veh, int token) -> void */
#define NATIVE_0xCAEF901A142F5B16 (MALICE_GAME_BASE + UINT64_C(0x6cc6250)) /* 0xCAEF901A142F5B16: () -> Any */
#define NATIVE_0xFE1F80AD8D9CCCDA (MALICE_GAME_BASE + UINT64_C(0x6cce300)) /* 0xFE1F80AD8D9CCCDA: () -> Any */
#define NATIVE_0x6641A3E95C5A9BCF (MALICE_GAME_BASE + UINT64_C(0x6ccea90)) /* 0x6641A3E95C5A9BCF: (Entity veh, int preset) -> void */

#endif
