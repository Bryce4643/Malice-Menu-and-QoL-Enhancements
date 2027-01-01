---@meta
-- MISC: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 malice.Vec
---@param p1 number
---@param p2 integer
function game.CLEAR_AREA(p0, p1, p2) end

function game.CLEAR_SCENARIO_SPAWN_HISTORY() end

function game.CLEAR_WEATHER_TYPE_PERSIST() end

---@param p0 integer
function game.DELETE_INCIDENT(p0) end

---@param p0 any
---@return any ...
function game.FIRE_SINGLE_BULLET(p0) end

function game.FORCE_LIGHTNING_FLASH() end

---@return number
function game.GET_CITY_DENSITY() end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 number
---@param p3 any
---@param p4 boolean
---@param p5 boolean
---@return boolean
---@return any ...
function game.GET_COORDS_OF_PROJECTILE_TYPE_WITHIN_DISTANCE(p0, p1, p2, p3, p4, p5) end

---@param p0 any
---@param p1 any
---@param p2 any
---@return any ...
function game.GET_CURR_WEATHER_STATE(p0, p1, p2) end

---@param p0 integer|string
---@param p1 any
---@param p2 any
---@return any ...
function game.GET_MODEL_DIMENSIONS(p0, p1, p2) end

---@return integer
function game.GET_NEXT_WEATHER_TYPE_HASH_NAME() end

---@return integer
function game.GET_PREV_WEATHER_TYPE_HASH_NAME() end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 number
---@param p3 any
---@param p4 any
---@param p5 boolean
---@param p6 boolean
---@return boolean
---@return any ...
function game.GET_PROJECTILE_OF_PROJECTILE_TYPE_WITHIN_DISTANCE(p0, p1, p2, p3, p4, p5, p6) end

---@return number
function game.GET_RAIN_LEVEL() end

---@return integer
function game.GET_REAL_WORLD_TIME() end

---@return number
function game.GET_SNOW_LEVEL() end

---@return number
function game.GET_WIND_SPEED() end

---@param p0 malice.Vec
---@param p1 number
---@param p2 boolean
---@param p3 boolean
---@return boolean
function game.HAS_BULLET_IMPACTED_IN_AREA(p0, p1, p2, p3) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 boolean
---@return boolean
function game.IS_BULLET_IN_AREA(p0, p1, p2) end

---@param p0 integer
---@param p1 boolean
---@return boolean
function game.IS_INCIDENT_VALID(p0, p1) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 boolean
---@param p3 boolean
---@param p4 boolean
---@param p5 boolean
---@param p6 boolean
---@param p7 malice.Thing
---@param p8 boolean
---@return boolean
function game.IS_POSITION_OCCUPIED(p0, p1, p2, p3, p4, p5, p6, p7, p8) end

---@param p0 malice.Vec
---@param p1 malice.Vec
---@param p2 boolean
---@return boolean
function game.IS_PROJECTILE_IN_AREA(p0, p1, p2) end

---@param p0 malice.Vec
---@param p1 malice.Vec
---@param p2 integer|string
---@param p3 boolean
---@return boolean
function game.IS_PROJECTILE_TYPE_IN_AREA(p0, p1, p2, p3) end

---@param p0 malice.Vec
---@param p1 integer|string
---@param p2 number
---@param p3 boolean
---@return boolean
function game.IS_PROJECTILE_TYPE_WITHIN_DISTANCE(p0, p1, p2, p3) end

function game.NETWORK_SET_SCRIPT_IS_SAFE_FOR_NETWORK_GAME() end

---@param p0 integer
function game.REMOVE_DISPATCH_SPAWN_BLOCKING_AREA(p0) end

---@param p0 integer|string
---@param p1 integer|string
---@param p2 number
---@param p3 boolean
function game.SET_CURR_WEATHER_STATE(p0, p1, p2, p3) end

---@param p0 boolean
function game.SET_GAME_PAUSED(p0) end

---@param p0 integer
function game.SET_GRAVITY_LEVEL(p0) end

---@param p0 boolean
function game.SET_MISSION_FLAG(p0) end

---@param p0 number
function game.SET_RAIN(p0) end

---@param p0 boolean
---@param p1 boolean
function game.SET_RANDOM_WEATHER_TYPE(p0, p1) end

