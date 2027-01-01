---@meta
-- PED: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game.ADD_RELATIONSHIP_GROUP(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 malice.Thing
---@param p4 boolean
---@param p5 integer|string
function game.APPLY_DAMAGE_TO_PED(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
function game.APPLY_PED_BLOOD_DAMAGE_BY_ZONE(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 number
---@param p3 number
function game.APPLY_PED_DAMAGE_PACK(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game.CAN_PED_IN_COMBAT_SEE_TARGET(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return integer
function game.CAN_PED_SEE_PED_CACHED(p0, p1) end

---@param p0 malice.Thing
function game.CLEAR_FACIAL_IDLE_ANIM_OVERRIDE(p0) end

---@param p0 malice.Thing
function game.CLEAR_PED_BLOOD_DAMAGE(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game.CLEAR_PED_BLOOD_DAMAGE_BY_ZONE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
function game.CLEAR_PED_DAMAGE_DECAL_BY_ZONE(p0, p1, p2) end

---@param p0 malice.Thing
function game.CLEAR_PED_ENV_DIRT(p0) end

---@param p0 malice.Thing
function game.CLEAR_PED_WETNESS(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
function game.CLEAR_RAGDOLL_BLOCKING_FLAGS(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
---@return integer
function game.COUNT_PEDS_IN_COMBAT_WITH_TARGET(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
---@param p3 integer
---@return integer
function game.COUNT_PEDS_IN_COMBAT_WITH_TARGET_WITHIN_RADIUS(p0, p1, p2, p3) end

---@param p0 integer
---@return malice.Thing
function game.CREATE_GROUP(p0) end

---@param p0 any
---@return any ...
function game.DELETE_PED(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
function game.DETACH_CARRIABLE_ENTITY(p0, p1, p2) end

---@param p0 malice.Thing
function game.DISABLE_PED_HEATSCALE_OVERRIDE(p0) end

---@param p0 malice.Thing
function game.DISABLE_PED_INJURED_ON_GROUND_BEHAVIOUR(p0) end

---@param p0 malice.Thing
---@return boolean
function game.DOES_GROUP_EXIST(p0) end

---@param p0 malice.Thing
function game.DROP_AMBIENT_PROP(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
function game.EXPLODE_PED_HEAD(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game.FIND_ALL_ATTACHED_CARRIABLE_ENTITIES(p0, p1) end

---@param p0 malice.Thing
function game.FORCE_INSTANT_LEG_IK_SETUP(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
function game.FORCE_PED_AI_AND_ANIMATION_UPDATE(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 boolean
---@param p3 integer
---@param p4 boolean
---@return boolean
function game.FORCE_PED_MOTION_STATE(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
function game.FORCE_PED_TO_OPEN_PARACHUTE(p0) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 boolean
---@param p3 boolean
---@param p4 any
---@param p5 boolean
---@param p6 boolean
---@param p7 boolean
---@param p8 boolean
---@return boolean
---@return any ...
function game.GET_CLOSEST_PED(p0, p1, p2, p3, p4, p5, p6, p7, p8) end

---@param p0 malice.Thing
---@param p1 integer
---@return number
function game.GET_COMBAT_FLOAT(p0, p1) end

---@param p0 malice.Thing
---@return malice.Thing
function game.GET_CURRENT_TARGET_FOR_PED(p0) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 any
---@return any ...
function game.GET_GROUP_SIZE(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game.GET_IS_PED_RESPONDING_TO_NEGATIVE_INTERACTION(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game.GET_IS_PED_RESPONDING_TO_POSITIVE_INTERACTION(p0, p1) end

---@param p0 malice.Thing
---@return malice.Thing
function game.GET_JACK_TARGET(p0) end

---@param p0 malice.Thing
---@return malice.Thing
function game.GET_LOOTING_PICKUP_TARGET_ENTITY(p0) end

---@param p0 malice.Thing
---@return malice.Thing
function game.GET_MELEE_TARGET_FOR_PED(p0) end

---@param p0 malice.Thing
---@return malice.Thing
function game.GET_PEDS_JACKER(p0) end

---@param p0 malice.Thing
---@return integer
function game.GET_PED_ACCURACY(p0) end

---@param p0 malice.Thing
---@return malice.Thing
function game.GET_PED_AS_GROUP_LEADER(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return malice.Thing
function game.GET_PED_AS_GROUP_MEMBER(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game.GET_PED_BLACKBOARD_SCRIPT_BOOL(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return number
function game.GET_PED_BLACKBOARD_SCRIPT_FLOAT(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return integer
function game.GET_PED_BLACKBOARD_SCRIPT_INT(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 malice.Vec
---@return malice.Vec
function game.GET_PED_BONE_COORDS(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@return integer
function game.GET_PED_BONE_INDEX(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game.GET_PED_CAUSE_OF_DEATH(p0) end

---@param p0 malice.Thing
---@return integer
function game.GET_PED_COMBAT_MOVEMENT(p0) end

---@param p0 malice.Thing
---@return integer
function game.GET_PED_COMBAT_RANGE(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game.GET_PED_CONFIG_FLAG(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return integer
function game.GET_PED_CROUCH_MOVEMENT(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 any
---@return boolean
---@return any ...
function game.GET_PED_CURRENT_MOVE_BLEND_RATIO(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
---@return malice.Vec
function game.GET_PED_DEFENSIVE_AREA_POSITION(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game.GET_PED_GRAPPLE_STATE(p0) end

---@param p0 malice.Thing
---@return malice.Thing
function game.GET_PED_GROUP_INDEX(p0) end

---@param p0 malice.Thing
---@return boolean
function game.GET_PED_IS_BEING_GRAPPLED(p0) end

---@param p0 malice.Thing
---@return boolean
function game.GET_PED_IS_DOING_COMBAT_ROLL(p0) end

---@param p0 malice.Thing
---@return boolean
function game.GET_PED_IS_GRAPPLING(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game.GET_PED_LAST_DAMAGE_BONE(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game.GET_PED_MAX_HEALTH(p0) end

---@param p0 malice.Thing
---@return integer
function game.GET_PED_MONEY(p0) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 integer
---@return any ...
function game.GET_PED_NEARBY_PEDS(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game.GET_PED_NEARBY_VEHICLES(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game.GET_PED_PARACHUTE_STATE(p0) end

---@param p0 malice.Thing
---@return integer
function game.GET_PED_RELATIONSHIP_GROUP_DEFAULT_HASH(p0) end

---@param p0 malice.Thing
---@return integer
function game.GET_PED_RELATIONSHIP_GROUP_HASH(p0) end

---@param p0 malice.Thing
---@return malice.Thing
function game.GET_PED_SOURCE_OF_DEATH(p0) end

---@param p0 malice.Thing
---@return integer
function game.GET_PED_TIME_OF_DEATH(p0) end

---@param p0 malice.Thing
---@return number
function game.GET_PED_TO_PLAYER_WEAPON_DAMAGE_MODIFIER(p0) end

---@param p0 malice.Thing
---@return number
function game.GET_PED_TO_PLAYER_WEAPON_DAMAGE_MODIFIER_F51D(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return integer
function game.GET_RELATIONSHIP_BETWEEN_PEDS(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game.GET_SEAT_PED_IS_TRYING_TO_ENTER(p0) end

---@param p0 malice.Thing
---@return integer
function game.GET_SEAT_PED_IS_USING(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@return malice.Thing
function game.GET_VEHICLE_PED_IS_ENTERING(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@return malice.Thing
function game.GET_VEHICLE_PED_IS_USING(p0, p1) end

---@param p0 integer|string
---@param p1 malice.Thing
---@return boolean
function game.HAS_MOTION_TYPE_ASSET_LOADED(p0, p1) end

function game.INSTANTLY_FILL_PED_POPULATION() end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
---@return boolean
function game.IS_ANY_HOSTILE_PED_NEAR_POINT(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game.IS_CONVERSATION_PED_DEAD(p0) end

---@return boolean
function game.IS_INSTANTLY_FILL_PED_POPULATION_FINISHED() end

---@param p0 malice.Thing
---@return integer
function game.IS_PED_AIMING_FROM_COVER(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_A_PLAYER(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_BEING_JACKED(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_BEING_STEALTH_KILLED(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game.IS_PED_BEING_STUNNED(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
---@return boolean
function game.IS_PED_CARRYING_SOMETHING(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_CLIMBING(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game.IS_PED_DEAD_OR_DYING(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game.IS_PED_DEFENSIVE_AREA_ACTIVE(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_DIVING(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_DOING_DRIVEBY(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_DUCKING(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_ENTERING_ANY_TRANSPORT(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game.IS_PED_EVASIVE_DIVING(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 number
---@return boolean
function game.IS_PED_FACING_PED(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_FALLING(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_FALLING_OVER(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_FATALLY_INJURED(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_FLEEING(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_GETTING_INTO_A_VEHICLE(p0) end

---@param p0 malice.Thing
---@return integer
function game.IS_PED_GOING_INTO_COVER(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game.IS_PED_GROUP_LEADER(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
---@return boolean
function game.IS_PED_GROUP_MEMBER(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
---@return boolean
function game.IS_PED_HEADING_TOWARDS_POSITION(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_HELMET_VISOR_UP(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_HUMAN(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_INVESTIGATING(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
---@param p3 boolean
---@return boolean
function game.IS_PED_IN_ANY_VEHICLE(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game.IS_PED_IN_COMBAT(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game.IS_PED_IN_GROUP(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_IN_MELEE_COMBAT(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_IN_PARACHUTE_FREE_FALL(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
---@param p3 boolean
---@param p4 boolean
---@return boolean
function game.IS_PED_IN_VEHICLE(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_JACKING(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_JUMPING(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_JUMPING_OUT_OF_VEHICLE(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_MALE(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
---@return boolean
function game.IS_PED_MODEL(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_ON_ANY_BIKE(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_ON_FOOT(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game.IS_PED_ON_SPECIFIC_VEHICLE(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game.IS_PED_ON_VEHICLE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer|string
---@return boolean
function game.IS_PED_PERFORMING_MELEE_ACTION(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_RAGDOLL(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_READY_TO_RENDER(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_RELOADING(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
---@return boolean
function game.IS_PED_RESPONDING_TO_EVENT(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_RESPONDING_TO_THREAT(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_RUNNING_MELEE_TASK(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game.IS_PED_RUNNING_MOBILE_PHONE_TASK(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_SHOOTING(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_SITTING_IN_ANY_VEHICLE(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game.IS_PED_SITTING_IN_VEHICLE(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_STOPPED(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_SWIMMING(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_SWIMMING_UNDER_WATER(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_TRYING_TO_ENTER_A_LOCKED_VEHICLE(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_USING_ACTION_MODE(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game.IS_PED_USING_ANY_SCENARIO(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
---@return boolean
function game.IS_PED_USING_SCENARIO_HASH(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game.IS_PED_USING_THIS_SCENARIO(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_VAULTING(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
---@param p3 boolean
---@param p4 boolean
function game.KNOCK_OFF_PED_PROP(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
function game.KNOCK_PED_OFF_VEHICLE(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
function game.PLAY_FACIAL_ANIM(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 boolean
function game.REGISTER_HATED_TARGETS_AROUND_PED(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
---@param p3 boolean
function game.REGISTER_HATED_TARGETS_IN_AREA(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
function game.REGISTER_TARGET(p0, p1, p2) end

---@param p0 malice.Thing
function game.REMOVE_GROUP(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game.REMOVE_PED_DEFENSIVE_AREA(p0, p1) end

---@param p0 malice.Thing
function game.REMOVE_PED_FROM_GROUP(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
function game.REMOVE_PED_FROM_MOUNT(p0, p1, p2) end

---@param p0 integer|string
function game.REMOVE_RELATIONSHIP_GROUP(p0) end

---@param p0 integer
---@param p1 boolean
function game.REMOVE_SCENARIO_BLOCKING_AREA(p0, p1) end

function game.REMOVE_SCENARIO_BLOCKING_AREAS() end

function game.RESET_AI_MELEE_WEAPON_DAMAGE_MODIFIER() end

---@param p0 malice.Thing
function game.RESET_AI_WEAPON_DAMAGE_MODIFIER(p0) end

---@param p0 malice.Thing
function game.RESET_PED_LAST_VEHICLE(p0) end

---@param p0 malice.Thing
function game.RESURRECT_PED(p0) end

---@param p0 malice.Thing
function game.REVIVE_INJURED_PED(p0) end

---@param p0 number
function game.SET_AI_MELEE_WEAPON_DAMAGE_MODIFIER(p0) end

---@param p0 malice.Thing
function game.SET_AI_WEAPON_DAMAGE_MODIFIER(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_BLOCKING_OF_NON_TEMPORARY_EVENTS(p0, p1) end

---@param p0 boolean
function game.SET_BLOCKING_OF_NON_TEMPORARY_EVENTS_FOR_AMBIENT_PEDS_THIS_FRAME(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
function game.SET_COMBAT_FLOAT(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_CORPSE_RAGDOLL_FRICTION(p0, p1) end

---@param p0 boolean
function game.SET_CREATE_RANDOM_COPS(p0) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_DRIVER_ABILITY(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_DRIVER_AGGRESSIVENESS(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_DRIVER_RACING_MODIFIER(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_ENABLE_BOUND_ANKLES(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
function game.SET_ENABLE_HANDCUFFS(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_ENABLE_PED_ENVEFF_SCALE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game.SET_FORCE_FOOTSTEP_UPDATE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game.SET_GROUP_FORMATION(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 number
---@param p3 number
function game.SET_GROUP_FORMATION_SPACING(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_GROUP_SEPARATION_RANGE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 malice.Thing
---@param p3 integer
---@param p4 malice.Vec
---@param p5 integer
---@param p6 integer
---@param p7 integer
function game.SET_IK_TARGET(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game.SET_LOOTING_FLAG(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
function game.SET_PED_ACCURACY(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
function game.SET_PED_AS_GROUP_LEADER(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Thing
function game.SET_PED_AS_GROUP_MEMBER(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_PED_BOUNDS_ORIENTATION(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_PED_CAN_ARM_IK(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game.SET_PED_CAN_BE_KNOCKED_OFF_VEHICLE(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_PED_CAN_BE_TARGETED_WHEN_INJURED(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_PED_CAN_HEAD_IK(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_PED_CAN_PLAY_AMBIENT_ANIMS(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_PED_CAN_PLAY_AMBIENT_BASE_ANIMS(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 integer
function game.SET_PED_CAN_PLAY_GESTURE_ANIMS(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_PED_CAN_RAGDOLL(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_PED_CAN_RAGDOLL_FROM_PLAYER_IMPACT(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
function game.SET_PED_CAN_TELEPORT_TO_GROUP_LEADER(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_PED_CAN_USE_AUTO_CONVERSATION_LOOKAT(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 boolean
function game.SET_PED_CAPSULE(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
function game.SET_PED_COMBAT_ABILITY(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game.SET_PED_COMBAT_ATTRIBUTES(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
function game.SET_PED_COMBAT_MOVEMENT(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game.SET_PED_COMBAT_RANGE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game.SET_PED_CONFIG_FLAG(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 boolean
function game.SET_PED_DEFENSIVE_AREA_DIRECTION(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@param p3 boolean
---@param p4 boolean
function game.SET_PED_DEFENSIVE_AREA_VOLUME(p0, p1, p2, p3, p4) end

---@param p0 number
function game.SET_PED_DENSITY_MULTIPLIER_THIS_FRAME(p0) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_PED_DESIRED_HEADING(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_PED_EMISSIVE_SCALE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
function game.SET_PED_FIRING_PATTERN(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game.SET_PED_FLEE_ATTRIBUTES(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_PED_GRAVITY(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game.SET_PED_GROUP_MEMBER_PASSENGER_INDEX(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
function game.SET_PED_INTO_VEHICLE(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_PED_IS_IGNORED_BY_AUTO_OPEN_DOORS(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_PED_KEEP_TASK(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game.SET_PED_LASSO_HOGTIE_FLAG(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
function game.SET_PED_LEG_IK_MODE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game.SET_PED_MAX_HEALTH(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_PED_MAX_MOVE_BLEND_RATIO(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_PED_MAX_TIME_IN_WATER(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_PED_MAX_TIME_UNDERWATER(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game.SET_PED_MONEY(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_PED_MOVE_RATE_OVERRIDE(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_PED_PLAYS_HEAD_ON_HORN_ANIM_WHEN_DIES_IN_VEHICLE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
function game.SET_PED_RELATIONSHIP_GROUP_DEFAULT_HASH(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
function game.SET_PED_RELATIONSHIP_GROUP_HASH(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game.SET_PED_SHOOT_RATE(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 integer
---@return boolean
function game.SET_PED_SHOULD_PLAY_COMBAT_SCENARIO_EXIT(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@return boolean
function game.SET_PED_SHOULD_PLAY_DIRECTED_NORMAL_SCENARIO_EXIT(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 integer
---@return boolean
function game.SET_PED_SHOULD_PLAY_EMOTIONAL_SCENARIO_EXIT(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 integer
---@return boolean
function game.SET_PED_SHOULD_PLAY_FLEE_SCENARIO_EXIT(p0, p1, p2) end

---@param p0 malice.Thing
function game.SET_PED_SHOULD_PLAY_IMMEDIATE_SCENARIO_EXIT(p0) end

---@param p0 malice.Thing
function game.SET_PED_SHOULD_PLAY_NORMAL_SCENARIO_EXIT(p0) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 integer
---@return boolean
function game.SET_PED_SHOULD_PLAY_QUICK_SCENARIO_EXIT(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
---@param p3 boolean
---@param p4 boolean
---@param p5 boolean
function game.SET_PED_SPHERE_DEFENSIVE_AREA(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_PED_SWEAT(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game.SET_PED_TARGET_LOSS_RESPONSE(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_PED_TO_PLAYER_WEAPON_DAMAGE_MODIFIER(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_PED_UPPER_BODY_DAMAGE_ONLY(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 integer
function game.SET_PED_USING_ACTION_MODE(p0, p1, p2) end

---@param p0 malice.Thing
function game.SET_PED_WETNESS_ENABLED_THIS_FRAME(p0) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_PED_WETNESS_HEIGHT(p0, p1) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 number
function game.SET_POP_CONTROL_SPHERE_THIS_FRAME(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
function game.SET_RAGDOLL_BLOCKING_FLAGS(p0, p1) end

---@param p0 integer
---@param p1 integer|string
---@param p2 integer|string
function game.SET_RELATIONSHIP_BETWEEN_GROUPS(p0, p1, p2) end

---@param p0 integer|string
---@param p1 boolean
function game.SET_RELATIONSHIP_GROUP_AFFECTS_WANTED_LEVEL(p0, p1) end

---@param p0 number
function game.SET_SCENARIO_PED_DENSITY_MULTIPLIER_THIS_FRAME(p0) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_SCRIPTED_ANIM_SEAT_OFFSET(p0, p1) end

function game.SPAWNPOINTS_CANCEL_SEARCH() end

---@return integer
function game.SPAWNPOINTS_GET_NUM_SEARCH_RESULTS() end

---@param p0 integer
---@param p1 any
---@param p2 any
---@param p3 any
---@return any ...
function game.SPAWNPOINTS_GET_SEARCH_RESULT(p0, p1, p2, p3) end

---@return boolean
function game.SPAWNPOINTS_IS_SEARCH_ACTIVE() end

---@return boolean
function game.SPAWNPOINTS_IS_SEARCH_COMPLETE() end

---@return boolean
function game.SPAWNPOINTS_IS_SEARCH_FAILED() end

---@param p0 malice.Vec
---@param p1 number
---@param p2 number
---@param p3 integer
---@param p4 number
---@param p5 integer
---@param p6 number
---@param p7 number
function game.SPAWNPOINTS_START_SEARCH(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 malice.Thing
---@return number
function game.TIME_SINCE_PED_LAST_SHOT(p0) end

---@param p0 any
---@param p1 malice.Vec
---@param p2 number
---@param p3 boolean
---@param p4 boolean
---@param p5 boolean
---@param p6 any
---@param p7 any
---@param p8 integer
---@param p9 boolean
---@param p10 malice.Thing
---@param p11 integer
---@return integer
---@return any ...
function game.VI_CREATE_PED_ASYNC(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11) end

---@param p0 malice.Thing
---@param p1 integer
---@return number
function game.VI_GET_PED_VITAL(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return number
function game.VI_GET_PED_VITAL_MAX(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game.VI_IS_PED_USABLE(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 integer
function game.VI_SET_PED_VITAL(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game.WAS_PED_KILLED_BY_STEALTH(p0) end

---@param p0 malice.Thing
---@return boolean
function game.WAS_PED_KILLED_BY_TAKEDOWN(p0) end

---@param p0 malice.Thing
---@return boolean
function game.WAS_PED_KNOCKED_OUT(p0) end

---@param p0 malice.Thing
---@return boolean
function game.WAS_PED_SKELETON_UPDATED(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x00B9ADCF9CDA1D8F(p0, p1) end

function game._0x02A77F5F1904E205() end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x0309AB028BDB9FDC(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x04446F6A2A65B4B4(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x047A20AA90AD25A6(p0, p1) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 number
---@param p3 boolean
---@param p4 boolean
---@param p5 boolean
---@param p6 any
---@param p7 boolean
---@param p8 number
---@param p9 any
---@param p10 integer
---@return integer
---@return any ...
function game._0x0565F19B487129C6(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10) end

---@param p0 integer|string
function game._0x06270AD55E098FD2(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x0743EC0CBF36EAA5(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@return boolean
function game._0x07451A88ADFCFC70(p0, p1, p2) end

---@param p0 malice.Thing
function game._0x07956039D15A7F34(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0x07C52E35B40B2BFB(p0, p1, p2) end

---@param p0 malice.Thing
---@return malice.Thing
function game._0x082EBA7007218EAB(p0) end

---@param p0 malice.Thing
---@return number
function game._0x086F818A033CB95F(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x08ADEC6B6C8DF312(p0, p1) end

---@param p0 any
---@return malice.Thing
---@return any ...
function game._0x09A6B5209290F4AF(p0) end

---@param p0 malice.Thing
---@return integer
function game._0x0A6AED2813CDC146(p0) end

---@param p0 integer
function game._0x0A7E1E76CA3769B7(p0) end

---@param p0 integer
function game._0x0AAD7B58C8BA092A(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x0B0B2E48F90A640D(p0, p1) end

---@param p0 integer
function game._0x0B8F0D65765931F0(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0x0C6A7F2CD96BA89A(p0, p1) end

---@param p0 malice.Thing
function game._0x0CB02CC860BE597F(p0) end

---@param p0 malice.Thing
---@return number
function game._0x0D0B08D30A857C71(p0) end

---@param p0 malice.Thing
---@param p1 number
function game._0x10128FD6A87EE4A5(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x103436A0113B31BA(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game._0x10D1FB2EFD7EC52E(p0, p1) end

---@param p0 integer
function game._0x11DFF31D77ECA3F6(p0) end

---@param p0 malice.Thing
function game._0x11F9F41C1A1C8E20(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x12D28EC456982957(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 malice.Thing
---@param p3 number
function game._0x13CB5954F167AFCE(p0, p1, p2, p3) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 boolean
---@param p3 boolean
---@param p4 boolean
function game._0x13EF4B1E67AE2185(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@return number
function game._0x14F8F79AA4FE3262(p0) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 number
function game._0x150500A642E44E63(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Vec
function game._0x15D53BB6A6385290(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x15E6BC7F1F299128(p0) end

---@param p0 malice.Thing
function game._0x1634B203627201D2(p0) end

---@param p0 malice.Thing
function game._0x17E214FB5D7EA2AD(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return malice.Thing
---@return any ...
function game._0x1A1EA23ED253F291(p0, p1) end

---@return malice.Thing
function game._0x1BA2B3436D1E15B6() end

---@param p0 malice.Thing
---@param p1 malice.Thing
function game._0x1CE39AED1B36A1F5(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@param p3 boolean
function game._0x1E9DC3DD4AF70C88(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@param p3 boolean
function game._0x1EA21DD31BB8EA95(p0, p1, p2, p3) end

---@param p0 malice.Thing
function game._0x213B0A1D34B279B2(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x220270C5B0DFC3A8(p0, p1) end

---@param p0 malice.Thing
---@return number
function game._0x239BA7AE13BF1BFB(p0) end

---@return malice.Thing
function game._0x23E1FA79050558B9() end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x249E9AA3C3874C8E(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x24A8C3D71998EF09(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x25561F473062A7F5(p0, p1) end

---@param p0 malice.Thing
function game._0x25AB50A437E9F166(p0) end

---@param p0 malice.Thing
---@return number
function game._0x25E96F6F9C85BA19(p0) end

function game._0x26786801348803FD() end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x2753BEA2BB08AA07(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 boolean
function game._0x2769FFACB6A9A4A5(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x27BE6103257184C7(p0, p1) end

---@param p0 number
function game._0x281F2AEA2300C516(p0) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 number
---@param p3 boolean
---@param p4 boolean
---@param p5 boolean
---@param p6 any
---@param p7 boolean
---@param p8 number
---@param p9 any
---@param p10 integer
---@return integer
---@return any ...
function game._0x2871A7B6560A108E(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10) end

---@param p0 malice.Thing
---@return number
function game._0x28911C5889C05756(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
function game._0x28F4896160DE2579(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x2A14D691EE772826(p0, p1) end

---@param p0 malice.Thing
function game._0x2B125D88CA7D6825(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0x2C5522121E4C41F8(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
function game._0x2D409706ACA59955(p0, p1) end

---@param p0 malice.Thing
function game._0x2DBA2FFFBC28D8D8(p0) end

---@param p0 integer
---@return integer
function game._0x2DCDECD1DE3C225A(p0) end

---@param p0 malice.Thing
function game._0x2EE5142344976F73(p0) end

---@param p0 number
function game._0x2FA6155207FE6D2E(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._0x2FCC5740A93ADE31(p0, p1) end

function game._0x3063EDA694C26A7B() end

---@return boolean
function game._0x306AFA331466B2DB() end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 integer
function game._0x30C33E1C061B4932(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0x30C5016110C16335(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0x30F42CC01F24E325(p0, p1) end

---@param p0 any
---@param p1 any
---@return any ...
function game._0x313A665390F9BECD(p0, p1) end

---@param p0 integer
---@param p1 number
function game._0x33850F3023300CD0(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x344739AAF8F29535(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x35AA1A4E49E43CEA(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x379EC409C764E2E7(p0) end

---@param p0 malice.Vec
---@return boolean
function game._0x37CC393D1535153C(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x3807D83E3CB68889(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
function game._0x382010F8E2E729CB(p0, p1, p2) end

---@param p0 integer
---@return integer
function game._0x383FE10E9DA2DA5C(p0) end

---@param p0 integer
---@return integer
function game._0x3879AA499D7513C7(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x388DC74CB5038D77(p0) end

---@param p0 malice.Thing
function game._0x38CE207FD2689242(p0) end

---@param p0 any
---@param p1 any
---@return any ...
function game._0x399E0B206844DDFF(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x3A50383585BB93AA(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x3AF3ADE13DC2D490(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game._0x3C237D14184A9CF6(p0, p1) end

---@param p0 integer|string
function game._0x3C57127C15FAD15A(p0) end

---@return integer
function game._0x3C60D2EF44883225() end

---@param p0 integer
function game._0x3CF6F9E680CEF858(p0) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x3E488E76D2A7A0E1(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
function game._0x3E81CFC1C0233E07(p0, p1, p2) end

---@param p0 malice.Thing
---@return number
function game._0x3EBFABE9D5A7677E(p0) end

---@param p0 boolean
---@param p1 boolean
---@return malice.Thing
function game._0x3F087225A764EE54(p0, p1) end

---@param p0 malice.Thing
function game._0x3F2BDF2ECE34FAD6(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x42048AA32DF5BD8A(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game._0x421D6E6469061F64(p0, p1) end

---@param p0 any
---@return malice.Thing
---@return any ...
function game._0x42FA75E5B4CCD887(p0) end

---@param p0 malice.Thing
---@return number
function game._0x42FC214F767259A1(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0x4370DDF79A0D1F61(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 integer
function game._0x438EF01B6A17C8D7(p0, p1, p2) end

---@param p0 integer
---@return integer
function game._0x45651669594B90BA(p0) end

---@param p0 malice.Thing
function game._0x45B71D2E50847A12(p0) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 integer
---@return malice.Vec
function game._0x46B2A15AF2D22DCF(p0, p1, p2) end

---@param p0 integer
---@return integer
function game._0x47E1A0E4C2A8730C(p0) end

---@param p0 malice.Thing
function game._0x48726646BBCF10AC(p0) end

---@param p0 malice.Thing
---@return number
function game._0x48DD2B067C5F1F11(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x4983A0AA5394A213(p0) end

---@param p0 malice.Thing
---@param p1 number
function game._0x49BF8B0B044F142F(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x4A3021953243129D(p0) end

---@param p0 integer
function game._0x4B39FA852F2923A8(p0) end

---@param p0 number
function game._0x4B7555797DC86C67(p0) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 boolean
function game._0x4BAA8037E4C3064B(p0, p1, p2) end

---@param p0 malice.Thing
---@return number
function game._0x4C68AA237855126A(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 number
function game._0x4D29D2CF663C93A0(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@return integer
function game._0x4DDFB6DC7BD01457(p0, p1) end

---@param p0 malice.Thing
function game._0x4E2FDF60E29312C1(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x4E6F915D5756A313(p0, p1) end

---@param p0 integer
---@param p1 integer|string
function game._0x4ED9C8D299271553(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._0x5002B783FE5F3AED(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game._0x5024FE6DF99FBFD5(p0, p1) end

---@return boolean
function game._0x5079DD0EC2ECD28B() end

---@param p0 malice.Thing
---@param p1 integer
function game._0x5117488EEC420EA9(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._0x516322E6F37A93FD(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x516A49E480F6F6A7(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x519147A7E5AB0182(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
---@return boolean
function game._0x5342057DE5A227FD(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x545B9DF63BF0C37A(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0x54B629567F80CD9A(p0, p1) end

---@param p0 malice.Thing
function game._0x54D7E080B8E64ED9(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x55B556B1A49A69CE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x55F58B62FE399A9B(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@param p4 integer
---@return boolean
function game._0x56F4844DF08DFD65(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
function game._0x575318448FBD32EA(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game._0x57EBCFE1329660B8(p0) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
---@param p3 integer
---@param p4 boolean
function game._0x582CE5FAC780410F(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
function game._0x59791CA11BEAE9E6(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x5B0D5C1759968CEC(p0, p1) end

function game._0x5CC0CC02DE7DCDBB() end

---@param p0 malice.Thing
---@param p1 malice.Thing
function game._0x5EBF4ADCC6B66A5A(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return number
function game._0x5F561C8939A0B416(p0, p1) end

---@param p0 boolean
---@param p1 boolean
---@param p2 boolean
function game._0x61911F28A157AEF7(p0, p1, p2) end

---@param p0 malice.Thing
function game._0x6210BAEAC5E57E0E(p0) end

---@param p0 malice.Thing
---@return malice.Vec
function game._0x637CD35DA1190333(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x6428F39CE8F198F5(p0, p1) end

---@param p0 malice.Thing
function game._0x645D354421E46E97(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._0x65906998C42CE8FF(p0, p1) end

---@param p0 malice.Thing
function game._0x6652173C0D388D13(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x66E4AFB22913D6D9(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x67530AF895703165(p0, p1) end

---@param p0 malice.Thing
function game._0x67CE305FCA5A9DD2(p0) end

---@param p0 malice.Thing
function game._0x67DFC8F39FF4422D(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return integer
function game._0x6816C417B7191100(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0x6878AF0098D7DBAE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 integer
function game._0x68915BF02FAFDE5E(p0, p1, p2) end

---@param p0 number
function game._0x68EF9B06B8871B09(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return number
function game._0x69E888B9B88DD7CB(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game._0x6A3DF5ED54C0F230(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x6A46AA81E4012DFB(p0, p1) end

function game._0x6ABA2E98BEFAF6EC() end

---@param p0 malice.Thing
---@param p1 integer|string
function game._0x6B61356A2F44E035(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game._0x6D678B0C53CF4581(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x6FFAB5DFE61D6A06(p0, p1) end

---@param p0 malice.Thing
function game._0x70B54640DE6D2450(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 number
function game._0x70D4F90A3421A63B(p0, p1, p2) end

---@param p0 number
function game._0x710D79102609B4E2(p0) end

---@param p0 integer
---@return integer
function game._0x71BFC8A6314BF498(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@return integer
function game._0x722A762503ED00B8(p0, p1) end

---@param p0 integer
function game._0x72B00F2F7F2ACB0B(p0) end

---@param p0 malice.Thing
---@return malice.Thing
function game._0x73E621B80D6D9247(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x7407071E26401238(p0, p1) end

---@param p0 integer|string
---@param p1 boolean
function game._0x74F8B4CEE63F4C87(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0x75691FE93672D757(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
---@return boolean
function game._0x759F299DA10575C2(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x762C1D88D60CAC6E(p0, p1) end

---@param p0 malice.Thing
function game._0x76C62781469099DD(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x778EAF02CB3EEEEB(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x78C7A7C05A6882F3(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0x7B4746AD264EF619(p0) end

---@param p0 malice.Thing
function game._0x7C2F08A9C0A19B60(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
---@return boolean
function game._0x80307B0A1C8EFD21(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game._0x8056C6514B649B62(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x809AA2B646E54C41(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 number
function game._0x8260873322470EBB(p0, p1, p2) end

---@param p0 malice.Thing
function game._0x82BB5D1CB8C31D00(p0) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
---@param p3 number
---@param p4 boolean
---@param p5 boolean
---@param p6 boolean
function game._0x82DFA1E171C31EAE(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
function game._0x851C5AEB9521BC54(p0) end

---@return boolean
function game._0x856018E0E00F1318() end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@return boolean
function game._0x8576510E08CD8533(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
---@return boolean
function game._0x85BB783A449A3082(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 boolean
---@return any ...
function game._0x86791FDDB8F1D6FA(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x868F9DEF81AE7A46(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0x886750AC410F0141(p0, p1) end

---@param p0 integer
---@return malice.Thing
function game._0x8CC0BAF364B79654(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x8CC3E571D2F493D1(p0, p1) end

---@param p0 any
---@param p1 any
---@return any ...
function game._0x8D486C72956C89A0(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0x8D4CF3094A393F5F(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x8FF7D24E3A0C8899(p0, p1) end

---@param p0 boolean
function game._0x90274C7480ABFF2E(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x934298353F8068EE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x93FD186DEF384C9D(p0, p1) end

---@param p0 integer|string
---@return boolean
function game._0x941D764977A4B9B6(p0) end

---@param p0 malice.Thing
---@param p1 number
function game._0x966C42A658E1B4E8(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._0x98BD55FC51470162(p0, p1) end

---@param p0 boolean
function game._0x98CB030ADFD471EF(p0) end

---@param p0 malice.Thing
function game._0x98EC55ADF4C56654(p0) end

---@param p0 number
function game._0x99493085D9FE3483(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x9B018BA07C9BDEA3(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x9BA014F6206A6627(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0x9DE5C2D4763927E9(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x9F5C423BCDBE8347(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xA037B6BDB9712179(p0, p1) end

---@param p0 integer
---@return integer
function game._0xA0A8E2F9BB2F0509(p0) end

---@param p0 integer|string
---@return integer
function game._0xA1607A446D5B2865(p0) end

---@param p0 malice.Thing
function game._0xA21A9B863500F9D0(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._0xA2EC0942BAD52D3C(p0, p1) end

---@param p0 any
---@param p1 integer
---@return malice.Thing
---@return any ...
function game._0xA43BF4BA172830DA(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xA57AD1B55EB4E1D8(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xA5A0127C4208D043(p0, p1) end

---@param p0 integer
function game._0xA5E119F695244DFB(p0) end

---@param p0 malice.Thing
function game._0xA61F8F084BE6748A(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xA65A49DF750B91AE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 boolean
function game._0xA65DE3A60F3447F0(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
---@param p3 number
---@return boolean
function game._0xA82B4234B92EEF97(p0, p1, p2, p3) end

---@param p0 malice.Thing
function game._0xA87E58867CC7A463(p0) end

---@param p0 malice.Thing
function game._0xAB23D30A68850FA4(p0) end

---@param p0 integer
function game._0xACB7F5570B7A3CA0(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
function game._0xACC25696A15377DC(p0, p1, p2) end

---@param p0 integer
---@return boolean
function game._0xAD99F2BEBF0B1BA8(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._0xAFD758C5B0C02604(p0, p1) end

---@param p0 integer
---@return boolean
function game._0xB02B860C01D73770(p0) end

---@param p0 malice.Thing
function game._0xB1F8CF64CD9B6CBB(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xB296653CEE857CE8(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 any
---@return any ...
function game._0xB31DFDF237EA0F9A(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game._0xB35BDC5ED8786CF9(p0) end

---@param p0 integer
---@param p1 integer
function game._0xB43236C66B9511CB(p0, p1) end

---@param p0 integer|string
---@param p1 any
---@return any ...
function game._0xB5A5A173743AAAFC(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xB60F8316E79B116D(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
function game._0xB666544A553F11C4(p0, p1) end

---@param p0 integer
function game._0xB715BE854CEFEE53(p0) end

---@param p0 integer
function game._0xB7E47CDFD0425CF1(p0) end

---@param p0 malice.Thing
function game._0xB80152FBA17FCA26(p0) end

---@param p0 malice.Thing
function game._0xB81803F7C1D71069(p0) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0xB8BE88D853EF6F30(p0, p1) end

---@param p0 malice.Thing
---@return number
function game._0xB91B80B6976DC1F1(p0) end

---@param p0 integer
---@param p1 boolean
function game._0xB9779FC2E144E599(p0, p1) end

---@param p0 integer
function game._0xB9C4B7B3F8775C43(p0) end

---@param p0 malice.Thing
function game._0xBA5FD42BD0178906(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
function game._0xBA8FE47081B718C3(p0, p1, p2) end

---@param p0 any
---@return boolean
---@return any ...
function game._0xBAC8226ED3D4F272(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0xBB571B3FB0D89FC1(p0, p1, p2) end

---@param p0 malice.Thing
---@return integer
function game._0xBC408BA01CA9B0AA(p0) end

---@param p0 malice.Thing
function game._0xBE805B0AA4322FE8(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game._0xBE80DABA3149E5B4(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game._0xBF02DDDA499ADDB5(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xBF113FA5B6CEF325(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0xBF2AA3CD5056E70C(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xBF558117C8A3D062(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xBFAF3D9680FAF84A(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._0xC1ADE66288E969C9(p0, p1) end

---@param p0 any
---@param p1 malice.Vec
---@param p2 number
---@param p3 boolean
---@param p4 boolean
---@param p5 any
---@param p6 any
---@param p7 integer
---@param p8 boolean
---@param p9 malice.Thing
---@param p10 integer
---@return integer
---@return any ...
function game._0xC3A8018F37C83A00(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 any
---@return boolean
---@return any ...
function game._0xC50B713D7C403882(p0, p1, p2) end

function game._0xC5F52DB2A1AC9E26() end

---@param p0 malice.Thing
---@return integer
function game._0xC70D608404473FE8(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
---@param p3 boolean
function game._0xC753288C9B024633(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0xC9B528B5CB1222A6(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xCA018921C3D2107A(p0) end

---@param p0 integer
---@return boolean
function game._0xCAFD8DEBD7A755B7(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@param p3 boolean
function game._0xCC6FFA99B91E0EFC(p0, p1, p2, p3) end

---@return boolean
function game._0xCD6103EB2469194B() end

---@param p0 malice.Thing
---@return boolean
function game._0xCE9DC6B2D62696E0(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xCF589DFC76C97EBE(p0, p1) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 number
---@param p3 boolean
---@param p4 boolean
---@param p5 boolean
---@param p6 any
---@param p7 boolean
---@param p8 number
---@param p9 any
---@param p10 integer
---@return integer
---@return any ...
function game._0xCF902F3C2A90438D(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xCFA7227120B4BF6D(p0, p1) end

---@param p0 malice.Thing
function game._0xCFD4D778F92C407C(p0) end

---@param p0 malice.Thing
---@return integer
function game._0xD02624B2F79FC723(p0) end

---@param p0 any
---@return malice.Thing
---@return any ...
function game._0xD067A1AF27B1112F(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0xD1E1C64DF6DEA04F(p0, p1, p2) end

---@param p0 malice.Thing
---@return integer
function game._0xD2089D29DD0ED348(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 boolean
function game._0xD34A375954DCB0DA(p0, p1, p2) end

---@param p0 malice.Thing
function game._0xD3D194E53D8A2876(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xD4284D0DB6C62766(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xD5EB02416EA6AA82(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0xD694CD2B5ED980B4(p0) end

---@param p0 malice.Thing
---@return integer
function game._0xD7A983AE08CAD2D6(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xD90C8057DCE6B7D1(p0) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 integer|string
function game._0xD97D0242193AB931(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game._0xD9AFB32292EBFD3B(p0) end

---@param p0 any
---@return any ...
function game._0xD9EA3C9383EA2D5F(p0) end

---@param p0 integer|string
---@return integer
function game._0xDA5A36CE85898F68(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._0xDB77266A4B13AB46(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xDC00F71BFBAAAB90(p0) end

---@param p0 integer
---@return boolean
function game._0xDC5C6EEADB8B5D41(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xDD4463DDB0170BA1(p0) end

---@param p0 integer
---@param p1 integer|string
function game._0xDD8467BEF78551EA(p0, p1) end

---@param p0 integer
function game._0xDECA532CA1D5FD7E(p0) end

---@param p0 malice.Thing
function game._0xE15FC0E50D632A34(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0xE25769A7AD5DB275(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game._0xE635BEA1F614CD7F(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return integer
function game._0xE8C86614412E22BD(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xE938BD84E5FBA373(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xE949B37B74251850(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0xE9B709953296CC38(p0, p1) end

---@param p0 malice.Thing
---@return number
function game._0xE9FD50E9639E69CC(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xEA1AD4B9D17F9CB9(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xEA1AD9F269938B4E(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return integer
function game._0xEA39920003C072AF(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0xEA8C9C6AE5A5C392(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0xEAEE5B3A3646ABBF(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xEBAC1F71D1A4A2E0(p0, p1) end

---@param p0 malice.Thing
function game._0xEBD9415696ACCF5C(p0) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 boolean
---@return boolean
---@return any ...
function game._0xEC17EE9CC45CD0F3(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game._0xEC62D94C3159124C(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 integer
function game._0xECDECAA4EBA97F19(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._0xEE6A12B8EBB94842(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
---@return malice.Vec
function game._0xEF631C3EEEA7FB66(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xEFD72B9234D304F3(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xF06F288995004337(p0, p1) end

---@param p0 any
---@param p1 any
---@return any ...
function game._0xF0959BCF3DE80019(p0, p1) end

---@param p0 malice.Thing
function game._0xF2E666008D26ABD8(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
---@param p3 boolean
function game._0xF3043095112DFF9F(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
---@return number
function game._0xF377EDDFD1720842(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
function game._0xF390851D9963DA7B(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0xF70DA920004908BA(p0) end

---@param p0 integer
function game._0xF7502F4A60B3D0A0(p0) end

---@param p0 malice.Thing
function game._0xF83F8C7E731618B1(p0) end

---@param p0 number
function game._0xF9FD66AF8509B6C3(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game._0xFA97E4101A5D2F1E(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xFACA287A3CDA126B(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xFD2A24DE2B008690(p0) end

---@param p0 malice.Thing
---@param p1 number
function game._0xFD9C071918446FC4(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
---@return boolean
function game._0xFDAB495C21F6C315(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xFDF5C2281251A7EC(p0, p1) end

function game._0xFE4BBB412D32DD2E() end

---@param p0 malice.Thing
---@return boolean
function game._0xFEFB9B03C69ACE9A(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return integer
function game._ADD_PED_STAY_OUT_VOLUME(p0, p1) end

---@param p0 integer
---@param p1 boolean
---@param p2 integer
---@return integer
function game._ADD_SCENARIO_BLOCKING_VOLUME(p0, p1, p2) end

---@return boolean
function game._ARE_ALL_AMBIENT_PED_RESERVATIONS_READY() end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 malice.Vec
---@param p3 malice.Vec
---@param p4 integer
---@param p5 boolean
function game._ATTACH_VOLUME_TO_ENTITY(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game._CAN_PED_HEAR_TARGET_PED(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
---@return boolean
function game._CHANGE_PED_STAMINA(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._CLEAR_PED_COMBAT_STYLE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._CLEAR_PED_COMBAT_STYLE_MOD(p0, p1) end

---@param p0 malice.Thing
function game._CLEAR_PED_DESIRED_LOCO_MOTION_TYPE(p0) end

---@param p0 malice.Thing
---@param p1 number
---@return number
function game._COMPUTE_PED_MOVE_BLEND_RATIO_FOR_MAX_SPEED(p0, p1) end

---@param p0 integer
---@param p1 malice.Thing
function game._DETACH_VOLUME_FROM_ENTITY(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 number
function game._FAKE_SET_PED_LOCO_INJURED(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer|string
function game._FORCE_PED_DEATH(p0, p1, p2) end

---@param p0 malice.Thing
---@return number
function game._GET_ACCURACY_AGAINST_LOCAL_PLAYER_MODIFIER(p0) end

---@param p0 malice.Thing
---@return boolean
function game._GET_BLOCKING_OF_NON_TEMPORARY_EVENTS(p0) end

---@param p0 malice.Thing
---@return malice.Thing
function game._GET_CARRIER_AS_HUMAN(p0) end

---@param p0 malice.Thing
---@return malice.Thing
function game._GET_CARRIER_AS_PED(p0) end

---@param p0 malice.Thing
---@return malice.Thing
function game._GET_FIRST_ENTITY_PED_IS_CARRYING(p0) end

---@param p0 malice.Thing
---@return integer
function game._GET_GROUP_FORMATION(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game._GET_IS_PED_IN_DISPUTE_WITH_PED(p0, p1) end

---@return integer
function game._GET_NUM_FREE_SLOTS_IN_PED_POOL() end

---@return integer
function game._GET_NUM_RESERVED_AMBIENT_PEDS_DESIRED() end

---@return integer
function game._GET_NUM_RESERVED_AMBIENT_PEDS_READY() end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._GET_PED_BLACKBOARD_BOOL(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return number
function game._GET_PED_BLACKBOARD_FLOAT(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return integer
function game._GET_PED_BLACKBOARD_HASH(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._GET_PED_BRAWLING_STYLE(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._GET_PED_COMBAT_ATTRIBUTE(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._GET_PED_DAMAGE_CLEANLINESS(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@return integer
function game._GET_PED_DEFENSIVE_VOLUME(p0, p1) end

---@param p0 malice.Thing
---@return number
function game._GET_PED_DRUNKNESS(p0) end

---@param p0 malice.Thing
---@return malice.Thing
function game._GET_PED_GRAPPLER(p0) end

---@param p0 malice.Thing
---@return integer
function game._GET_PED_GRAPPLE_STYLE(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@return boolean
function game._GET_PED_HAS_INTERACTED_WITH_PLAYER(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@return boolean
function game._GET_PED_HAS_SIMPLE_PLAYER_MEMORY_CHANGED(p0, p1, p2) end

---@param p0 malice.Thing
---@return number
function game._GET_PED_HEIGHT(p0) end

---@param p0 malice.Thing
---@return integer
function game._GET_PED_INTERACTION_PERSONALITY(p0) end

---@param p0 malice.Thing
---@return malice.Thing
function game._GET_PED_LAST_DROPPED_HAT(p0) end

---@param p0 malice.Thing
---@return number
function game._GET_PED_MAX_STAMINA(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@return malice.Thing
function game._GET_PED_REGISTER_PROP(p0, p1, p2) end

---@param p0 malice.Thing
---@return number
function game._GET_PED_SEEING_RANGE(p0) end

---@param p0 malice.Thing
---@return number
function game._GET_PED_STAMINA(p0) end

---@param p0 malice.Thing
---@return number
function game._GET_STAMINA_DEPLETION_MULTIPLIER(p0) end

---@param p0 malice.Thing
---@return number
function game._GET_STAMINA_RECHARGE_MULTIPLIER(p0) end

---@param p0 malice.Thing
---@return number
function game._GET_TOTAL_PED_DAMAGE_FROM_AI(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._HAS_PED_BEEN_SHOVED_RECENTLY(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._HAS_PED_EMOTIONAL_PRESET_LOADED(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
---@return boolean
function game._HAS_PED_SHOT_RECENTLY(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._IS_ANIMAL_SKINNED(p0) end

---@param p0 malice.Thing
---@return boolean
function game._IS_PED_CLIMBING_LADDER(p0) end

---@param p0 malice.Thing
---@return integer
function game._IS_PED_COWERING(p0) end

---@param p0 malice.Thing
---@return boolean
function game._IS_PED_DRUNK(p0) end

---@param p0 malice.Thing
---@return boolean
function game._IS_PED_INTIMIDATED(p0) end

---@param p0 malice.Thing
---@return boolean
function game._IS_PED_IN_NAVIGABLE_WATER(p0) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
---@param p3 boolean
---@return boolean
function game._IS_PED_IN_POINT(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game._IS_PED_LEADING_ANY_GROUP(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._IS_PED_USING_ACTION_MODE_2(p0) end

---@param p0 malice.Thing
---@return boolean
function game._IS_PED_VISIBILITY_TRACKED(p0) end

---@param p0 integer
---@return boolean
function game._IS_SCENARIO_BLOCKING_AREA_VALID(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
---@return boolean
function game._PED_APPLY_SPEECH_RELATIONSHIP(p0, p1) end

---@param p0 malice.Thing
function game._PED_CLEAR_LOCO_MOTION(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 malice.Thing
---@param p3 integer
---@param p4 integer
function game._PED_EMOTIONAL_PRESET_LOCO_MOTION(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._PED_REMOVE_SPEECH_RELATIONSHIP(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._PED_SET_SIMPLE_PLAYER_MEMORY(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._PED_WAS_KILLED_BY_HEADSHOT(p0) end

---@param p0 integer|string
---@param p1 malice.Thing
function game._REMOVE_MOTION_TYPE_ASSET(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._REMOVE_PED_BLACKBOARD_BOOL(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._REMOVE_PED_BLACKBOARD_FLOAT(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._REMOVE_PED_BLACKBOARD_HASH(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._REMOVE_PED_BLACKBOARD_INT(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._REMOVE_PED_EMOTIONAL_PRESET(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._REMOVE_PED_STAY_OUT_VOLUME(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
function game._REMOVE_TARGET(p0, p1) end

---@param p0 integer|string
---@param p1 malice.Thing
function game._REQUEST_MOTION_TYPE_ASSET(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._REQUEST_PED_EMOTIONAL_PRESET(p0, p1) end

---@param p0 integer
function game._RESERVE_AMBIENT_PEDS(p0) end

---@param p0 integer
function game._RESERVE_AMBIENT_PEDS_TOTAL(p0) end

---@param p0 malice.Thing
function game._RESET_PED_STAMINA(p0) end

---@param p0 malice.Thing
---@param p1 number
function game._RESTORE_PED_STAMINA(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game._SET_ACCURACY_AGAINST_LOCAL_PLAYER_MODIFIER(p0, p1) end

---@param p0 number
function game._SET_AMBIENT_PED_DENSITY_MULTIPLIER_THIS_FRAME(p0) end

---@param p0 malice.Thing
---@param p1 number
function game._SET_CURRENT_DEFENSE_AGAINST_PLAYERS_MODIFIER(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._SET_FORMATION_AUTO_ASSIGN_POSITION(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game._SET_HEALTH_RECHARGE_MULTIPLIER(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 malice.Vec
---@param p4 malice.Vec
---@param p5 number
function game._SET_PED_ACTIVATE_WOUND_EFFECT(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._SET_PED_ACTIVE_PLAYER_TYPE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@param p3 integer
function game._SET_PED_BLACKBOARD_BOOL(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
---@param p3 integer
function game._SET_PED_BLACKBOARD_FLOAT(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 integer
function game._SET_PED_BLACKBOARD_HASH(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 integer
function game._SET_PED_BLACKBOARD_INT(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._SET_PED_BRAWLING_STYLE(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._SET_PED_CAN_BE_LASSOED(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._SET_PED_COMBAT_ATTRIBUTE_HASH(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._SET_PED_COMBAT_BEHAVIOUR(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 integer
---@param p3 number
function game._SET_PED_COMBAT_STYLE(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 number
function game._SET_PED_COMBAT_STYLE_MOD(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
function game._SET_PED_DAMAGE_CLEANLINESS(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Vec
---@param p3 number
---@param p4 boolean
---@param p5 boolean
function game._SET_PED_DEFENSIVE_SPHERE_ATTACHED_TO_ENTITY(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 integer
function game._SET_PED_DESIRED_LOCO_MOTION_TYPE(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._SET_PED_DESIRES_GROUP(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 number
function game._SET_PED_DRUNKNESS(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 number
function game._SET_PED_HEADSHOT_DAMAGE_MULTIPLIER(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._SET_PED_HEALTH_CONFIG(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._SET_PED_INCAPACITATION_FLAGS(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._SET_PED_INTERACTION_PERSONALITY(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
---@return boolean
function game._SET_PED_MELEE_ACTION(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._SET_PED_PERSONALITY(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 malice.Vec
function game._SET_PED_RAGDOLL_BONE_SCALE(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 number
function game._SET_PED_VOICE_VOLUME(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game._SET_PED_WETNESS_AMOUNT(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
function game._SET_PLAYER_GREET_DISABLED_FOR_PED(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
function game._SET_REMOVE_PED_NETWORKED(p0, p1) end

---@param p0 malice.Thing
function game._SET_STAGED_PED_FLAG(p0) end

---@param p0 malice.Thing
---@param p1 number
function game._SET_STAMINA_DEPLETION_MULTIPLIER(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game._SET_STAMINA_RECHARGE_MULTIPLIER(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game._SET_TOTAL_PED_DAMAGE_FROM_AI(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 boolean
---@param p3 number
---@param p4 integer
---@param p5 number
---@return malice.Thing
function game._SHOOT_TRIGGER_AT_COORDS(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
function game._TOGGLE_PLAYER_PED_FLINCH(p0, p1, p2) end

---@param p0 integer
function game._UNRESERVE_AMBIENT_PEDS(p0) end

---@param p0 malice.Thing
---@param p1 number
function game._UPDATE_PED_WOUND_EFFECT(p0, p1) end

---@param p0 malice.Thing
function game._WARP_PED_OUT_OF_VEHICLE(p0) end
