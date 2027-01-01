---@meta
-- NETWORK: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@return integer
function game.GET_NETWORK_TIME() end

---@return integer
function game.GET_NETWORK_TIME_ACCURATE() end

---@param p0 integer
---@param p1 integer
---@return integer
function game.GET_TIME_DIFFERENCE(p0, p1) end

---@param p0 any
---@param p1 any
---@return boolean
---@return any ...
function game.NETWORK_ARE_HANDLES_THE_SAME(p0, p1) end

---@return integer
function game.NETWORK_CAN_BAIL() end

---@return integer
function game.NETWORK_CHECK_ACCESS_AND_ALERT_IF_FAIL() end

---@param p0 malice.Thing
---@return integer
function game.NETWORK_GET_ENTITY_IS_NETWORKED(p0) end

---@param p0 any
---@return any ...
function game.NETWORK_GET_LOCAL_HANDLE(p0) end

---@param p0 any
---@return integer
---@return any ...
function game.NETWORK_GET_PLAYER_FROM_GAMER_HANDLE(p0) end

---@param p0 malice.Thing
---@return boolean
function game.NETWORK_GET_PLAYER_INDEX_FROM_PED(p0) end

---@return integer
function game.NETWORK_GET_THIS_SCRIPT_IS_NETWORK_SCRIPT() end

---@param p0 integer
---@param p1 any
---@return any ...
function game.NETWORK_HANDLE_FROM_FRIEND(p0, p1) end

---@param p0 any
---@param p1 integer
---@return any ...
function game.NETWORK_HANDLE_FROM_MEMBER_ID(p0, p1) end

---@param p0 any
---@param p1 any
---@return any ...
function game.NETWORK_HANDLE_FROM_PLAYER(p0, p1) end

---@param p0 any
---@param p1 integer
---@return any ...
function game.NETWORK_HANDLE_FROM_USER_ID(p0, p1) end

---@param p0 any
---@return integer
---@return any ...
function game.NETWORK_HASH_FROM_GAMER_HANDLE(p0) end

---@return boolean
function game.NETWORK_HAS_AGE_RESTRICTIONS() end

---@param p0 malice.Thing
---@return integer
function game.NETWORK_HAS_CONTROL_OF_NETWORK_ID(p0) end

---@param p0 any
---@return boolean
---@return any ...
function game.NETWORK_IS_HANDLE_VALID(p0) end

---@return integer
function game.NETWORK_IS_HOST_OF_THIS_SCRIPT() end

---@param p0 integer
---@return boolean
function game.NETWORK_IS_PLAYER_ACTIVE(p0) end

---@param p0 integer
---@return boolean
function game.NETWORK_IS_PLAYER_A_PARTICIPANT(p0) end

---@param p0 integer
---@return boolean
function game.NETWORK_IS_PLAYER_INDEX_VALID(p0) end

---@param p0 malice.Thing
function game.NETWORK_REQUEST_CONTROL_OF_NETWORK_ID(p0) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 integer
---@param p3 boolean
---@param p4 malice.Thing
---@param p5 boolean
function game.NETWORK_RESURRECT_LOCAL_PLAYER(p0, p1, p2, p3, p4, p5) end

---@param p0 boolean
function game.NETWORK_SET_SCRIPT_READY_FOR_EVENTS(p0) end

---@param p0 integer
function game.NETWORK_SPAWN_CONFIG_SET_FLAGS(p0) end

---@param p0 number
function game.NETWORK_SPAWN_CONFIG_SET_GROUND_TO_ROOT_OFFSET(p0) end

---@param p0 integer|string
---@param p1 number
function game.NETWORK_SPAWN_CONFIG_SET_TUNING_FLOAT(p0, p1) end

---@param p0 integer|string
---@param p1 integer|string
---@param p2 boolean
---@return boolean
function game.NETWORK_TRY_ACCESS_TUNABLE_BOOL_HASH(p0, p1, p2) end

---@param p0 integer|string
---@param p1 integer|string
---@param p2 integer
---@return integer
function game.NETWORK_TRY_ACCESS_TUNABLE_INT_HASH(p0, p1, p2) end

---@param p0 malice.Thing
function game.NETWORK_UNREGISTER_NETWORKED_ENTITY(p0) end

---@param p0 malice.Thing
function game.NETWORK_USE_LOGARITHMIC_BLENDING_THIS_FRAME(p0) end