---@param p0 boolean
function game.SET_STUNT_JUMPS_CAN_TRIGGER(p0) end

---@param p0 boolean
function game.SET_THIS_SCRIPT_CAN_BE_PAUSED(p0) end

---@param p0 number
function game.SET_TIME_SCALE(p0) end

---@param p0 integer|string
---@param p1 boolean
---@param p2 boolean
---@param p3 boolean
---@param p4 number
---@param p5 boolean
---@param p6 boolean
function game.SET_WEATHER_TYPE(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 number
function game.SET_WIND_DIRECTION(p0) end

---@param p0 number
function game.SET_WIND_SPEED(p0) end

---@param p0 malice.Vec
---@param p1 malice.Vec
---@param p2 integer
---@param p3 boolean
---@param p4 integer|string
---@param p5 malice.Thing
---@param p6 boolean
---@param p7 number
---@param p8 boolean
function game.SHOOT_SINGLE_BULLET_BETWEEN_COORDS(p0, p1, p2, p3, p4, p5, p6, p7, p8) end

---@param p0 malice.Vec
---@param p1 malice.Vec
---@param p2 integer
---@param p3 boolean
---@param p4 integer|string
---@param p5 malice.Thing
---@param p6 boolean
---@param p7 number
---@param p8 boolean
---@param p9 malice.Thing
---@param p10 malice.Thing
function game.SHOOT_SINGLE_BULLET_BETWEEN_COORDS_IGNORE_ENTITY(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10) end

---@param p0 malice.Vec
---@param p1 malice.Vec
---@param p2 integer
---@param p3 boolean
---@param p4 integer|string
---@param p5 malice.Thing
---@param p6 boolean
---@param p7 number
---@param p8 malice.Thing
---@param p9 boolean
---@param p10 boolean
---@param p11 boolean
---@param p12 malice.Thing
function game.SHOOT_SINGLE_BULLET_BETWEEN_COORDS_IGNORE_ENTITY_NEW(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12) end

---@return boolean
function game.SHOULD_USE_METRIC_MEASUREMENTS() end

---@param p0 integer
---@param p1 integer
function game.VI_SET_WEATHER_SEASON(p0, p1) end

---@param p0 number
function game.WATER_OVERRIDE_SET_STRENGTH(p0) end

---@return integer
function game._0x03EA8FCE23FA8479() end

---@param p0 integer
---@param p1 number
---@param p2 boolean
function game._0x058300C864B3A9B4(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return integer
---@return any ...
function game._0x06453B8AE7AE3E39(p0, p1, p2) end

---@param p0 integer
function game._0x075570F6E288FDC5(p0) end

---@param p0 any
---@return any ...
function game._0x0A448C7BE12A8065(p0) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0x0ACC0AA2A49B0ABF(p0, p1) end

---@param p0 integer|string
---@param p1 integer
---@return integer
function game._0x0E21C2761D0FB0EB(p0, p1) end

---@return integer
function game._0x128B4AF1E366DE4D() end

---@param p0 integer
function game._0x1911CB718B03970E(p0) end

---@param p0 any
---@param p1 any
---@param p2 boolean
---@return any ...
function game._0x1B2FD25990E7ED74(p0, p1, p2) end

---@param p0 number
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 malice.Thing
---@param p5 boolean
---@return any ...
function game._0x1DB7C07A600EA75A(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@return integer
function game._0x21657BA953693A3B(p0) end

---@param p0 integer
---@param p1 boolean
function game._0x21BDB85D84375015(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@return boolean
function game._0x2241C9B6F0DCF21F(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@return boolean
---@return any ...
function game._0x279EBA5C6B88DD2F(p0, p1, p2) end

---@param p0 integer
---@param p1 integer|string
---@return integer
function game._0x285428D440A82814(p0, p1) end

---@param p0 integer
function game._0x297621194AA4E314(p0) end

---@param p0 integer
---@param p1 boolean
---@return boolean
function game._0x2CCF466CEB1A1080(p0, p1) end

---@param p0 any
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 boolean
---@param p6 boolean
---@return integer
---@return any ...
function game._0x2E89A454BD6A8373(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@return integer
function game._0x336FF3B161B9577A(p0, p1, p2) end

---@return integer
function game._0x38363B4EA1F48A64() end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x3E3C457F9E0D201B(p0, p1, p2) end

---@return boolean
function game._0x40221393C9671267() end

---@param p0 integer
---@return integer
function game._0x428C3B6501DBFE54(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x43D99B6876AB6B17(p0) end

---@param p0 integer
---@param p1 any
---@param p2 malice.Thing
---@param p3 integer
---@return boolean
---@return any ...
function game._0x445E49C55E96BD9E(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 boolean
---@return number
function game._0x5071F60BB354A77E(p0, p1) end

---@param p0 integer
---@return integer
function game._0x51BF6DDF6E7237B1(p0) end

---@param p0 integer
---@return boolean
function game._0x53E6F24E5FE3AEE7(p0) end

---@param p0 number
---@return number
function game._0x549A950E5103428F(p0) end

---@param p0 malice.Vec
---@param p1 number
---@return integer
function game._0x55DF89ED587EA8DF(p0, p1) end

---@param p0 integer
---@return integer
function game._0x5B18E7A46F12F62E(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0x5DEA1F1A979DE4FB(p0, p1, p2) end

---@param p0 number
function game._0x670513015E5CCC78(p0) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 boolean
---@return any ...
function game._0x69AA41189543AF68(p0, p1, p2) end

---@param p0 integer
---@return integer
function game._0x6B56EBD5447CE98C(p0) end

---@param p0 integer
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 any
---@return integer
---@return any ...
function game._0x6C2973E1EC132C3D(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@return integer
function game._0x6CD3654A4EA32D06(p0) end

---@param p0 integer
---@param p1 integer
function game._0x6EB039853E3CE8B9(p0, p1) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x702229C7017811F7(p0, p1) end

---@return boolean
function game._0x720E1FEEB8C2F549() end

---@param p0 integer
---@param p1 boolean
---@return boolean
function game._0x765C023CFD68C8C9(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return integer
function game._0x767DF28F7ACBEBBB(p0, p1, p2) end

---@param p0 integer
---@param p1 integer|string
---@param p2 boolean
---@return boolean
function game._0x7753CBBD1F06EB8C(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x7F8ADB0301DBABC2(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x81699B9B6375D40C(p0, p1) end

---@param p0 integer
---@param p1 boolean
function game._0x83959D5574D7F0BE(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return integer
---@return any ...
function game._0x8456A4A63BF91AF7(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0x8575899695989DB0(p0, p1) end

---@return boolean
function game._0x8633229BB9084E2F() end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0x8A7A172421D89484(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0x8BAC713CC3A0E4B8(p0, p1) end

---@return boolean
function game._0x95870E1A0ED5FA36() end

---@param p0 integer
---@param p1 integer
function game._0x9E1672BF38BA217A(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return integer
---@return any ...
function game._0x9FB536C1F4096ED3(p0, p1, p2) end

function game._0xA117AF47CF2C2E11() end

---@param p0 integer
---@return integer
function game._0xA1A61CD4B04C12D2(p0) end

---@param p0 integer
---@param p1 integer
function game._0xA1AFF1EBFAAD1345(p0, p1) end

---@return integer
function game._0xA830EBBC8EF3BBB2() end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0xABA6395F01117A29(p0, p1) end

---@param p0 integer
function game._0xAD8AF72A3A7F5A90(p0) end

---@param p0 integer
---@return malice.Thing
function game._0xAFA09F8BEEEE7FB7(p0) end

---@param p0 integer
---@return integer
function game._0xB26F723EC6E0F618(p0) end

---@param p0 integer|string
---@param p1 number
---@param p2 number
function game._0xB271E5BC174BBA1F(p0, p1, p2) end

---@param p0 integer|string
---@param p1 any
---@param p2 any
---@param p3 any
---@return boolean
---@return any ...
function game._0xB6A912351184D06A(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xB6D3463D3684A7C8(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0xB92F90AC7F21B6AD(p0, p1) end

---@param p0 number
function game._0xB95D6C052D41C9D1(p0) end

---@param p0 integer
---@return malice.Thing
function game._0xBD9503EBA72EEA97(p0) end

---@param p0 boolean
function game._0xBD98CF676638B3A1(p0) end

---@param p0 integer
---@param p1 boolean
function game._0xC2F0F59F0FE34DE2(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0xC359E06DA2A87B62(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0xC876053467457493(p0) end

---@param p0 any
---@return integer
---@return any ...
function game._0xCFAA3941C99C273E(p0) end

---@param p0 integer
---@return number
function game._0xD3772573BB676DDD(p0) end

---@return integer
function game._0xD4FA814DA5711897() end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0xD542F43AAF6245E2(p0, p1, p2) end

function game._0xD5D7B19505934E00() end

---@param p0 boolean
function game._0xD68498E65D4DEE16(p0) end

---@param p0 any
---@param p1 any
---@param p2 boolean
---@return any ...
function game._0xD7387DCE9FF752DA(p0, p1, p2) end

---@param p0 integer
function game._0xD83248EA117A958C(p0) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0xD8FB6FBC27A4DA76(p0, p1) end

---@param p0 integer
---@param p1 boolean
function game._0xD92913E9176047D0(p0, p1) end

---@return number
function game._0xDBF781FADEF18E60() end

---@return boolean
function game._0xDDDB538E4C474272() end

---@param p0 integer
---@param p1 boolean
function game._0xDE3A98CC00C0AD3D(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xDE5E897C76041647(p0, p1) end

---@param p0 any
---@param p1 any
---@param p2 any
---@return boolean
---@return any ...
function game._0xE7622B4886266059(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@param p2 malice.Thing
---@param p3 any
---@param p4 any
---@param p5 integer
---@return boolean
---@return any ...
function game._0xE8D8030504D180D3(p0, p1, p2, p3, p4, p5) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0xE981890A1D04A3A6(p0, p1) end

---@param p0 number
function game._0xE9A47BB4FEA07BFB(p0) end

---@param p0 integer
---@return integer
function game._0xEC3033DE5262205E(p0) end

---@param p0 integer
function game._0xF0906FD6CFF109C4(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
function game._0xF1DA91BC5BD3E664(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0xF33E27C8D1F03DC0(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0xF58B6C49DED21EFB(p0, p1) end

---@param p0 integer
---@param p1 boolean
function game._0xF7A9FC33FE08B0FA(p0, p1) end

---@param p0 integer
---@return integer
function game._0xFE58E801D3E689E1(p0) end

---@param p0 integer
function game._0xFF6F18C5F9E9CDA0(p0) end

---@param p0 integer
---@return integer
function game._ADD_DISPATCH_SPAWN_BLOCKING_AREA(p0) end

---@param p0 integer
---@param p1 integer
function game._CLEAR_VOLUME_AREA(p0, p1) end

---@param p0 integer
---@return boolean
function game._DOES_ITEM_HAVE_VALID_BASE(p0) end

---@param p0 malice.Vec
function game._FORCE_LIGHTNING_FLASH_AT_COORDS(p0) end

---@param p0 integer
---@return malice.Thing
function game._GET_ENTITY_FROM_ITEM(p0) end

---@param p0 any
---@param p1 any
---@return any ...
function game._GET_FORCED_WEATHER(p0, p1) end

---@param p0 integer
---@return integer
function game._GET_ITEM_TYPE(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
---@return integer
function game._GET_NUMBER_OF_BULLETS_IMPACTED_ENTITY(p0, p1, p2) end

---@param p0 integer
---@return malice.Thing
function game._GET_OBJECT_FROM_INDEXED_ITEM(p0) end

---@param p0 integer
---@return malice.Thing
function game._GET_PED_FROM_INDEXED_ITEM(p0) end

---@param p0 integer
---@return integer
function game._GET_STATUS_OF_SAVEGAME_OPERATION(p0) end

---@param p0 integer
---@return malice.Thing
function game._GET_VEHICLE_FROM_INDEXED_ITEM(p0) end

---@param p0 integer
---@return boolean
function game._QUEUE_SAVEGAME_OPERATION(p0) end

---@param p0 boolean
function game._SET_WEATHER_TYPE_FROZEN(p0) end

---@return boolean
function game._SHOULD_USE_24_HOUR_CLOCK() end

---@return boolean
function game._SHOULD_USE_METRIC_MEASUREMENTS_2() end

---@return boolean
function game._SHOULD_USE_METRIC_TEMPERATURE() end

---@return boolean
function game._SHOULD_USE_METRIC_WEIGHT() end
