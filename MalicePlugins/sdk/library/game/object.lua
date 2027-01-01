---@meta
-- OBJECT: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 malice.Thing
---@param p1 boolean
function game.BLOCK_PICKUP_FROM_PLAYER_COLLECTION(p0, p1) end

---@param p0 integer|string
---@param p1 malice.Vec
---@param p2 integer|string
---@param p3 integer
---@param p4 boolean
---@param p5 integer|string
---@param p6 integer
---@param p7 number
---@param p8 malice.Thing
---@param p9 integer
---@return malice.Thing
function game.CREATE_PICKUP(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9) end

---@param p0 any
---@return any ...
function game.DELETE_OBJECT(p0) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 integer|string
---@param p3 boolean
---@return boolean
function game.DOES_OBJECT_OF_TYPE_EXIST_AT_COORDS(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@return boolean
function game.DOES_PICKUP_EXIST(p0) end

---@param p0 malice.Thing
---@return boolean
function game.DOES_PICKUP_OBJECT_EXIST(p0) end

---@param p0 any
---@return boolean
---@return any ...
function game.DOOR_SYSTEM_GET_IS_PHYSICS_LOADED(p0) end

---@param p0 malice.Thing
function game.FIX_OBJECT_FRAGMENT(p0) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 integer|string
---@param p3 boolean
---@param p4 boolean
---@param p5 boolean
---@return malice.Thing
function game.GET_CLOSEST_OBJECT_OF_TYPE(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
---@return number
function game.GET_OBJECT_FRAGMENT_DAMAGE_HEALTH(p0, p1, p2) end

---@param p0 malice.Thing
---@return integer
function game.GET_OBJECT_TINT_INDEX(p0) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 malice.Vec
---@return malice.Vec
function game.GET_OFFSET_FROM_COORD_AND_HEADING_IN_WORLD_COORDS(p0, p1, p2) end

---@param p0 malice.Thing
---@return malice.Thing
function game.GET_PICKUP_OBJECT(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game.HAS_OBJECT_BEEN_BROKEN(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.HIDE_PORTABLE_PICKUP_WHEN_DETACHED(p0, p1) end

---@param p0 integer|string
---@return boolean
function game.IS_DOOR_CLOSED(p0) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 malice.Vec
---@param p3 number
---@param p4 boolean
---@param p5 boolean
---@return boolean
function game.IS_POINT_IN_ANGLED_AREA(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
function game.ONLY_CLEAN_UP_OBJECT_WHEN_OUT_OF_RANGE(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
---@return boolean
function game.PLACE_OBJECT_ON_GROUND_PROPERLY(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
function game.PREVENT_COLLECTION_OF_PORTABLE_PICKUP(p0, p1, p2) end

---@param p0 any
---@return any ...
function game.REMOVE_OBJECT_HIGH_DETAIL_MODEL(p0) end

---@param p0 malice.Thing
function game.REMOVE_PICKUP(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_ACTIVATE_OBJECT_PHYSICS_AS_SOON_AS_IT_IS_UNFROZEN(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_CUTSCENES_WEAPON_FLASHLIGHT_ON_THIS_FRAME(p0, p1) end

---@param p0 malice.Vec
---@param p1 number
function game.SET_FORCE_OBJECT_THIS_FRAME(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_OBJECT_ALLOW_LOW_LOD_BUOYANCY(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_OBJECT_FORCE_VEHICLES_TO_AVOID(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_OBJECT_GLOW_IN_SAME_TEAM(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 number
---@param p3 malice.Vec
---@param p4 malice.Vec
---@param p5 number
---@param p6 number
---@param p7 number
function game.SET_OBJECT_PHYSICS_PARAMS(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_OBJECT_SPEED_BOOST_AMOUNT(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_OBJECT_TAKES_DAMAGE_FROM_COLLIDING_WITH_BUILDINGS(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_OBJECT_TARGETTABLE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game.SET_OBJECT_TINT_INDEX(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_PICKUP_NOT_LOOTABLE(p0, p1) end

---@param p0 any
---@param p1 malice.Vec
---@param p2 boolean
---@param p3 boolean
---@param p4 any
---@param p5 boolean
---@param p6 boolean
---@param p7 integer
---@param p8 any
---@param p9 integer
---@return integer
---@return any ...
function game.VI_CREATE_OBJECT_ASYNC(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x022B466821EE9130(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x025CAFF2ACF09065(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x0BEF5D03B6EBC651(p0) end

---@param p0 integer
---@return integer
function game._0x0C0E746EFC703F7D(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x0FF370C83441E757(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0x19A0C5033BDC7EBE(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x1CA2A6463CAA602A(p0, p1) end

---@param p0 boolean
function game._0x214E627E7B9B21F8(p0) end

---@param p0 any
---@return integer
---@return any ...
function game._0x24F3F576C9731D15(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x263424AFBCBFBE12(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 any
---@param p3 boolean
---@return any ...
function game._0x26EA3D1B72750F90(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@return boolean
function game._0x296D6A052E6AD739(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x2B4E089BA69A7F64(p0, p1) end

---@param p0 integer|string
function game._0x2C0B666F97C78603(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x2C5AF4C43264E58B(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game._0x30B517F0D9A361B2(p0, p1) end

---@param p0 malice.Thing
function game._0x37FAB8C8CE7F39E4(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x3A5FF20611E0852E(p0, p1) end

---@param p0 integer|string
---@param p1 any
---@return any ...
function game._0x3A790A69AA5B1055(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x3C83482294263CEA(p0, p1) end

---@param p0 integer|string
---@param p1 malice.Thing
---@param p2 any
---@return any ...
function game._0x424FA48F4E6D5D82(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game._0x47A38E27535068A9(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 integer
function game._0x48F4E68CB83A49BF(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@param p3 boolean
---@return boolean
---@return any ...
function game._0x5A8349804CB73DEB(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 number
function game._0x5E4DAB1B523144E7(p0, p1) end

---@return boolean
function game._0x62A9BE8131B3751D() end

---@param p0 malice.Thing
function game._0x63F2CFDEDA1DC8D3(p0) end

---@return boolean
function game._0x6AA98A5ECE88B9C7() end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x6CAF7C79B4758F44(p0, p1) end

---@param p0 integer
---@return integer
function game._0x6EDBDCC629CCFFFE(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x72B6A7519D066200(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x73F81ED2B2C0D074(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 integer
function game._0x76F4E17736ADDD93(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
---@param p3 boolean
function game._0x78CF3C612952D30F(p0, p1, p2, p3) end

function game._0x7ACB8F8EAA69A1D7() end

---@param p0 malice.Thing
---@return integer
function game._0x82ED7FBC8826B3C3(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x86136ED3E98E15B0(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x8E1A2837A38068D9(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
function game._0x90BBF18029130F9D(p0, p1, p2) end

function game._0x942DD628601D9452() end

---@param p0 malice.Thing
---@return integer
function game._0x94DEE5E8B9DAF941(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x95B2FC8B4221753B(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 number
function game._0x95D8CC32BFAFCE0B(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@return boolean
function game._0x99AA091336E23A77(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x9EA506425251CEF5(p0, p1) end

---@param p0 integer
---@return boolean
function game._0x9F27FDEB59666A81(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xA1ECCE88F4CC110F(p0) end

---@param p0 integer|string
---@param p1 boolean
function game._0xA22ED4904073E43C(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
function game._0xADD7D9C0205EDC80(p0, p1) end

---@param p0 boolean
function game._0xC3144654613674A9(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return any ...
function game._0xC324BB1B5ACEEFBB(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 number
function game._0xCC3E4B57B7CE42AB(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 number
---@param p3 boolean
---@return boolean
function game._0xD6344483D0CD661B(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@return boolean
function game._0xE2EB7E2EB1B8BA6C(p0) end

---@param p0 malice.Thing
---@return integer
function game._0xED5232186B69FB6C(p0) end

---@param p0 integer
---@return integer
function game._0xF136C94E1547734E(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 boolean
function game._0xF96D5A8E41EFEA9D(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xFB2F78A04FC0C8EE(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xFC9F28BE7220A67E(p0) end

---@param p0 malice.Vec
---@param p1 malice.Vec
---@param p2 malice.Vec
---@return malice.Vec
function game._0xFD99EB6F2171EFEA(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
function game._DAMAGE_OBJECT_FRAGMENT_BY_INDEX(p0, p1) end

---@param p0 integer|string
---@param p1 integer
---@return boolean
function game._DOOR_SYSTEM_CHECK_ACTION_FLAG(p0, p1) end

---@param p0 any
---@return any ...
function game._DOOR_SYSTEM_CLEAR_FORCED_OPEN_PLAYER(p0) end

---@param p0 malice.Thing
---@param p1 number
function game._SET_OBJECT_BREAK_SCALE(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 boolean
function game._SET_OBJECT_BURN_LEVEL(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
function game._SET_OBJECT_INTERACTION_PRESET(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._SET_OBJECT_KICKABLE(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
function game._SET_OBJECT_TARGETTABLE_FOCUS(p0, p1, p2) end
