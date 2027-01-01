---@meta
-- VEHICLE: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game.ARE_ANY_VEHICLE_SEATS_FREE(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game.ARE_PLANE_CONTROL_PANELS_INTACT(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game.ARE_WINGS_OF_PLANE_INTACT(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
function game.ATTACH_CONTAINER_TO_HANDLER_FRAME_WHEN_LINED_UP(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 number
function game.ATTACH_VEHICLE_TO_TRAILER(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 integer
---@param p3 boolean
---@param p4 boolean
function game.BRING_VEHICLE_TO_HALT(p0, p1, p2, p3, p4) end

function game.DELETE_ALL_TRAINS() end

---@param p0 any
---@return any ...
function game.DELETE_MISSION_TRAIN(p0) end

---@param p0 any
---@return any ...
function game.DELETE_VEHICLE(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
---@param p3 malice.Thing
function game.EXPLODE_VEHICLE(p0, p1, p2, p3) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 integer|string
---@param p3 integer
---@return malice.Thing
function game.GET_CLOSEST_VEHICLE(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@return malice.Thing
function game.GET_DRIVER_OF_VEHICLE(p0) end

---@param p0 malice.Thing
---@return malice.Thing
function game.GET_ENTITY_ATTACHED_TO_CARGOBOB(p0) end

---@param p0 malice.Thing
---@return malice.Thing
function game.GET_ENTITY_ATTACHED_TO_TOW_TRUCK(p0) end

---@param p0 malice.Thing
---@return integer
function game.GET_LANDING_GEAR_STATE(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return malice.Thing
function game.GET_LAST_PED_IN_VEHICLE_SEAT(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game.GET_NUMBER_OF_VEHICLE_COLOURS(p0) end

---@param p0 malice.Thing
---@return integer
function game.GET_NUMBER_OF_VEHICLE_DOORS(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return malice.Thing
function game.GET_PED_IN_VEHICLE_SEAT(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return malice.Thing
function game.GET_TRAIN_CARRIAGE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return number
function game.GET_VEHICLE_ACCELERATION(p0, p1) end

---@param p0 malice.Thing
---@return malice.Thing
function game.GET_VEHICLE_ATTACHED_TO_CARGOBOB(p0) end

---@param p0 malice.Thing
---@return number
function game.GET_VEHICLE_BODY_HEALTH(p0) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 any
---@return any ...
function game.GET_VEHICLE_COLOURS(p0, p1, p2) end

---@param p0 malice.Thing
---@return number
function game.GET_VEHICLE_DIRT_LEVEL(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game.GET_VEHICLE_DOORS_LOCKED_FOR_PLAYER(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return number
function game.GET_VEHICLE_DOOR_ANGLE_RATIO(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game.GET_VEHICLE_DOOR_LOCK_STATUS(p0) end

---@param p0 malice.Thing
---@return number
function game.GET_VEHICLE_ENGINE_HEALTH(p0) end

---@param p0 malice.Thing
---@return number
function game.GET_VEHICLE_ENVEFF_SCALE(p0) end

---@param p0 malice.Thing
---@return number
function game.GET_VEHICLE_ESTIMATED_MAX_SPEED(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return integer
function game.GET_VEHICLE_INDIVIDUAL_DOOR_LOCK_STATUS(p0, p1) end

---@param p0 any
---@return boolean
---@return any ...
function game.GET_VEHICLE_IS_DUMMY(p0) end

---@param p0 malice.Thing
---@return integer
function game.GET_VEHICLE_LAYOUT_HASH(p0) end

---@param p0 malice.Thing
---@return integer
function game.GET_VEHICLE_MAX_NUMBER_OF_PASSENGERS(p0) end

---@param p0 integer|string
---@return integer
function game.GET_VEHICLE_MODEL_NUMBER_OF_SEATS(p0) end

---@param p0 malice.Thing
---@return integer
function game.GET_VEHICLE_NUMBER_OF_PASSENGERS(p0) end

---@param p0 malice.Thing
---@return number
function game.GET_VEHICLE_NUM_OF_BROKEN_LOOSEN_PARTS(p0) end

---@param p0 malice.Thing
---@return integer
function game.GET_VEHICLE_NUM_OF_BROKEN_OFF_PARTS(p0) end

---@param p0 malice.Thing
---@return number
function game.GET_VEHICLE_PETROL_TANK_HEALTH(p0) end

---@param p0 malice.Thing
---@return integer
function game.GET_VEHICLE_PLATE_TYPE(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game.GET_VEHICLE_TRAILER_VEHICLE(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game.GET_VEHICLE_TYRES_CAN_BURST(p0) end

---@return boolean
function game.HAS_INSTANT_FILL_VEHICLE_POPULATION_FINISHED() end

---@param p0 integer
---@return boolean
function game.HAS_VEHICLE_ASSET_LOADED(p0) end

function game.INSTANTLY_FILL_VEHICLE_POPULATION() end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game.IS_ENTITY_ATTACHED_TO_HANDLER_FRAME(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
---@param p3 boolean
---@param p4 boolean
---@return boolean
function game.IS_ENTRY_POINT_FOR_SEAT_CLEAR(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
---@param p3 boolean
---@return boolean
function game.IS_HELI_PART_BROKEN(p0, p1, p2, p3) end

---@param p0 integer|string
---@return boolean
function game.IS_THIS_MODEL_A_BOAT(p0) end

---@param p0 any
---@return boolean
---@return any ...
function game.IS_THIS_MODEL_A_CAR(p0) end

---@param p0 any
---@return boolean
---@return any ...
function game.IS_THIS_MODEL_A_HELI(p0) end

---@param p0 any
---@return boolean
---@return any ...
function game.IS_THIS_MODEL_A_JETSKI(p0) end

---@param p0 any
---@return boolean
---@return any ...
function game.IS_THIS_MODEL_A_PLANE(p0) end

---@param p0 any
---@return boolean
---@return any ...
function game.IS_THIS_MODEL_A_QUADBIKE(p0) end

---@param p0 integer|string
---@return boolean
function game.IS_THIS_MODEL_A_TRAIN(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_VEHICLE_ALARM_ACTIVATED(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game.IS_VEHICLE_A_CONVERTIBLE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game.IS_VEHICLE_DOOR_FULLY_OPEN(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
---@return boolean
function game.IS_VEHICLE_DRIVEABLE(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game.IS_VEHICLE_EXTRA_TURNED_ON(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game.IS_VEHICLE_IN_BURNOUT(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
---@return boolean
function game.IS_VEHICLE_MODEL(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game.IS_VEHICLE_ON_ALL_WHEELS(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game.IS_VEHICLE_SEAT_FREE(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game.IS_VEHICLE_SIREN_AUDIO_ON(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_VEHICLE_SIREN_ON(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_VEHICLE_SPRAYABLE(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_VEHICLE_STOLEN(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_VEHICLE_STOPPED(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_VEHICLE_STOPPED_AT_TRAFFIC_LIGHTS(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_VEHICLE_STUCK_ON_ROOF(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@return boolean
function game.IS_VEHICLE_STUCK_TIMER_UP(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@return boolean
function game.IS_VEHICLE_TYRE_BURST(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game.IS_VEHICLE_WEAPON_DISABLED(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game.IS_VEHICLE_WINDOW_INTACT(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game.IS_VEHICLE_WRECKED(p0) end

---@param p0 malice.Thing
function game.LOWER_FORKLIFT_FORKS(p0) end

---@param p0 malice.Thing
---@param p1 number
function game.MODIFY_VEHICLE_TOP_SPEED(p0, p1) end

---@param p0 integer
function game.REMOVE_VEHICLE_ASSET(p0) end

---@param p0 integer
function game.REMOVE_VEHICLE_COMBAT_AVOIDANCE_AREA(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game.REMOVE_VEHICLE_WINDOW(p0, p1) end

---@param p0 integer|string
---@param p1 integer
function game.REQUEST_VEHICLE_ASSET(p0, p1) end

---@param p0 malice.Thing
function game.REQUEST_VEHICLE_HIGH_DETAIL_MODEL(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game.RESET_VEHICLE_STUCK_TIMER(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.RESET_VEHICLE_WHEELS(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game.ROLL_DOWN_WINDOW(p0, p1) end

---@param p0 malice.Thing
function game.ROLL_DOWN_WINDOWS(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game.ROLL_UP_WINDOW(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_ALLOW_VEHICLE_EXPLODES_ON_CONTACT(p0, p1) end

function game.SET_ALL_VEHICLE_GENERATORS_ACTIVE() end

---@param p0 malice.Vec
---@param p1 malice.Vec
---@param p2 boolean
---@param p3 boolean
function game.SET_ALL_VEHICLE_GENERATORS_ACTIVE_IN_AREA(p0, p1, p2, p3) end

---@param p0 number
function game.SET_AMBIENT_VEHICLE_RANGE_MULTIPLIER_THIS_FRAME(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_BOAT_ANCHOR(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_BOAT_DISABLE_AVOIDANCE(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_BOAT_IGNORE_LAND_PROBES(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_BOAT_LOW_LOD_ANCHOR_DISTANCE(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
function game.SET_BOAT_REMAINS_ANCHORED_WHILE_PLAYER_IS_DRIVER(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_BOAT_SINKS_WHEN_WRECKED(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_CAN_ADJUST_GROUND_CLEARANCE(p0, p1) end

---@param p0 boolean
function game.SET_DISABLE_RANDOM_TRAINS_THIS_FRAME(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_DISABLE_SUPERDUMMY(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_DISABLE_VEHICLE_ENGINE_FIRES(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_DISABLE_VEHICLE_PETROL_TANK_DAMAGE(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_DISABLE_VEHICLE_PETROL_TANK_FIRES(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_DONT_ALLOW_PLAYER_TO_ENTER_VEHICLE_IF_LOCKED_FOR_PLAYER(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game.SET_DOOR_ALLOWED_TO_BE_BROKEN_OFF(p0, p1, p2) end

---@param p0 boolean
function game.SET_ENABLE_VEHICLE_SLIPSTREAMING(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_FORCE_HD_VEHICLE(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_FORCE_VEHICLE_ENGINE_DAMAGE_BY_BULLET(p0, p1) end

---@param p0 any
---@param p1 boolean
---@return any ...
function game.SET_MISSION_TRAIN_AS_NO_LONGER_NEEDED(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
function game.SET_MISSION_TRAIN_COORDS(p0, p1, p2) end

---@param p0 number
function game.SET_PARKED_VEHICLE_DENSITY_MULTIPLIER_THIS_FRAME(p0) end

---@param p0 boolean
function game.SET_RANDOM_BOATS(p0) end

---@param p0 boolean
function game.SET_RANDOM_TRAINS(p0) end

---@param p0 number
function game.SET_RANDOM_VEHICLE_DENSITY_MULTIPLIER_THIS_FRAME(p0) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_SPECIAL_FLIGHT_MODE_RATIO(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_TRAIN_CRUISE_SPEED(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_TRAIN_SPEED(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_TRAIN_STOPS_FOR_STATIONS(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_TRANSFORM_RATE_FOR_ANIMATION(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_ACTIVE_DURING_PLAYBACK(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game.SET_VEHICLE_ACTIVE_FOR_PED_NAVIGATION(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_ACT_AS_IF_HAS_SIREN_ON(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_ACT_AS_IF_HIGH_SPEED_FOR_FRAG_SMASHING(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_AI_CAN_USE_EXCLUSIVE_SEATS(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_ALARM(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_ALLOW_HOMING_MISSLE_LOCKON(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_ALLOW_HOMING_MISSLE_LOCKON_SYNCED(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
function game.SET_VEHICLE_AUTOMATICALLY_ATTACHES(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_VEHICLE_BODY_HEALTH(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_BURNOUT(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_CAN_BE_TARGETTED(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_CAN_BE_USED_BY_FLEEING_PEDS(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_CAN_BE_VISIBLY_DAMAGED(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_CAN_BREAK(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_VEHICLE_CHEAT_POWER_INCREASE(p0, p1) end

---@param p0 number
function game.SET_VEHICLE_DENSITY_MULTIPLIER_THIS_FRAME(p0) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_VEHICLE_DIRT_LEVEL(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game.SET_VEHICLE_DOORS_LOCKED(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_DOORS_LOCKED_FOR_ALL_PLAYERS(p0, p1) end

---@param p0 any
---@param p1 any
---@param p2 any
---@param p3 boolean
---@return any ...
function game.SET_VEHICLE_DOORS_LOCKED_FOR_PLAYER(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_DOORS_SHUT(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game.SET_VEHICLE_DOOR_BROKEN(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 number
function game.SET_VEHICLE_DOOR_CONTROL(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@param p3 boolean
---@param p4 boolean
function game.SET_VEHICLE_DOOR_LATCHED(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@param p3 boolean
function game.SET_VEHICLE_DOOR_OPEN(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game.SET_VEHICLE_DOOR_SHUT(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_ENGINE_CAN_DEGRADE(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_VEHICLE_ENGINE_HEALTH(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
---@param p3 boolean
function game.SET_VEHICLE_ENGINE_ON(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
function game.SET_VEHICLE_EXCLUSIVE_DRIVER(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_EXPLODES_ON_HIGH_EXPLOSION_DAMAGE(p0, p1) end

---@param p0 malice.Thing
function game.SET_VEHICLE_FIXED(p0) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 boolean
function game.SET_VEHICLE_FORWARD_SPEED(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_VEHICLE_FRICTION_OVERRIDE(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_FULLBEAM(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_GRAVITY(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_HANDBRAKE(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_HAS_BEEN_OWNED_BY_PLAYER(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_HAS_MUTED_SIRENS(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_HAS_STRONG_AXLES(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_HAS_UNBREAKABLE_LIGHTS(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
function game.SET_VEHICLE_INDICATOR_LIGHTS(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
function game.SET_VEHICLE_INDIVIDUAL_DOORS_LOCKED(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_INFLUENCES_WANTED_LEVEL(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_INTERIORLIGHT(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_IS_CONSIDERED_BY_PLAYER(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_IS_RACING(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_IS_STOLEN(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_KEEP_ENGINE_ON_WHEN_ABANDONED(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game.SET_VEHICLE_LIGHTS(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_LIGHT_MULTIPLIER(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_LIMIT_SPEED_WHEN_PLAYER_INACTIVE(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_VEHICLE_LOD_MULTIPLIER(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_VEHICLE_MAX_SPEED(p0, p1) end

---@param p0 integer|string
---@param p1 boolean
function game.SET_VEHICLE_MODEL_IS_SUPPRESSED(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game.SET_VEHICLE_MOD_KIT(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_NOT_STEALABLE_AMBIENTLY(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 integer
---@param p3 boolean
---@return boolean
function game.SET_VEHICLE_ON_GROUND_PROPERLY(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
---@param p3 malice.Thing
function game.SET_VEHICLE_OUT_OF_CONTROL(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_VEHICLE_PETROL_TANK_HEALTH(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
function game.SET_VEHICLE_PROVIDES_COVER(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Thing
---@param p3 boolean
---@param p4 boolean
function game.SET_VEHICLE_SHOOT_AT_TARGET(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_SIREN(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_STAYS_FROZEN_WHEN_CLEANED_UP(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_VEHICLE_STEER_BIAS(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_STOP_INSTANTLY_WHEN_PLAYER_INACTIVE(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_STRONG(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_TYRES_CAN_BURST(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@param p3 number
function game.SET_VEHICLE_TYRE_BURST(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
function game.SET_VEHICLE_TYRE_FIXED(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_UNDRIVEABLE(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_WHEELS_CAN_BREAK(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_VEHICLE_WHEELS_CAN_BREAK_OFF_WHEN_BLOW_UP(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_WHEELIE_ENABLED(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game.SKIP_TIME_IN_PLAYBACK_RECORDED_VEHICLE(p0, p1) end

---@param p0 malice.Thing
function game.STOP_BRINGING_VEHICLE_TO_HALT(p0) end

---@param p0 malice.Thing
function game.STOP_PLAYBACK_RECORDED_VEHICLE(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SUPPRESS_NEONS_ON_VEHICLE(p0, p1) end

---@param p0 malice.Thing
function game.TRACK_VEHICLE_VISIBILITY(p0) end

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
---@param p13 integer
---@return integer
---@return any ...
function game.VI_CREATE_VEHICLE_ASYNC(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x00D76C63BC94B752(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0x039B66B0C22181AA(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x045FA25F3C663376(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x04EAE2A0D72C38BF(p0, p1) end

---@param p0 integer
function game._0x05FF605F3F8037EC(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x065EEE33E7F82B83(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0x066BB7701A1F08A3(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game._0x070E39257F4E0EF0(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x07B4887FF02E094C(p0) end

---@param p0 malice.Thing
---@return number
function game._0x08DEC77710F86AAA(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return number
function game._0x098A5D55219FEBD4(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x09BC1070B32D8BD9(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0x0B586D9EFBE0BE69(p0) end

---@param p0 number
function game._0x0E6AB09603F21411(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x0EF09C0BCE05C4AD(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0x0F456975F69039B3(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x0FF237CD046BCD0F(p0, p1) end

function game._0x0FFFB09603F21411() end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
---@param p3 boolean
---@param p4 boolean
function game._0x10BB3CFC3250A9D5(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 number
function game._0x112FE25D2FF11EC7(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x119635536CC86D8E(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 number
---@param p3 number
function game._0x13BA7A0C119878CD(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@return boolean
function game._0x13D369A3CA56FC2B(p0) end

---@param p0 malice.Thing
---@param p1 number
function game._0x13F607AA1635F0E1(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x1440C81C22EFF31E(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0x148D253A58F70D6A(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@return boolean
function game._0x14E5F2782BB15189(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game._0x1595C752D7F33290(p0) end

---@param p0 malice.Thing
---@param p1 number
function game._0x15A8D414E7A35DC4(p0, p1) end

---@param p0 integer
---@return boolean
function game._0x15E60C8CAACBDB32(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@return number
function game._0x1721E2C44D50D142(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game._0x175210AED6D16017(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
function game._0x1782B2A3176DB5F1(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game._0x1A7C08EC2F2AD549(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x1AE2DB228675D0A9(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x1B34698A7F7E8794(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x1B9107B9A2DDFF65(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x1CCF9BB8A9653CFA(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x214452E3787C9FCD(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x219079AB3CB207EC(p0) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 boolean
function game._0x2190BED3ECEB9AE7(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
function game._0x22975C2F98FC759A(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x22DE892D5313DC2E(p0) end

---@param p0 any
---@return integer
---@return any ...
function game._0x23ABD12A62A2B452(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 integer
function game._0x23E82748BCEE97B8(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x2476D3254738006C(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x251E01C350C5B397(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x25E1A7CCE49C0CF5(p0, p1) end

---@param p0 any
---@return any ...
function game._0x266536A8D986F4B2(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x26C8AB6462ED073B(p0, p1) end

---@param p0 any
---@return integer
---@return any ...
function game._0x295D8BE7A3545C70(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x2A7DC0588CE58015(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x2B88CDD863B13AF6(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x2BDACD959D4223F0(p0) end

---@param p0 integer
function game._0x2C292C22B1BE19CE(p0) end

---@param p0 malice.Thing
function game._0x2CA2B25AA4F2F072(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0x2EC822AA99C53D68(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0x2FD5AD18F566B6A4(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@param p3 integer
---@param p4 integer
function game._0x322DBCF7D628E999(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@return boolean
function game._0x3B8DE6D73078E050(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x3C606152DC93FBC2(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x3C78FFBE0EB10A9B(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x3D4DCE627CB666A2(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x3DF58423E9949391(p0, p1) end

---@param p0 boolean
function game._0x40522ACF0F6C96B9(p0) end

---@param p0 integer
---@return integer
function game._0x40A1B1F0CA052032(p0) end

---@param p0 malice.Thing
function game._0x422CD0CBFB0FA862(p0) end

---@param p0 integer
---@param p1 integer
function game._0x4234BF4A3F9303AB(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
---@param p3 number
function game._0x44910DF88ADCA835(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@return number
function game._0x44C7D18B3358FD04(p0) end

---@param p0 malice.Thing
---@return malice.Thing
function game._0x482590AB1FA75036(p0) end

---@param p0 number
function game._0x48E24B3273B0167D(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x49332DB0E89E355E(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0x4A445400B6B64704(p0, p1) end

---@param p0 integer
---@return boolean
function game._0x4AF6ED37F0E84EF1(p0) end

---@param p0 boolean
function game._0x4B9F42360C260690(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x4BBD850EEB898E4A(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 integer
function game._0x4F5D183C846CFE99(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@return boolean
function game._0x4F69C0F97CCD0A35(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x50A8695BA4DD157D(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x50DA6AD7E0691AF6(p0, p1) end

---@param p0 malice.Thing
function game._0x52D51748927C61DD(p0) end

---@param p0 integer
---@return integer
function game._0x5339989DC27B1523(p0) end

---@param p0 any
---@return boolean
---@return any ...
function game._0x535078529427C5E3(p0) end

---@param p0 any
---@return boolean
---@return any ...
function game._0x53852E42645E00E9(p0) end

---@param p0 malice.Thing
---@param p1 number
function game._0x545A532061BB3115(p0, p1) end

---@param p0 number
function game._0x5500241FDEFFE663(p0) end

---@param p0 malice.Thing
---@param p1 number
function game._0x5575CDEB38C8B5A0(p0, p1) end

---@param p0 any
---@return any ...
function game._0x5860304CCB943C5F(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x587DBD5A922CB14D(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x5B8FBCE89C08F648(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
function game._0x5FC35E2C773B430B(p0, p1) end

---@param p0 any
---@return boolean
---@return any ...
function game._0x6241EB3F464A92E9(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x62DC67671EB57C32(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x644FAD83099BCA80(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
---@param p3 boolean
function game._0x656F4E4D7BF52DB0(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0x664FF060F67AC7ED(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 number
function game._0x67096786675FFCB9(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x6740619AD7787698(p0) end

---@param p0 malice.Thing
---@return number
function game._0x67DBA2EBEC606795(p0) end

---@param p0 any
---@param p1 integer
---@return boolean
---@return any ...
function game._0x68495DFA15517D68(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x698DDFF64BCF35EE(p0) end

---@param p0 malice.Thing
---@param p1 malice.Vec
function game._0x6A27F4C73C40C1A5(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game._0x6B5AE56CDDA2D72A(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 integer|string
function game._0x6B7AB5B6B0A7B729(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game._0x6CD4873A6CEDFAC5(p0) end

---@param p0 any
---@param p1 any
---@param p2 any
---@return boolean
---@return any ...
function game._0x71BAF6DA5F71A88F(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game._0x72108D977846C5D0(p0, p1) end

---@param p0 any
---@return integer
---@return any ...
function game._0x7279FD16F3057A70(p0) end

---@param p0 integer
---@param p1 boolean
---@param p2 boolean
---@param p3 boolean
function game._0x72BB4D8B509D51E6(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 number
function game._0x73406ED11F4030B6(p0, p1) end

---@param p0 integer
---@return integer
function game._0x745232A5EAF4CDBF(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x7467DC6EF5A16C74(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x75184D8663916D1F(p0) end

---@param p0 integer
---@param p1 boolean
function game._0x76FFD428E41FDC9E(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x778A1EDA835E6355(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x79C3A6DD968D5E7B(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x7A846B2858D4E40C(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x7B709051A1569264(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x7B82813A5F4CB43F(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x7DC679BC88D6D0F1(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@return malice.Thing
function game._0x81289C2011ED8A5D(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x815106AA134B48C1(p0, p1) end

---@param p0 integer
---@param p1 boolean
function game._0x82C5FC3BCF4C3D2F(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x8534B36C6846E0EF(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x8604DA1A956F997C(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x8753EB13DE77F4FC(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x88638E3B8C6873BA(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
function game._0x88EA2F09E464074E(p0, p1, p2) end

---@param p0 malice.Thing
---@return integer
function game._0x88F0FDBEF5048BA8(p0) end

---@param p0 malice.Thing
---@param p1 number
---@return boolean
function game._0x8CFC4B146284F076(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x8E42F445123DFA25(p0, p1) end

---@param p0 any
---@return integer
---@return any ...
function game._0x8EA42ED715E314E3(p0) end

---@param p0 malice.Thing
---@param p1 number
function game._0x900563B76B45FEF7(p0, p1) end

---@param p0 malice.Thing
function game._0x90DCE48DDC4A0657(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x9189233313C710AC(p0) end

---@param p0 any
---@return integer
---@return any ...
function game._0x9226881282A84EA0(p0) end

---@param p0 any
---@return integer
---@return any ...
function game._0x925CCED065F1D275(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x92D2F165D48A28BA(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 malice.Thing
---@param p3 any
---@param p4 any
---@return boolean
---@return any ...
function game._0x9399B76927E69743(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x93B1AD06A957D264(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0x93B934401587D3FF(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x94B68849B4AE98AD(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x965BAB901B3D392E(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0x96FB48A4A6113751(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0x987CB4E695EEC1BF(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x9A0C5429826FCC3C(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x9C072E35609D58C4(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x9C80E5122448EE26(p0) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 any
---@return any ...
function game._0x9D3825FF88C2ACF0(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 number
function game._0x9D56A17DE82BD0C7(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 number
function game._0x9E756C70052AED9B(p0, p1, p2) end

---@param p0 integer
function game._0x9EBFC4FFDE6EFF9F(p0) end

---@param p0 boolean
function game._0x9FD6C1648663E139(p0) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0xA10B60B3B7652E54(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game._0xA1F1DEE0AEDBD5CF(p0, p1) end

---@param p0 integer
---@return boolean
function game._0xA2E21E7BB392A436(p0) end

---@param p0 malice.Thing
---@param p1 number
function game._0xA44FA5AF6C1D21B8(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xA6EC0A6FABFA920B(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xA6F550B006AEC831(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer|string
---@param p3 malice.Vec
---@param p4 boolean
---@param p5 boolean
---@param p6 boolean
function game._0xA7EA74E43F9AD851(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xA8021EF79500BB16(p0, p1) end

---@param p0 integer
---@return integer
function game._0xA81D93C14400F82A(p0) end

---@param p0 malice.Thing
---@param p1 number
function game._0xA8495F4E84092CC4(p0, p1) end

---@param p0 integer
---@return integer
function game._0xAC7E989CA0303B7A(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
function game._0xAD1695F626AD9EE8(p0, p1, p2) end

---@param p0 integer
---@param p1 integer|string
---@return boolean
function game._0xADDC96400AE6FA7A(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0xB242861C8F623782(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 any
---@return any ...
function game._0xB355AA74DF65D1B5(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xB45E11C68DBF9030(p0, p1) end

---@param p0 integer
---@param p1 boolean
function game._0xB4856771BA4C94BC(p0, p1) end

---@param p0 integer
---@return integer
function game._0xB5F440FBEDEBC47E(p0) end

---@param p0 malice.Thing
---@return integer
function game._0xB64AF11F02C23FA3(p0) end

---@param p0 integer
---@param p1 integer
function game._0xB720A727ED600671(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xB7820AED37E20D40(p0, p1) end

---@param p0 any
---@return boolean
---@return any ...
function game._0xB9874E62FB539C94(p0) end

---@param p0 malice.Thing
---@return integer
function game._0xB9A1D69F41F0839E(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xBA26F0546829725B(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xBC58A442E1F84703(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xBD1954EDD1219FC6(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@param p4 integer
function game._0xBF127666B81CD656(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xBF8DB1700AE93DC1(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0xC08ADF8833F50C7F(p0, p1, p2) end

---@param p0 any
---@return integer
---@return any ...
function game._0xC25D404CF77FA2CD(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xC29302BCC12E9057(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xC427798F0A4DD78D(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xC4988093EB9C438F(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0xC5FDA9F7CD48D9FF(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xC6283BF84E39FF5B(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
function game._0xC8BFEBB65D78B4E6(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer|string
---@return boolean
function game._0xC981A23D29869D65(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game._0xCF8C9C9D77880E7A(p0, p1) end

---@param p0 boolean
function game._0xCFC712C3B62452DB(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0xD1B461FC37233075(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game._0xD1C9210493224FBF(p0, p1) end

---@param p0 boolean
function game._0xD377B03B40FA2AC5(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xD5DF19643D726C73(p0, p1) end

---@param p0 any
---@param p1 integer
---@return boolean
---@return any ...
function game._0xD6AEBF3B054E328C(p0, p1) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@return integer
---@return any ...
function game._0xDA34BB10F77B476C(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
function game._0xDC187D6CAD049810(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xDC8C912209CD9763(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xDD0FC4180A6C4582(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game._0xE01AA75E6EB59490(p0, p1) end

---@param p0 number
function game._0xE0650B81A99AC517(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xE0EF4FFB6A7C23C7(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
function game._0xE385B1084ABE6B63(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@param p3 integer
---@param p4 integer
function game._0xE4DD7ADCA161102B(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0xE56DFA02B0C7B1A4(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xE58DF7C6A242574A(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xE6589CA2122D5D42(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game._0xE692876F0EBD24C2(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xE80895E54AD301C5(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xE8C4A6C5DC9806C9(p0) end

---@param p0 integer
---@param p1 boolean
function game._0xE92A63AAFC1B8176(p0, p1) end

---@param p0 any
---@return boolean
---@return any ...
function game._0xEAFCEB0E8164EABF(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xEE1A7C2D94AC0B47(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
function game._0xEEDDB7D504899937(p0, p1, p2) end

---@param p0 malice.Thing
function game._0xEF04CB3267A60B06(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xEF7185CF3B34C7C6(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0xF130C437FD58B580(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xF1A556FF345A1F7A(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xF293FF178DF6CD4B(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 integer
function game._0xF572D40E6E37C972(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@return integer
function game._0xF5794C05D9290ABC(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xF6EEA69D3C3FC26A(p0) end

---@param p0 integer
---@param p1 integer
function game._0xF93F240A8AF21800(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xFA465116B7A4FA10(p0, p1) end

---@param p0 malice.Vec
---@param p1 integer
function game._0xFA91C563F03ADBB8(p0, p1) end

---@param p0 malice.Thing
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
---@return boolean
---@return any ...
function game._0xFC851E041F21E0DA(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xFED1D54B28B0B6C3(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xFFE64C367C8FF442(p0, p1) end

---@param p0 integer|string
---@return integer
function game._GET_NUM_CARS_FROM_TRAIN_CONFIG(p0) end

---@param p0 malice.Thing
---@return malice.Thing
function game._GET_TRAIN_CAR(p0) end

---@param p0 malice.Thing
---@return integer
function game._GET_TRAIN_CARRIAGE_TRAILER_NUMBER(p0) end

---@param p0 integer|string
---@param p1 integer
---@return integer
function game._GET_TRAIN_MODEL_FROM_TRAIN_CONFIG_BY_CAR_INDEX(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._HAS_TRAIN_LOADED(p0) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 number
---@return boolean
function game._IS_BOAT_GROUNDED(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game._IS_VEHICLE_BROUGHT_TO_HALT(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._IS_VEHICLE_DOOR_BROKEN(p0, p1) end

---@param p0 integer
---@param p1 boolean
---@param p2 boolean
function game._SET_ALL_VEHICLE_GENERATORS_DISABLED_FOR_VOLUME(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
---@param p3 integer
function game._SET_CARGO_COMPARTMENT_OPEN(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._SET_LONGARM_CARRY_LIMIT(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._SET_TRAIN_DESTRUCTION_ENABLED(p0, p1) end

---@param p0 malice.Thing
function game._SET_TRAIN_LEAVE_STATION(p0) end

---@param p0 malice.Thing
---@param p1 number
function game._SET_VEHICLE_MUD_LEVEL(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 malice.Vec
function game._SET_VEHICLE_ROAD_LINK_FORCED(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 number
function game._SET_VEHICLE_WET_LEVEL(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@param p3 boolean
function game._TRIGGER_TRAIN_WHISTLE(p0, p1, p2, p3) end
