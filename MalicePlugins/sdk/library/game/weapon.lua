---@meta
-- WEAPON: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 malice.Thing
function game.CLEAR_PED_LAST_WEAPON_DAMAGE(p0) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 boolean
---@param p3 boolean
---@return any ...
function game.GET_BEST_PED_SHORTARM_GUID(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
---@return integer
function game.GET_BEST_PED_WEAPON(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game.GET_CURRENT_PED_VEHICLE_WEAPON(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 integer
---@param p3 boolean
---@return boolean
---@return any ...
function game.GET_CURRENT_PED_WEAPON(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
---@return malice.Thing
function game.GET_CURRENT_PED_WEAPON_ENTITY_INDEX(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 integer|string
---@return boolean
---@return any ...
function game.GET_MAX_AMMO(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer|string
---@return integer
function game.GET_MAX_AMMO_IN_CLIP(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
---@return integer
function game.GET_PED_AMMO_BY_TYPE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
---@return integer
function game.GET_PED_AMMO_TYPE_FROM_WEAPON(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 boolean
---@return boolean
function game.GET_PED_WEAPON_GUID_AT_ATTACH_POINT(p0, p1, p2, p3) end

---@param p0 integer|string
---@return integer
function game.GET_WEAPONTYPE_GROUP(p0) end

---@param p0 malice.Thing
---@return malice.Thing
function game.GET_WEAPON_OBJECT_FROM_PED(p0) end

---@param p0 malice.Thing
---@return integer
function game.GET_WEAPON_OBJECT_TINT_INDEX(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 integer
---@param p3 boolean
---@return boolean
function game.HAS_PED_GOT_WEAPON(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer|string
---@param p3 integer
---@return boolean
function game.HAS_VEHICLE_GOT_PROJECTILE_ATTACHED(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
function game.HIDE_PED_WEAPON_FOR_SCRIPTED_CUTSCENE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game.IS_PED_ARMED(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
---@return boolean
function game.IS_PED_CARRYING_WEAPON(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_WEAPON_READY_TO_SHOOT(p0) end

---@param p0 integer|string
---@return boolean
function game.IS_WEAPON_A_GUN(p0) end

---@param p0 integer|string
---@return boolean
function game.IS_WEAPON_MELEE_WEAPON(p0) end

---@param p0 integer|string
---@return boolean
function game.IS_WEAPON_PISTOL(p0) end

---@param p0 integer|string
---@return boolean
function game.IS_WEAPON_REPEATER(p0) end

---@param p0 integer|string
---@return boolean
function game.IS_WEAPON_REVOLVER(p0) end

---@param p0 integer|string
---@return boolean
function game.IS_WEAPON_RIFLE(p0) end

---@param p0 integer|string
---@return boolean
function game.IS_WEAPON_SHOTGUN(p0) end

---@param p0 integer|string
---@return boolean
function game.IS_WEAPON_VALID(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 integer
---@param p3 boolean
---@param p4 boolean
---@return malice.Thing
function game.MAKE_PED_DROP_WEAPON(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@return boolean
function game.MAKE_PED_RELOAD(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_ALLOW_ANY_WEAPON_DROP(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 integer
---@return boolean
function game.SET_AMMO_IN_CLIP(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer|string
---@return boolean
function game.SET_CURRENT_PED_VEHICLE_WEAPON(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 boolean
---@param p3 integer
---@param p4 boolean
---@param p5 boolean
---@param p6 integer
function game.SET_CURRENT_PED_WEAPON(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 boolean
---@param p3 integer
---@param p4 boolean
---@param p5 boolean
---@param p6 integer
---@return any ...
function game.SET_CURRENT_PED_WEAPON_BY_GUID(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 integer
---@param p3 integer|string
function game.SET_PED_AMMO_BY_TYPE(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 number
function game.SET_PED_CHANCE_OF_FIRING_BLANKS(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
---@param p3 boolean
function game.SET_PED_CURRENT_WEAPON_VISIBLE(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 malice.Vec
---@param p3 boolean
function game.SET_PED_DROPS_INVENTORY_WEAPON(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game.SET_PED_DROPS_WEAPONS_WHEN_DEAD(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 integer|string
function game.SET_PED_INFINITE_AMMO(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_PED_INFINITE_AMMO_CLIP(p0, p1) end

---@param p0 any
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 any
---@param p6 any
---@param p7 any
---@param p8 any
---@param p9 any
---@param p10 any
---@param p11 any
---@param p12 any
---@param p13 any
---@param p14 any
---@param p15 any
---@param p16 any
---@param p17 any
---@param p18 any
---@param p19 integer
---@return integer
---@return any ...
function game.VI_CREATE_WORLD_ITEM_ASYNC(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 any
---@param p6 any
---@param p7 any
---@param p8 integer
---@return integer
---@return any ...
function game.VI_GIVE_ITEM_TO_PED_ASYNC(p0, p1, p2, p3, p4, p5, p6, p7, p8) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x0BBE7D0D80981DB3(p0, p1) end

---@param p0 integer
---@return boolean
function game._0x0D4F891477B49152(p0) end

---@param p0 integer
---@return boolean
function game._0x0F57373710CB6546(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
function game._0x1ACCEB7BC3D619F5(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x1DCC2C16FEAFF6BF(p0, p1) end

---@param p0 integer
---@return boolean
function game._0x23E46AC6F4B2895F(p0) end

---@param p0 integer
---@return boolean
function game._0x265C17461535BA26(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 integer|string
function game._0x293DE5FCF74F740B(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x2B04D92D74EB602D(p0, p1) end

---@param p0 malice.Thing
function game._0x2D1DB6A23A7663B3(p0) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 integer|string
---@param p3 boolean
---@param p4 boolean
---@return any ...
function game._0x5BA70317CD6A8746(p0, p1, p2, p3, p4) end

---@param p0 integer
---@return boolean
function game._0x62B352DAB29E44CC(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x74A4D9418BADF123(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 boolean
---@param p3 boolean
---@return malice.Thing
---@return any ...
function game._0x857FC6ADF8EBF50C(p0, p1, p2, p3) end

---@param p0 integer
---@return boolean
function game._0x86E1DE5EAF482B6F(p0) end

---@param p0 integer
---@return boolean
function game._0xA3A19F618E10F58D(p0) end

---@param p0 integer
---@return boolean
function game._0xB83C8C83636098C5(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xB97496400434A90C(p0, p1) end

---@param p0 integer
---@return boolean
function game._0xC0BFA362BBC41735(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0xC498B5E24B6DE1D7(p0, p1) end

---@param p0 integer
---@return boolean
function game._0xC6F47CEF4B193234(p0) end

---@param p0 integer
---@return boolean
function game._0xC76FC0DF746C020C(p0) end

---@param p0 integer
---@return boolean
function game._0xD1DAA875D0BA4118(p0) end

---@param p0 integer
---@return boolean
function game._0xDC355DE13BB7DFB8(p0) end

---@param p0 integer
---@return boolean
function game._0xDCA728E5A6798C28(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xF73BB8B4588F1292(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xF7B925104D03C73F(p0, p1) end

---@param p0 integer
---@return boolean
function game._0xFE84299D7CB33EB1(p0) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 any
---@return boolean
---@return any ...
function game._GET_AMMO_IN_CLIP_BY_INVENTORY_UID(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 any
---@return integer
---@return any ...
function game._GET_AMMO_IN_PED_WEAPON_FROM_GUID(p0, p1) end

---@param p0 integer|string
---@return integer
function game._GET_AMMO_RECOMMENDED_TYPE_FOR_WEAPON(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 boolean
---@param p3 boolean
---@return integer
function game._GET_BEST_PED_WEAPON_IN_GROUP(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 any
---@param p3 boolean
---@return any ...
function game._GET_BEST_PED_WEAPON_IN_INVENTORY(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 any
---@return integer
---@return any ...
function game._GET_CURRENT_AMMO_TYPE_FROM_GUID(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return integer
function game._GET_CURRENT_PED_WEAPON_AMMO_TYPE(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._GET_DEFAULT_UNARMED_WEAPON_HASH(p0) end

---@param p0 malice.Thing
---@return integer
function game._GET_PED_CURRENT_HELD_WEAPON(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 integer|string
function game._GIVE_WEAPON_COLLECTION_TO_PED(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._HIDE_PED_WEAPONS(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game._IS_PED_CURRENT_WEAPON_HOLSTERED(p0) end

---@param p0 integer|string
---@return boolean
function game._IS_WEAPON_BINOCULARS(p0) end

---@param p0 integer|string
---@return boolean
function game._IS_WEAPON_KIT(p0) end

---@param p0 integer|string
---@return boolean
function game._IS_WEAPON_KIT_2(p0) end

---@param p0 integer|string
---@return boolean
function game._IS_WEAPON_KNIFE(p0) end

---@param p0 integer|string
---@return boolean
function game._IS_WEAPON_ONE_HANDED(p0) end

---@param p0 integer|string
---@return boolean
function game._IS_WEAPON_SILENT(p0) end

---@param p0 integer|string
---@return boolean
function game._IS_WEAPON_SNIPER(p0) end

---@param p0 integer|string
---@return boolean
function game._IS_WEAPON_THROWABLE(p0) end

---@param p0 integer|string
---@return boolean
function game._IS_WEAPON_TWO_HANDED(p0) end

---@param p0 malice.Thing
---@return boolean
function game._REFILL_AMMO_IN_CURRENT_PED_WEAPON(p0) end

---@param p0 malice.Thing
function game._REMOVE_ALL_PED_AMMO(p0) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 integer|string
---@return integer
---@return any ...
function game._REMOVE_WEAPON_FROM_PED_BY_GUID(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 integer|string
function game._SET_AMMO_TYPE_FOR_PED_WEAPON(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._SET_PED_WEAPON_ATTACH_POINT_VISIBILITY(p0, p1, p2) end
