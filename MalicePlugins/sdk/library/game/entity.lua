---@meta
-- ENTITY: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 malice.Thing
---@param p1 integer
---@param p2 malice.Vec
---@param p3 malice.Vec
---@param p4 integer
---@param p5 boolean
---@param p6 boolean
---@param p7 boolean
---@param p8 boolean
---@param p9 boolean
function game.APPLY_FORCE_TO_ENTITY(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 malice.Vec
---@param p3 boolean
---@param p4 boolean
---@param p5 boolean
---@param p6 boolean
function game.APPLY_FORCE_TO_ENTITY_CENTER_OF_MASS(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
---@param p3 malice.Vec
---@param p4 malice.Vec
---@param p5 boolean
---@param p6 boolean
---@param p7 boolean
---@param p8 boolean
---@param p9 integer
function game.ATTACH_ENTITY_TO_ENTITY(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9) end

---@param p0 malice.Thing
---@param p1 integer
function game.ATTACH_ENTITY_TO_ENTITY_PHYSICALLY(p0, p1) end

---@param p0 malice.Thing
function game.CLEAR_ENTITY_LAST_DAMAGE_ENTITY(p0) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 integer|string
---@param p3 boolean
---@param p4 boolean
function game.CREATE_MODEL_HIDE(p0, p1, p2, p3, p4) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 integer|string
---@param p3 boolean
function game.CREATE_MODEL_HIDE_EXCLUDING_SCRIPT_OBJECTS(p0, p1, p2, p3) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 integer|string
---@param p3 integer|string
---@param p4 boolean
function game.CREATE_MODEL_SWAP(p0, p1, p2, p3, p4) end

---@param p0 any
---@return any ...
function game.DELETE_ENTITY(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
function game.DETACH_ENTITY(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game.DOES_ENTITY_BELONG_TO_THIS_SCRIPT(p0) end

---@param p0 malice.Thing
---@return boolean
function game.DOES_ENTITY_EXIST(p0) end

---@param p0 malice.Thing
---@return boolean
function game.DOES_ENTITY_HAVE_DRAWABLE(p0) end

---@param p0 malice.Thing
---@return boolean
function game.DOES_ENTITY_HAVE_PHYSICS(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game.FORCE_ENTITY_AI_AND_ANIMATION_UPDATE(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.FREEZE_ENTITY_POSITION(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game.GET_CARRIABLE_ENTITY_STATE(p0) end

---@param p0 malice.Thing
---@return integer
function game.GET_ENTITY_ALPHA(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@return number
function game.GET_ENTITY_ANIM_CURRENT_TIME(p0, p1, p2) end

---@param p0 malice.Thing
---@return malice.Thing
function game.GET_ENTITY_ATTACHED_TO(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return integer
function game.GET_ENTITY_BONE_INDEX_BY_NAME(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game.GET_ENTITY_CAN_BE_DAMAGED(p0) end

---@param p0 malice.Thing
---@return boolean
function game.GET_ENTITY_COLLISION_DISABLED(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@return malice.Vec
function game.GET_ENTITY_COORDS(p0, p1) end

---@param p0 malice.Thing
---@return malice.Vec
function game.GET_ENTITY_FORWARD_VECTOR(p0) end

---@param p0 malice.Thing
---@return number
function game.GET_ENTITY_HEADING(p0) end

---@param p0 malice.Thing
---@return integer
function game.GET_ENTITY_HEALTH(p0) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 boolean
---@param p3 boolean
---@return number
function game.GET_ENTITY_HEIGHT(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 boolean
---@return number
function game.GET_ENTITY_HEIGHT_ABOVE_GROUND(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game.GET_ENTITY_LOD_DIST(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@return integer
function game.GET_ENTITY_MAX_HEALTH(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game.GET_ENTITY_MODEL(p0) end

---@param p0 malice.Thing
---@return integer
function game.GET_ENTITY_POPULATION_TYPE(p0) end

---@param p0 malice.Thing
---@return integer
function game.GET_ENTITY_PROOFS(p0) end

---@param p0 malice.Vec
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@return any ...
function game.GET_ENTITY_QUATERNION(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 integer
---@return malice.Vec
function game.GET_ENTITY_ROTATION(p0, p1) end

---@param p0 malice.Vec
---@return malice.Vec
function game.GET_ENTITY_ROTATION_VELOCITY(p0) end

---@param p0 malice.Thing
---@return integer
function game.GET_ENTITY_SCRIPT(p0) end

---@param p0 malice.Thing
---@return number
function game.GET_ENTITY_SPEED(p0) end

---@param p0 malice.Vec
---@param p1 boolean
---@return malice.Vec
function game.GET_ENTITY_SPEED_VECTOR(p0, p1) end

---@param p0 malice.Thing
---@return number
function game.GET_ENTITY_SUBMERGED_LEVEL(p0) end

---@param p0 malice.Thing
---@return integer
function game.GET_ENTITY_TYPE(p0) end

---@param p0 malice.Thing
---@return number
function game.GET_ENTITY_UPRIGHT_VALUE(p0) end

---@param p0 malice.Thing
---@return boolean
function game.GET_IS_ANIMAL(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@param p4 integer|string
---@param p5 any
---@return integer
---@return any ...
function game.GET_MATCHING_ENTITIES(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@return malice.Vec
function game.GET_OFFSET_FROM_ENTITY_GIVEN_WORLD_COORDS(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@return malice.Vec
function game.GET_OFFSET_FROM_ENTITY_IN_WORLD_COORDS(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return malice.Vec
function game.GET_WORLD_POSITION_OF_ENTITY_BONE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
---@return boolean
function game.HAS_ANIM_EVENT_FIRED(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game.HAS_COLLISION_LOADED_AROUND_ENTITY(p0) end

---@param p0 malice.Vec
---@return boolean
function game.HAS_COLLISION_LOADED_AROUND_POSITION(p0) end

---@param p0 malice.Thing
---@return boolean
function game.HAS_ENTITY_BEEN_DAMAGED_BY_ANY_OBJECT(p0) end

---@param p0 malice.Thing
---@return boolean
function game.HAS_ENTITY_BEEN_DAMAGED_BY_ANY_PED(p0) end

---@param p0 malice.Thing
---@return boolean
function game.HAS_ENTITY_BEEN_DAMAGED_BY_ANY_VEHICLE(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
---@param p3 boolean
---@return boolean
function game.HAS_ENTITY_BEEN_DAMAGED_BY_ENTITY(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 boolean
---@param p3 boolean
---@return boolean
function game.HAS_ENTITY_CLEAR_LOS_TO_COORD(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
---@param p3 boolean
---@return boolean
function game.HAS_ENTITY_CLEAR_LOS_TO_ENTITY(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@return boolean
function game.HAS_ENTITY_COLLIDED_WITH_ANYTHING(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_ENTITY_AN_OBJECT(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_ENTITY_ATTACHED(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_ENTITY_ATTACHED_TO_ANY_OBJECT(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_ENTITY_ATTACHED_TO_ANY_PED(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_ENTITY_ATTACHED_TO_ANY_VEHICLE(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game.IS_ENTITY_ATTACHED_TO_ENTITY(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 malice.Vec
---@param p3 boolean
---@param p4 boolean
---@param p5 integer
---@return boolean
function game.IS_ENTITY_AT_COORD(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Vec
---@param p3 boolean
---@param p4 boolean
---@param p5 integer
---@return boolean
function game.IS_ENTITY_AT_ENTITY(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@return boolean
function game.IS_ENTITY_A_MISSION_ENTITY(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_ENTITY_A_PED(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_ENTITY_A_VEHICLE(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_ENTITY_DEAD(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_ENTITY_IN_AIR(p0) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 malice.Vec
---@param p3 boolean
---@param p4 boolean
---@param p5 integer
---@return boolean
function game.IS_ENTITY_IN_AREA(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@return boolean
function game.IS_ENTITY_IN_WATER(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_ENTITY_OCCLUDED(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_ENTITY_ON_SCREEN(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@return boolean
function game.IS_ENTITY_PLAYING_ANIM(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@return boolean
function game.IS_ENTITY_STATIC(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game.IS_ENTITY_TOUCHING_ENTITY(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
---@return boolean
function game.IS_ENTITY_TOUCHING_MODEL(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
---@return boolean
function game.IS_ENTITY_UPRIGHT(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game.IS_ENTITY_UPSIDEDOWN(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_ENTITY_VISIBLE(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_ENTITY_VISIBLE_TO_SCRIPT(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_ENTITY_WAITING_FOR_WORLD_COLLISION(p0) end

---@param p0 integer
---@return boolean
function game.IS_MAP_ENTITY_PINNED(p0) end

---@param p0 integer|string
---@param p1 malice.Vec
---@param p2 integer
---@return integer
function game.PIN_CLOSEST_MAP_ENTITY(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game.PLACE_ENTITY_ON_GROUND_PROPERLY(p0, p1) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 integer|string
---@param p3 boolean
function game.REMOVE_MODEL_HIDE(p0, p1, p2, p3) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 integer|string
---@param p3 integer|string
---@param p4 boolean
function game.REMOVE_MODEL_SWAP(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
function game.RESET_ENTITY_ALPHA(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
---@return boolean
function game.SCRIPT_OVERRIDE_ENTITY_LOOT_TABLE_PERMANENT(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_CAN_AUTO_VAULT_ON_ENTITY(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_CAN_CLIMB_ON_ENTITY(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game.SET_ENTITY_ALPHA(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Vec
function game.SET_ENTITY_ANGULAR_VELOCITY(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
function game.SET_ENTITY_AS_MISSION_ENTITY(p0, p1, p2) end

---@param p0 any
---@return any ...
function game.SET_ENTITY_AS_NO_LONGER_NEEDED(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_ENTITY_CAN_BE_DAMAGED(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 integer|string
function game.SET_ENTITY_CAN_BE_DAMAGED_BY_RELATIONSHIP_GROUP(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_ENTITY_CAN_BE_TARGETED_WITHOUT_LOS(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_ENTITY_CAN_ONLY_BE_DAMAGED_BY_SCRIPT_PARTICIPANTS(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
---@param p3 boolean
function game.SET_ENTITY_COLLISION(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
function game.SET_ENTITY_COMPLETELY_DISABLE_COLLISION(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 boolean
---@param p3 boolean
---@param p4 boolean
---@param p5 boolean
---@param p6 number
function game.SET_ENTITY_COORDS(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 boolean
---@param p3 boolean
---@param p4 boolean
---@param p5 number
function game.SET_ENTITY_COORDS_NO_OFFSET(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_ENTITY_DYNAMIC(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_ENTITY_HAS_GRAVITY(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_ENTITY_HEADING(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 malice.Thing
---@param p3 boolean
---@param p4 boolean
function game.SET_ENTITY_HEALTH(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_ENTITY_INVINCIBLE(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_ENTITY_IS_TARGET_PRIORITY(p0, p1) end

---@param p0 malice.Thing
function game.SET_ENTITY_LIGHTS(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_ENTITY_LOAD_COLLISION_FLAG(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game.SET_ENTITY_LOD_DIST(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game.SET_ENTITY_MAX_HEALTH(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_ENTITY_MAX_SPEED(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_ENTITY_NOWEAPONDECALS(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
function game.SET_ENTITY_NO_COLLISION_ENTITY(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_ENTITY_ONLY_DAMAGED_BY_PLAYER(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 integer|string
function game.SET_ENTITY_ONLY_DAMAGED_BY_RELATIONSHIP_GROUP(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game.SET_ENTITY_PROOFS(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 integer
---@param p3 boolean
function game.SET_ENTITY_ROTATION(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_ENTITY_SHOULD_FREEZE_WAITING_ON_COLLISION(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game.SET_ENTITY_TRAFFICLIGHT_OVERRIDE(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Vec
function game.SET_ENTITY_VELOCITY(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_ENTITY_VISIBLE(p0, p1) end

---@param p0 any
---@return any ...
function game.SET_OBJECT_AS_NO_LONGER_NEEDED(p0) end

---@param p0 any
---@return any ...
function game.SET_PED_AS_NO_LONGER_NEEDED(p0) end

---@param p0 any
---@return any ...
function game.SET_VEHICLE_AS_NO_LONGER_NEEDED(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_WAIT_FOR_COLLISIONS_BEFORE_PROBE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 number
function game.STOP_ENTITY_ANIM(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
---@return malice.Vec
function game.VI_GET_ENTITY_BONE_POSITION_PACKED(p0, p1) end

---@param p0 integer|string
---@param p1 malice.Vec
---@param p2 boolean
---@return boolean
function game.WOULD_ENTITY_BE_OCCLUDED(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
---@param p3 boolean
---@return boolean
function game._0x00536222C13D725E(p0, p1, p2, p3) end

---@param p0 integer
---@return malice.Thing
function game._0x01A9E2B2E1441547(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x03281C279D719709(p0, p1) end

---@param p0 integer
---@return integer
function game._0x0435B9DE747F9CE2(p0) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 number
---@return boolean
function game._0x059C049A71EF20F0(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0x06E02A93249AE9DD(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@return boolean
function game._0x07A22330A969A4B0(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 any
---@return number
---@return any ...
function game._0x0B9CD4714F596CF2(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x0CFD5B7FA2B4C3AC(p0, p1) end

---@param p0 integer
---@param p1 boolean
---@return malice.Thing
function game._0x0DD94444C5DCA0B1(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0x0E710EB3F36CCAC4(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x112DDA7969E67998(p0, p1) end

---@return integer
function game._0x14530F74F9DD2614() end

---@param p0 malice.Thing
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 integer
---@param p6 boolean
---@param p7 boolean
---@return any ...
function game._0x1490BD4CB4A1F498(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 malice.Thing
---@return integer
function game._0x191D55E268D66BAE(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x194761E6759EF93A(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
---@return malice.Thing
function game._0x198C46E39DEC3567(p0, p1) end

---@return boolean
function game._0x1997D1309AC36699() end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@param p3 any
---@return integer
---@return any ...
function game._0x19ABD85B91CEBB7D(p0, p1, p2, p3) end

---@param p0 integer
---@return boolean
function game._0x1AD580815ED69C46(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 malice.Thing
---@param p3 boolean
---@return integer
function game._0x1DF6322485C715F2(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 number
function game._0x1EB7555E83290BD6(p0, p1) end

---@param p0 integer
---@param p1 boolean
function game._0x1F25C3E7BBDD3228(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x204CB3441F2E2F57(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x2120C1A1A2CE9F84(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x2203B2465619270D(p0, p1) end

---@param p0 integer
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 integer
---@return any ...
function game._0x249A764B1F4692DB(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x26DDBE5C164B6E62(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 any
---@param p3 any
---@param p4 any
---@return boolean
---@return any ...
function game._0x29903C7A0C637A32(p0, p1, p2, p3, p4) end

---@param p0 integer
---@return integer
function game._0x29D25E8CEB64B77F(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0x2C729AAE36200A80(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0x2DAD857725B788D7(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x2E3C18BC20C353DB(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0x2FAA28C16C830F1C(p0) end

---@param p0 malice.Thing
---@return malice.Thing
function game._0x32B9C4778D77BFAA(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x3301ED661ADF9363(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return integer
function game._0x3585EE0796705488(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x386EFFA38B75F0DE(p0) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 integer
---@return integer
function game._0x3980B5AE465105CB(p0, p1, p2) end

---@param p0 malice.Thing
---@return integer
function game._0x3BFBC0CDD9318DB2(p0) end

---@param p0 any
---@return any ...
function game._0x3CE405F3E671A847(p0) end

---@param p0 any
---@return any ...
function game._0x3DD1902544B361DE(p0) end

---@param p0 integer
---@param p1 boolean
---@param p2 boolean
---@param p3 integer
---@param p4 boolean
---@param p5 number
---@return integer
function game._0x41A3B779106F0024(p0, p1, p2, p3, p4, p5) end

---@param p0 integer
---@return malice.Thing
function game._0x42941DA5FAB0C91A(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x473BB18D1D7C82E9(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
function game._0x4773360D08FBE3F7(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
function game._0x47D1C2D7C2382381(p0, p1, p2) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 integer
function game._0x48A2E72C85A0662A(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x4D5D5F12195FFEEE(p0, p1) end

---@param p0 any
---@return any ...
function game._0x516368F76EA0F2D6(p0) end

---@param p0 integer
---@param p1 number
---@param p2 number
---@param p3 number
function game._0x51E810D95B44FFF6(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
---@param p2 number
function game._0x547E6D1C1BBD6D88(p0, p1, p2) end

---@param p0 malice.Thing
---@return malice.Thing
function game._0x562E4C2A72A20A2F(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x57979A4864FDF531(p0) end

---@param p0 integer
---@return boolean
function game._0x58257ED08C62A66A(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0x58B21C715DBFC527(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x5A45C32091206DB5(p0, p1) end

---@param p0 integer
---@return boolean
function game._0x5BCEDE49ECAADB25(p0) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 any
---@return any ...
function game._0x5BEB396E809C3855(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game._0x5D24D958058FF276(p0) end

---@param p0 malice.Thing
---@return integer
function game._0x5DC1ECAACB63CB15(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 integer
function game._0x618BFCE29642D86F(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game._0x633C38B091D470EE(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x676986FEB9A66C53(p0, p1) end

---@param p0 integer
---@param p1 number
function game._0x68E60CFD8037E898(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer|string
---@return integer
function game._0x69BBC28AFCC0AD86(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x6A19993CF58EAD74(p0, p1, p2) end

---@param p0 integer
---@return boolean
function game._0x6FE0A6811EB17395(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
function game._0x6FE4EF4D0BD57244(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@return boolean
function game._0x723168B594433AC4(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game._0x78CFC908AAEA8DE0(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@return boolean
function game._0x7907CD4D8D69CD89(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Vec
function game._0x7B3970ECBECF5106(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@param p3 boolean
function game._0x7B6D151AC33AA2EA(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game._0x7F09F2655807E344(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return malice.Vec
function game._0x7F9A6E15A1DEBEED(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x80A59E1951907606(p0) end

---@return integer
function game._0x8328220B8FBD3BF3() end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer|string
function game._0x8414D42F14B206A7(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x84E5854E21FEB0E7(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
---@param p3 integer
---@param p4 boolean
---@param p5 boolean
---@return boolean
function game._0x887F389DDD2CD743(p0, p1, p2, p3, p4, p5) end

---@param p0 any
---@return any ...
function game._0x899A7A8AEDA43CE7(p0) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 number
---@param p3 boolean
---@param p4 boolean
---@param p5 boolean
---@param p6 boolean
function game._0x8D49840EF45D8215(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@return malice.Thing
function game._0x8F9A393434BD93EF(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 any
---@param p3 any
---@param p4 boolean
---@return boolean
---@return any ...
function game._0x90764633157666D2(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 malice.Thing
function game._0x9260B80BE1CB2C3A(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@return boolean
function game._0x935E617EC43B0E02(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x93B20676CEE6B075(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._0x945ACBE05BE60650(p0, p1) end

---@param p0 integer
---@return integer
function game._0x9DE59DC1E06795F6(p0) end

---@param p0 integer
---@param p1 boolean
function game._0x9E147BC5472B7FB4(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x9F5C8751A026B099(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x9FBD092A5F0B2ED2(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xA0C567B69BADE54D(p0, p1) end

---@param p0 any
---@param p1 any
---@param p2 boolean
---@return any ...
function game._0xA209FC5638E6AE66(p0, p1, p2) end

---@param p0 malice.Thing
---@return number
function game._0xA558E927B96DD88C(p0) end

---@param p0 integer
---@return boolean
function game._0xA62271C0366ECBA9(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xA91FFB6553372997(p0, p1) end

---@param p0 integer
---@param p1 boolean
function game._0xAC491CAF5FD9421C(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@return boolean
function game._0xAEB48D53CC973E22(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 any
---@return boolean
---@return any ...
function game._0xB3F771DE11164B26(p0, p1, p2) end

---@param p0 malice.Thing
---@return integer
function game._0xB40DF5812D83D419(p0) end

---@param p0 integer
---@return boolean
function game._0xB55A9FF9567B7181(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xB7CABC5805CB43F8(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer|string
function game._0xB814DD7D7D67D47D(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xB89B3E498232E254(p0, p1) end

---@param p0 integer
---@return integer
function game._0xB996FBF1B9CC5802(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xBA0B3E22173F9FD0(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0xBA6669384FF81113(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0xBEA341AD3E2DBFFF(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer|string
function game._0xC04F27725C76C9D0(p0, p1, p2) end

---@param p0 integer
---@return integer
function game._0xC15ACC90F5FD6D94(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xC422CF44DBFC497F(p0) end

---@param p0 any
---@return any ...
function game._0xC6DE7361B22171E9(p0) end

---@param p0 integer
---@param p1 boolean
function game._0xC77B034AD5AFFB48(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xCA229D42023CE3E4(p0, p1) end

---@param p0 integer
---@return number
function game._0xCACA84DF879BF2D4(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xCE42637BF7010096(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0xD03378EF82AED379(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return number
function game._0xD13F5B71C9A1B7B0(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 boolean
---@return any ...
function game._0xD2E2C85DC0E3A3EA(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0xD792AE61AEF08048(p0, p1) end

---@param p0 integer
---@return boolean
function game._0xD80E589A54AFD484(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xDA24B7485219A805(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xDBA0C219686F9FE8(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
function game._0xDCBB5EDFAD546A91(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
function game._0xE34666972583A6E1(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@param p3 integer
---@return malice.Thing
function game._0xE3EDB5DDBDE4CB12(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 boolean
function game._0xE6402D985973A366(p0, p1) end

---@return boolean
function game._0xE77C20FCE7C8AA9F() end

---@param p0 malice.Thing
---@return malice.Thing
function game._0xE956E86716429496(p0) end

---@param p0 malice.Thing
---@return malice.Thing
function game._0xECDA45FE2912BC38(p0) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
function game._0xEE259D14CBC7301B(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@param p4 any
---@param p5 any
---@return integer
---@return any ...
function game._0xF264E6DA6193AEFB(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0xF3A1FCE55EB613D3(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xF3E7324A20472DA9(p0, p1) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
function game._0xF710FD0F34B47934(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 number
---@param p3 boolean
function game._0xF8D32A3691B174F6(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0xF96D675C5F6AC723(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xFA37CC1E975D99EE(p0, p1) end

---@param p0 any
---@return any ...
function game._0xFB43FED3F2BB8213(p0) end

---@param p0 malice.Thing
function game._ADD_ENTITY_TRACKING_TRAILS(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@param p3 number
---@param p4 number
---@param p5 boolean
---@param p6 number
---@param p7 number
---@param p8 number
---@param p9 number
---@param p10 boolean
---@param p11 boolean
---@return boolean
function game._CREATE_FOOTPATH_TRAIL(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11) end

---@param p0 any
---@return any ...
function game._DELETE_CARRIABLE(p0) end

---@param p0 malice.Thing
---@return boolean
function game._DOES_THREAD_OWN_THIS_ENTITY(p0) end

---@param p0 malice.Thing
---@return malice.Thing
function game._FIND_ENTITY_LOOTING_PED(p0) end

---@param p0 malice.Thing
---@return number
function game._GET_COLLISION_INTENSITY(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return integer
function game._GET_ENTITIES_IN_VOLUME(p0, p1, p2) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 integer
---@param p3 integer
---@return integer
function game._GET_ENTITIES_NEAR_POINT(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._GET_ENTITY_CARRYING_FLAG(p0, p1) end

---@param p0 malice.Vec
---@return malice.Vec
function game._GET_ENTITY_FORWARD_VECTOR_YX(p0) end

---@param p0 malice.Vec
---@param p1 any
---@param p2 any
---@return any ...
function game._GET_ENTITY_WORLD_POSITION_OF_DIMENSIONS(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@param p3 integer
---@return malice.Vec
function game._GET_HEADING_OF_ENTITY_BONE(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@return boolean
function game._GET_IS_BIRD(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return integer
function game._GET_OPTIMAL_CARRY_CONFIG(p0, p1) end

---@param p0 integer
---@return malice.Thing
function game._GET_PINNED_MAP_ENTITY(p0) end

---@param p0 malice.Thing
---@return boolean
function game._IS_ENTITY_FROZEN(p0) end

---@param p0 malice.Thing
---@return boolean
function game._IS_ENTITY_FULLY_LOOTED(p0) end

---@param p0 malice.Thing
---@return boolean
function game._IS_ENTITY_ON_TRAIN_TRACK(p0) end

---@param p0 malice.Thing
---@return boolean
function game._IS_TRACKED_ENTITY_VISIBLE(p0) end

---@param p0 malice.Thing
---@return integer
function game._PIN_MAP_ENTITY(p0) end

---@param p0 malice.Thing
function game._REQUEST_ENTITY_VISIBILITY_TRACKING(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._SET_CARRIABLE_PICKUP_LIGHT(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._SET_ENTITY_CARRYING_FLAG(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
---@param p3 boolean
---@param p4 boolean
---@param p5 number
function game._SET_ENTITY_COORDS_AND_HEADING(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
---@param p3 boolean
---@param p4 boolean
---@param p5 number
function game._SET_ENTITY_COORDS_AND_HEADING_NO_OFFSET(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 boolean
function game._SET_ENTITY_DISABLE_FIRE(p0, p1) end

---@param p0 malice.Thing
function game._SET_ENTITY_FADE_IN(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._SET_ENTITY_FULLY_LOOTED(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._SET_ENTITY_LIGHTS_ENABLED(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Vec
function game._SET_ENTITY_LOCKON_POINT_OFFSET(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 malice.Vec
---@param p3 boolean
function game._SET_ENTITY_ROTATION_PARALLEL_TO_LINE(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._SET_ENTITY_THREAT_TIER(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 number
function game._SET_MATERIAL_FILL_LEVEL_FOR_ENTITY(p0, p1, p2, p3) end

---@param p0 integer
function game._UNPIN_MAP_ENTITY(p0) end