function game.RELEASE_ALL_COMMERCE_ITEM_IMAGES() end

---@param p0 any
---@param p1 any
---@return any ...
function game.REMOVE_ALL_STICKY_BOMBS_FROM_ENTITY(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_NETWORK_ID_EXISTS_ON_ALL_MACHINES(p0, p1) end

---@param p0 number
function game._0x0434E92F06C192B2(p0) end

function game._0x075D4E7737AA2C14() end

---@param p0 boolean
function game._0x07B414C1EA578383(p0) end

---@param p0 any
---@return any ...
function game._0x086F87AEE620131E(p0) end

---@param p0 malice.Thing
function game._0x110CC45544E1373D(p0) end

---@param p0 any
---@return any ...
function game._0x12B59CE98E74147F(p0) end

---@param p0 any
---@param p1 any
---@return any ...
function game._0x16F673F7EF8D8444(p0, p1) end

---@return boolean
function game._0x1BBE0783347BF462() end

---@param p0 malice.Thing
function game._0x2B84C7B230DC54A4(p0) end

---@param p0 number
function game._0x2C2F8EDD73C80E8F(p0) end

---@return integer
function game._0x3BCD389ECE902BE9() end

---@param p0 any
---@param p1 any
---@return any ...
function game._0x3F5312683BF8A426(p0, p1) end

---@param p0 integer
---@return boolean
function game._0x528F0329465B2DE0(p0) end

---@param p0 number
function game._0x5A73D8FC1A9CBB6E(p0) end

---@param p0 boolean
---@param p1 any
---@param p2 integer
---@return boolean
---@return any ...
function game._0x5FC24D5E36ADEC2C(p0, p1, p2) end

---@return integer
function game._0x68F3A3FA45CE9514() end

---@param p0 integer
function game._0x6C9D7ED984C00D2E(p0) end

---@param p0 integer
---@return integer
function game._0x72C7F66A4407ABB9(p0) end

---@param p0 any
---@param p1 boolean
---@return integer
---@return any ...
function game._0x7CA254F9DFD62ED1(p0, p1) end

---@param p0 integer
function game._0x80B8CBB6ACCA7A53(p0) end

---@param p0 integer
function game._0x865ECCD833FB256E(p0) end

---@param p0 integer
---@return integer
function game._0x8DA7CBB0391AC350(p0) end

function game._0x948D6884F406F344() end

---@param p0 integer
---@return integer
function game._0x98DD817C6CDB3EDC(p0) end

---@param p0 malice.Vec
function game._0x9949A125D979426A(p0) end

---@param p0 malice.Thing
---@return number
function game._0xA080DE528DD57632(p0) end

---@param p0 any
---@return any ...
function game._0xB156FF787B8057AC(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 number
function game._0xB29ADB63B686DF13(p0, p1, p2) end

---@param p0 any
---@param p1 any
---@param p2 any
---@return any ...
function game._0xB84489C0821288C7(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
function game._0xC0451B94F722C6BE(p0, p1) end

---@param p0 integer
---@param p1 boolean
---@param p2 number
---@param p3 integer
---@param p4 integer
function game._0xC40F157BEC0A6D03(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 boolean
---@param p2 integer
---@param p3 integer
function game._0xE0ACE4E7BFA22104(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0xE3A87DD4FB9152ED(p0, p1) end

---@param p0 any
---@param p1 any
---@return integer
---@return any ...
function game._0xE469432E8083F500(p0, p1) end

---@param p0 number
function game._0xE7D5CA98441B87C8(p0) end

---@param p0 integer
---@return boolean
function game._0xEADE61AC0844F396(p0) end

function game._0xF0DFFDE059C1B0FA() end

---@param p0 malice.Thing
---@param p1 number
---@param p2 number
function game._0xF790D5CA9BC464E8(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0xF97551FBB528A0AE(p0, p1) end

---@return integer
function game._0xFABC43C22287F902() end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return any ...
function game._0xFCD1F30D09AB4611(p0, p1, p2) end

---@param p0 malice.Thing
---@return integer
function game._NETWORK_GET_PLAYER_OWNER_OF_NETWORK_ID(p0) end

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
---@return any ...
function game._NETWORK_RESURRECT_LOCAL_PLAYER_2(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11) end

---@param p0 integer
function game._NETWORK_SPAWN_CONFIG_SET_LEVEL_WATER_DEPTH(p0) end
