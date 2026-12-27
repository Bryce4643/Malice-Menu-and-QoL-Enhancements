/* Friendly fire: everybody can be shot.  Two things stop it in the game: "is that a friend of mine", which the player is
 * always told no (stub_friend), and what a script gave a person to keep them alive, which goes from whoever the player
 * aims at.  Which checks there are is from Kerosene (MIT, restricted.cpp). */
#define COMPANION_LOCK 0x1cf /* config flag: health does not go below a line */
static void hurt_tick(void)
{
	static _Alignas(16) Entity cell;
	static int32_t looked;
	uintptr_t me = g_ffOn && !*(volatile uint32_t*)&g_args->stop ? *(uintptr_t*)(uintptr_t)GAME_LOCAL_PED_POINTER : 0;
	g_ffMe = me ? me : 1;
	if (!me || (g_frame - looked < 5 && g_frame >= looked)) return;
	looked = g_frame;
	uint64_t player = nat0(NATIVE_GET_PLAYER_INDEX), at = (uint64_t)(uintptr_t)&cell;
	cell = (Entity){{0, 0}};
	if (!(nat2(NATIVE_GET_ENTITY_PLAYER_IS_FREE_AIMING_AT, player, at) & 0xff)) {
		cell = (Entity){{0, 0}};
		if (!(nat2(NATIVE_GET_PLAYER_TARGET_ENTITY, player, at) & 0xff)) return;
	}
	Entity who = cell;
	if (!(who.slot[0] | who.slot[1]) || !(nat2(NATIVE_IS_ENTITY_A_PED, who.slot[0], who.slot[1]) & 1)) return;
	ped3(NATIVE_SET_ENTITY_CAN_BE_DAMAGED, who, 1);
	ped3(NATIVE_SET_ENTITY_INVINCIBLE, who, 0);
	nat_call(NATIVE_SET_ENTITY_PROOFS, (uint64_t[]){who.slot[0], who.slot[1], 0, 0}, 4);
	nat_call(NATIVE_SET_PED_CONFIG_FLAG, (uint64_t[]){who.slot[0], who.slot[1], COMPANION_LOCK, 0}, 4);
}
