---@meta
-- TASK: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 number
function game.ADD_FLEE_TARGET_PED(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
function game.ASSISTED_MOVEMENT_SET_ROUTE_PROPERTIES(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game.CAN_START_ITEM_INTERACTION(p0, p1) end

---@param p0 malice.Thing
function game.CLEAR_PED_SECONDARY_TASK(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
function game.CLEAR_PED_TASKS(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
function game.CLEAR_PED_TASKS_IMMEDIATELY(p0, p1, p2) end

---@param p0 any
---@return any ...
function game.CLEAR_SEQUENCE_TASK(p0) end

---@param p0 integer
function game.CLOSE_SEQUENCE_TASK(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 malice.Vec
---@param p3 number
---@param p4 any
---@param p5 number
---@param p6 boolean
---@return malice.Thing
---@return any ...
function game.CREATE_SCENARIO_POINT_HASH(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer|string
---@param p3 malice.Vec
---@param p4 number
---@param p5 any
---@param p6 number
---@param p7 boolean
---@return malice.Thing
---@return any ...
function game.CREATE_SCENARIO_POINT_HASH_ATTACHED_TO_ENTITY(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 malice.Thing
function game.CUFF_PED(p0) end

---@param p0 malice.Thing
---@return boolean
function game.DOES_SCENARIO_POINT_EXIST(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
---@param p3 boolean
---@return boolean
function game.DOES_SCRIPTED_COVER_POINT_EXIST_AT_COORDS(p0, p1, p2, p3) end

---@param p0 malice.Vec
---@param p1 integer|string
---@param p2 number
---@param p3 boolean
---@param p4 boolean
---@return malice.Thing
function game.FIND_SCENARIO_OF_TYPE_HASH(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@return integer
function game.GET_ACTIVE_VEHICLE_MISSION_TYPE(p0) end

---@param p0 malice.Thing
---@return boolean
function game.GET_IS_CARRIABLE_ENTITY(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game.GET_IS_TASK_ACTIVE(p0, p1) end

---@param p0 integer
---@return boolean
function game.GET_IS_WAYPOINT_RECORDING_LOADED(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@return integer
function game.GET_ITEM_INTERACTION_ITEM_ID(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game.GET_ITEM_INTERACTION_STATE(p0) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 any
---@return integer
---@return any ...
function game.GET_NAVMESH_ROUTE_DISTANCE_REMAINING(p0, p1, p2) end

---@param p0 malice.Thing
---@return integer
function game.GET_NAVMESH_ROUTE_RESULT(p0) end

---@param p0 malice.Thing
---@return number
function game.GET_PED_DESIRED_MOVE_BLEND_RATIO(p0) end

---@param p0 malice.Thing
---@return integer
function game.GET_PED_WAYPOINT_PROGRESS(p0) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 any
---@return integer
---@return any ...
function game.GET_SCENARIO_POINTS_IN_AREA(p0, p1, p2) end

---@param p0 integer
---@return malice.Vec
function game.GET_SCRIPTED_COVER_POINT_COORDS(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 boolean
---@return integer
function game.GET_SCRIPT_TASK_STATUS(p0, p1, p2) end

---@param p0 malice.Thing
---@return integer
function game.GET_SEQUENCE_PROGRESS(p0) end

---@param p0 malice.Thing
---@return integer
function game.GET_VEHICLE_WAYPOINT_PROGRESS(p0) end

---@param p0 malice.Thing
---@return integer
function game.GET_VEHICLE_WAYPOINT_TARGET_POINT(p0) end

---@param p0 integer
---@param p1 integer
---@return number
function game.GET_WAYPOINT_DISTANCE_ALONG_ROUTE(p0, p1) end

---@param p0 number
---@return boolean
function game.IS_MOVE_BLEND_RATIO_RUNNING(p0) end

---@param p0 number
---@return boolean
function game.IS_MOVE_BLEND_RATIO_SPRINTING(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game.IS_PED_ACTIVE_IN_SCENARIO(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game.IS_PED_BEING_ARRESTED(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_CUFFED(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game.IS_PED_EXITING_SCENARIO(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_GETTING_UP(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_IN_WRITHE(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_RUNNING(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game.IS_PED_RUNNING_TASK_ITEM_INTERACTION(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_SPRINTING(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_STILL(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_STRAFING(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_PED_WALKING(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game.IS_WAYPOINT_PLAYBACK_GOING_ON_FOR_PED(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game.IS_WAYPOINT_PLAYBACK_GOING_ON_FOR_VEHICLE(p0, p1) end

---@param p0 malice.Thing
function game.MAKE_OBJECT_NOT_CARRIABLE(p0) end

---@param p0 any
---@return any ...
function game.OPEN_SEQUENCE_TASK(p0) end

---@param p0 malice.Thing
---@return boolean
function game.PED_HAS_USE_SCENARIO_TASK(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game.PLAY_ENTITY_SCRIPTED_ANIM(p0, p1) end

---@param p0 integer
function game.REMOVE_COVER_POINT(p0) end

---@param p0 integer
function game.REMOVE_WAYPOINT_RECORDING(p0) end

---@param p0 integer
function game.REQUEST_WAYPOINT_RECORDING(p0) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_DRIVE_TASK_CRUISE_SPEED(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
function game.SET_DRIVE_TASK_DRIVING_STYLE(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_DRIVE_TASK_MAX_CRUISE_SPEED(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Thing
---@param p3 malice.Vec
function game.SET_MOUNTED_WEAPON_TARGET(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_NEXT_DESIRED_MOVE_STATE(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_PED_DESIRED_MOVE_BLEND_RATIO(p0, p1) end

---@param p0 integer
---@param p1 integer
function game.SET_SEQUENCE_TO_REPEAT(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game.SET_TASK_VEHICLE_CHASE_BEHAVIOR_FLAG(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_TASK_VEHICLE_CHASE_IDEAL_PURSUIT_DISTANCE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game.STOP_ANIM_PLAYBACK(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 number
function game.STOP_ANIM_TASK(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 integer
function game.TASK_ACHIEVE_HEADING(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
function game.TASK_ANIMAL_ALERTED(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 boolean
---@param p4 boolean
function game.TASK_ANIMAL_UNALERTED(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 malice.Thing
function game.TASK_ARREST_PED(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
function game.TASK_BARK(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Thing
---@param p3 malice.Thing
---@param p4 malice.Vec
---@param p5 integer
---@param p6 number
---@param p7 integer|string
---@param p8 number
---@param p9 integer
function game.TASK_BOAT_MISSION(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 malice.Thing
---@param p3 integer|string
---@param p4 integer
function game.TASK_CARRIABLE(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
function game.TASK_CLEAR_DEFENSIVE_AREA(p0) end

---@param p0 malice.Thing
function game.TASK_CLEAR_LOOK_AT(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game.TASK_CLIMB(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 boolean
---@param p3 boolean
---@param p4 number
---@param p5 boolean
---@param p6 malice.Vec
function game.TASK_CLIMB_LADDER(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 any
---@param p3 boolean
---@return any ...
function game.TASK_COMBAT_ANIMAL_CHARGE_PED(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
function game.TASK_COMBAT_ANIMAL_WARN(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
---@param p3 integer
---@param p4 integer
---@param p5 integer
---@param p6 integer
---@param p7 number
function game.TASK_COMBAT_HATED_TARGETS(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer|string
---@param p3 integer
---@param p4 integer
---@param p5 integer
function game.TASK_COMBAT_PED(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game.TASK_CONFRONT(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 malice.Thing
---@param p3 integer
function game.TASK_COWER(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Thing
---@param p3 malice.Vec
---@param p4 number
---@param p5 integer
---@param p6 boolean
---@param p7 integer|string
function game.TASK_DRIVE_BY(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 malice.Thing
---@param p1 integer
function game.TASK_DUCK(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return integer
function game.TASK_ENTER_ANIM_SCENE(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
---@param p3 integer
---@param p4 number
---@param p5 integer
function game.TASK_ENTER_VEHICLE(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
function game.TASK_EVASIVE_ANIM(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game.TASK_EVERYONE_LEAVE_VEHICLE(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 integer
---@param p3 integer
function game.TASK_FLEE_COORD(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 malice.Vec
---@param p3 integer
---@param p4 any
---@return any ...
function game.TASK_FLEE_COORD_VIA(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
---@param p3 integer
function game.TASK_FLEE_PED(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Vec
---@param p3 integer
---@param p4 any
---@return any ...
function game.TASK_FLEE_PED_VIA(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 malice.Vec
---@param p3 number
---@param p4 number
function game.TASK_FLYING_CIRCLE(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 malice.Thing
function game.TASK_FLY_AWAY(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 malice.Vec
---@param p3 boolean
---@param p4 boolean
function game.TASK_FLY_TO_COORD(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 number
function game.TASK_FOLLOW_NAV_MESH_TO_COORD(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@return any ...
function game.TASK_FOLLOW_PAVEMENT_TO_COORD(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 any
---@param p6 any
---@param p7 any
---@return any ...
function game.TASK_FOLLOW_POINT_ROUTE(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Vec
---@param p3 number
---@param p4 integer
---@param p5 number
---@param p6 boolean
---@param p7 boolean
---@param p8 boolean
---@param p9 boolean
---@param p10 boolean
function game.TASK_FOLLOW_TO_OFFSET_OF_ENTITY(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10) end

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
---@return any ...
function game.TASK_FOLLOW_WAYPOINT_RECORDING_ADVANCED(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 boolean
function game.TASK_FORCE_MOTION_STATE(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 integer
function game.TASK_GOTO_ENTITY_OFFSET(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@param p7 integer
function game.TASK_GOTO_ENTITY_OFFSET_XY(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 any
---@param p6 integer
---@param p7 any
---@param p8 number
---@param p9 number
---@param p10 integer
---@return any ...
function game.TASK_GO_STRAIGHT_TO_COORD(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Vec
---@param p3 number
---@param p4 integer
---@param p5 integer
function game.TASK_GO_STRAIGHT_TO_COORD_RELATIVE_TO_ENTITY(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 malice.Vec
---@param p3 number
---@param p4 number
---@param p5 integer
---@param p6 integer
---@param p7 integer|string
function game.TASK_GO_TO_COORD_AND_AIM_AT_HATED_ENTITIES_NEAR_COORD(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
---@param p3 malice.Thing
---@param p4 boolean
---@param p5 integer|string
---@param p6 number
function game.TASK_GO_TO_COORD_ANY_MEANS(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
---@param p3 malice.Thing
---@param p4 boolean
---@param p5 integer|string
---@param p6 number
---@param p7 number
---@param p8 number
---@param p9 integer
---@param p10 number
function game.TASK_GO_TO_COORD_ANY_MEANS_EXTRA_PARAMS(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
---@param p3 malice.Thing
---@param p4 boolean
---@param p5 integer|string
---@param p6 number
---@param p7 number
---@param p8 number
---@param p9 integer
---@param p10 number
---@param p11 number
---@param p12 any
---@return any ...
function game.TASK_GO_TO_COORD_ANY_MEANS_EXTRA_PARAMS_WITH_CRUISE_SPEED(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 malice.Vec
---@param p3 number
---@param p4 number
---@param p5 integer
---@param p6 integer
---@param p7 integer|string
---@param p8 malice.Thing
function game.TASK_GO_TO_COORD_WHILE_AIMING_AT_COORD(p0, p1, p2, p3, p4, p5, p6, p7, p8) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
---@param p3 number
---@param p4 number
function game.TASK_GO_TO_ENTITY(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Vec
---@param p3 number
---@param p4 number
---@param p5 integer
---@param p6 integer
---@param p7 integer|string
function game.TASK_GO_TO_ENTITY_WHILE_AIMING_AT_COORD(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 integer
---@return integer
function game.TASK_GRAPPLE(p0) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
---@param p3 number
---@param p4 integer
function game.TASK_GUARD_ASSIGNED_DEFENSIVE_AREA(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 number
---@param p3 boolean
function game.TASK_GUARD_CURRENT_POSITION(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 malice.Thing
---@param p3 integer
---@param p4 integer
function game.TASK_HANDS_UP(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Vec
function game.TASK_HELI_CHASE(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Thing
---@param p3 malice.Thing
---@param p4 malice.Vec
---@param p5 integer
---@param p6 number
---@param p7 number
---@param p8 number
---@param p9 integer
---@param p10 number
---@param p11 integer
---@param p12 malice.Vec
---@param p13 malice.Vec
function game.TASK_HELI_MISSION(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 any
---@param p3 integer
---@return any ...
function game.TASK_INVESTIGATE(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 boolean
function game.TASK_JUMP(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game.TASK_KNOCKED_OUT(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
function game.TASK_LEAVE_ANY_VEHICLE(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
---@param p3 malice.Thing
---@param p4 any
---@param p5 integer
---@return any ...
function game.TASK_LEAVE_VEHICLE(p0, p1, p2, p3, p4, p5) end

---@param p0 any
---@return integer
---@return any ...
function game.TASK_MELEE(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
---@param p3 integer
---@param p4 number
function game.TASK_OPEN_VEHICLE_DOOR(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
function game.TASK_PARACHUTE(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
function game.TASK_PAUSE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game.TASK_PERFORM_SEQUENCE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 integer
function game.TASK_PERFORM_SEQUENCE_FROM_PROGRESS(p0, p1, p2, p3) end

---@param p0 malice.Thing
function game.TASK_PERSISTENT_CHARACTER(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Thing
---@param p3 malice.Thing
---@param p4 malice.Vec
---@param p5 integer
---@param p6 number
---@param p7 number
---@param p8 number
---@param p9 integer
---@param p10 malice.Vec
---@param p11 malice.Vec
function game.TASK_PLANE_MISSION(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Vec
---@param p3 malice.Vec
---@param p4 number
function game.TASK_PLANE_TAXI(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 integer
function game.TASK_PLANT_BOMB(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game.TASK_POLICE(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 integer
---@param p3 boolean
---@param p4 number
---@param p5 boolean
---@param p6 boolean
---@param p7 integer
---@param p8 boolean
---@param p9 boolean
---@param p10 boolean
function game.TASK_PUT_PED_DIRECTLY_INTO_COVER(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10) end

---@param p0 integer
function game.TASK_PUT_PED_DIRECTLY_INTO_GRAPPLE(p0) end

---@param p0 integer
function game.TASK_PUT_PED_DIRECTLY_INTO_MELEE(p0) end

---@param p0 malice.Thing
---@param p1 number
function game.TASK_RAPPEL_FROM_HELI(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Vec
---@param p3 integer|string
---@param p4 number
---@param p5 number
---@param p6 integer
function game.TASK_REACT(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 boolean
function game.TASK_RELOAD_WEAPON(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 number
---@param p3 number
---@param p4 number
function game.TASK_SEEK_CLEAR_LOS_TO_ENTITY(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 boolean
function game.TASK_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
function game.TASK_SET_SPHERE_DEFENSIVE_AREA(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game.TASK_SHOCKING_EVENT_REACT(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game.TASK_SHOOT_WITH_WEAPON(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
function game.TASK_SHUFFLE_TO_NEXT_VEHICLE_SEAT(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game.TASK_SKY_DIVE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game.TASK_STAND_STILL(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 malice.Vec
---@param p3 number
---@param p4 integer
---@param p5 boolean
---@param p6 boolean
---@param p7 integer
---@param p8 number
---@param p9 boolean
function game.TASK_START_SCENARIO_AT_POSITION(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 integer
---@param p3 boolean
---@param p4 integer|string
---@param p5 number
---@param p6 boolean
function game.TASK_START_SCENARIO_IN_PLACE_HASH(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 any
---@return any ...
function game.TASK_SWAP_FISHING_BAIT(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 integer
function game.TASK_TURN_PED_TO_FACE_COORD(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
---@param p3 number
---@param p4 number
---@param p5 number
function game.TASK_TURN_PED_TO_FACE_ENTITY(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 number
---@param p3 integer
function game.TASK_TURN_TO_FACE_CLOSEST_PED(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 number
---@param p3 integer
---@param p4 boolean
---@param p5 boolean
---@param p6 boolean
function game.TASK_USE_NEAREST_SCENARIO_CHAIN_TO_COORD(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
---@param p3 integer
---@param p4 boolean
---@param p5 boolean
---@param p6 boolean
---@param p7 boolean
function game.TASK_USE_NEAREST_SCENARIO_TO_COORD(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
---@param p3 integer
---@param p4 boolean
---@param p5 boolean
---@param p6 boolean
---@param p7 boolean
function game.TASK_USE_NEAREST_SCENARIO_TO_COORD_WARP(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
---@param p3 integer
---@param p4 boolean
---@param p5 boolean
---@param p6 integer|string
---@param p7 boolean
---@param p8 number
---@param p9 boolean
---@param p10 boolean
function game.TASK_USE_SCENARIO_POINT(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10) end

---@param p0 malice.Thing
---@param p1 malice.Vec
function game.TASK_VEHICLE_AIM_AT_COORD(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
function game.TASK_VEHICLE_AIM_AT_PED(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
function game.TASK_VEHICLE_CHASE(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Vec
---@param p3 number
---@param p4 number
---@param p5 integer|string
---@param p6 boolean
function game.TASK_VEHICLE_DRIVE_STRAIGHT_TO_POINT(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Vec
---@param p3 number
---@param p4 integer
---@param p5 integer|string
---@param p6 integer
---@param p7 number
---@param p8 number
function game.TASK_VEHICLE_DRIVE_TO_COORD(p0, p1, p2, p3, p4, p5, p6, p7, p8) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Vec
---@param p3 number
---@param p4 integer|string
---@param p5 integer
---@param p6 number
---@param p7 number
---@param p8 boolean
---@param p9 boolean
function game.TASK_VEHICLE_DRIVE_TO_DESTINATION(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 number
---@param p3 integer|string
---@param p4 boolean
function game.TASK_VEHICLE_DRIVE_WANDER(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Thing
---@param p3 integer
---@param p4 number
---@param p5 integer|string
---@param p6 number
function game.TASK_VEHICLE_ESCORT(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Thing
---@param p3 number
---@param p4 integer|string
---@param p5 integer
---@param p6 boolean
function game.TASK_VEHICLE_FOLLOW(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Vec
---@param p3 number
---@param p4 integer|string
---@param p5 number
function game.TASK_VEHICLE_GOTO_NAVMESH(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Thing
---@param p3 integer
---@param p4 number
---@param p5 integer|string
---@param p6 number
---@param p7 number
---@param p8 boolean
function game.TASK_VEHICLE_MISSION(p0, p1, p2, p3, p4, p5, p6, p7, p8) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Vec
---@param p3 integer
---@param p4 number
---@param p5 integer|string
---@param p6 number
---@param p7 number
---@param p8 boolean
function game.TASK_VEHICLE_MISSION_COORS_TARGET(p0, p1, p2, p3, p4, p5, p6, p7, p8) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Thing
---@param p3 integer
---@param p4 number
---@param p5 integer|string
---@param p6 number
---@param p7 number
---@param p8 boolean
function game.TASK_VEHICLE_MISSION_PED_TARGET(p0, p1, p2, p3, p4, p5, p6, p7, p8) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Vec
---@param p3 number
---@param p4 integer
---@param p5 number
---@param p6 boolean
function game.TASK_VEHICLE_PARK(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
function game.TASK_VEHICLE_SHOOT_AT_COORD(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 number
function game.TASK_VEHICLE_SHOOT_AT_PED(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
---@param p3 integer
function game.TASK_VEHICLE_TEMP_ACTION(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 malice.Thing
function game.TASK_WALK_AWAY(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
---@param p3 boolean
function game.TASK_WANDER_AND_CONVERSE_WITH_PED(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 boolean
function game.TASK_WANDER_IN_AREA(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
---@param p3 number
---@param p4 boolean
function game.TASK_WANDER_IN_VOLUME(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 integer
function game.TASK_WANDER_STANDARD(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 number
function game.TASK_WANDER_SWIM(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
function game.TASK_WARP_PED_INTO_VEHICLE(p0, p1, p2) end

---@param p0 malice.Thing
function game.UNCUFF_PED(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game.UPDATE_TASK_HANDS_UP_DURATION(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Vec
function game.UPDATE_TASK_SWEEP_AIM_POSITION(p0, p1) end

---@param p0 integer
---@param p1 boolean
---@param p2 number
---@param p3 number
---@param p4 boolean
---@param p5 boolean
---@param p6 boolean
function game.USE_WAYPOINT_RECORDING_AS_ASSISTED_MOVEMENT_ROUTE(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@return boolean
function game.VEHICLE_WAYPOINT_PLAYBACK_GET_IS_PAUSED(p0) end

---@param p0 malice.Thing
---@param p1 number
function game.VEHICLE_WAYPOINT_PLAYBACK_OVERRIDE_SPEED(p0, p1) end

---@param p0 malice.Thing
function game.VEHICLE_WAYPOINT_PLAYBACK_PAUSE(p0) end

---@param p0 malice.Thing
function game.VEHICLE_WAYPOINT_PLAYBACK_RESUME(p0) end

---@param p0 malice.Thing
function game.VEHICLE_WAYPOINT_PLAYBACK_USE_DEFAULT_SPEED(p0) end

---@param p0 integer
---@param p1 integer
function game.VI_CLEAR_HUD_MESSAGE(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return integer
function game.VI_GET_HUD_MESSAGE_STATUS(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game.WAYPOINT_PLAYBACK_GET_IS_AIMING(p0) end

---@param p0 malice.Thing
---@return boolean
function game.WAYPOINT_PLAYBACK_GET_IS_PAUSED(p0) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 boolean
---@param p3 number
---@param p4 boolean
function game.WAYPOINT_PLAYBACK_OVERRIDE_SPEED(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
---@param p3 boolean
function game.WAYPOINT_PLAYBACK_PAUSE(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 integer
---@param p3 integer
function game.WAYPOINT_PLAYBACK_RESUME(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
---@param p3 number
function game.WAYPOINT_PLAYBACK_START_AIMING_AT_PED(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 boolean
---@param p3 integer|string
---@param p4 number
function game.WAYPOINT_PLAYBACK_START_SHOOTING_AT_COORD(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
---@param p3 integer|string
---@param p4 number
function game.WAYPOINT_PLAYBACK_START_SHOOTING_AT_ENTITY(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
---@param p3 integer|string
---@param p4 number
function game.WAYPOINT_PLAYBACK_START_SHOOTING_AT_PED(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
function game.WAYPOINT_PLAYBACK_STOP_AIMING_OR_SHOOTING(p0) end

---@param p0 malice.Thing
function game.WAYPOINT_PLAYBACK_USE_DEFAULT_SPEED(p0) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 any
---@param p3 integer
---@param p4 integer
---@return boolean
---@return any ...
function game.WAYPOINT_RECORDING_GET_CLOSEST_WAYPOINT(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game.WAYPOINT_RECORDING_GET_COORD(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game.WAYPOINT_RECORDING_GET_NUM_POINTS(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return number
function game.WAYPOINT_RECORDING_GET_SPEED_AT_POINT(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game._0x004EEA922F2370BD(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0x028F05B3DB4CB0FA(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Thing
---@param p3 malice.Vec
---@param p4 number
---@param p5 integer
---@param p6 integer
---@param p7 boolean
---@param p8 boolean
---@param p9 malice.Vec
function game._0x02E327438D4413F4(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
---@param p3 integer
---@param p4 boolean
---@return boolean
function game._0x03660B6150CC4169(p0, p1, p2, p3, p4) end

---@param p0 any
---@return integer
---@return any ...
function game._0x0550D1281090D5CA(p0) end

---@param p0 any
---@return integer
---@return any ...
function game._0x079672557DDCDDD8(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
function game._0x08C4045CB9167622(p0, p1, p2) end

---@param p0 integer
---@param p1 boolean
---@return boolean
function game._0x08D576189DCC9F68(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game._0x1003CB0EF3DBFA1A(p0, p1) end

---@return boolean
function game._0x11C1D3EABE30EAC3() end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
---@param p3 number
function game._0x1379A0B8ED06694C(p0, p1, p2, p3) end

---@return boolean
function game._0x142630B569C4048E() end

function game._0x147BAA06E0592E15() end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 malice.Thing
---@param p3 number
---@param p4 number
---@param p5 integer
---@param p6 integer
---@param p7 integer|string
---@param p8 malice.Thing
function game._0x152651B84D5E9BBB(p0, p1, p2, p3, p4, p5, p6, p7, p8) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0x1787362C8E3DD9D5(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
---@param p3 boolean
---@param p4 number
---@param p5 number
---@param p6 any
---@param p7 number
---@param p8 number
---@param p9 number
---@param p10 number
---@param p11 integer
---@param p12 malice.Thing
---@return any ...
function game._0x18C6D4AAB7600333(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0x19790927DA74AB5D(p0, p1, p2) end

function game._0x1AAE83F90616AE5E() end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 integer
---@param p3 malice.Vec
---@param p4 any
---@param p5 number
---@param p6 integer
---@param p7 malice.Thing
---@return any ...
function game._0x1DA56D83E2C2BCFF(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
---@param p3 number
---@param p4 number
---@param p5 number
function game._0x204C99396C7344D9(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 number
function game._0x20A01C981840D3DE(p0, p1) end

---@param p0 malice.Thing
---@return malice.Thing
function game._0x20B4D7A044EE231D(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x21B3BCF476A90367(p0, p1) end

---@param p0 any
---@return any ...
function game._0x22A0B8AD97FCFB23(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Vec
---@param p3 number
---@param p4 number
---@param p5 integer
---@param p6 integer
---@param p7 integer|string
function game._0x2532048ECA2A8720(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 integer
---@return boolean
function game._0x257073C642C90323(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 integer
---@param p3 any
---@param p4 any
---@return boolean
---@return any ...
function game._0x26DCE7A7FFB4EFE4(p0, p1, p2, p3, p4) end

---@param p0 integer
function game._0x2C6E0E183E98C78F(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Thing
---@param p3 number
---@param p4 number
---@param p5 integer
---@param p6 integer
---@param p7 integer|string
function game._0x2CADEF1668B9A779(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 malice.Thing
---@param p1 boolean
---@return integer
function game._0x31226DE2E6DC2476(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0x333B03B7D4BE2E66(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 integer
---@param p3 boolean
---@return boolean
---@return any ...
function game._0x36B0DA5231CFE40B(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
---@param p3 integer
---@param p4 boolean
---@param p5 boolean
function game._0x393BD1B3CEC6C703(p0, p1, p2, p3, p4, p5) end

---@param p0 any
---@return boolean
---@return any ...
function game._0x3C43E9F6C5800962(p0) end

function game._0x3DEF4CA9E27DFDD0() end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 number
---@param p3 number
function game._0x42DF04CF8F2D2B40(p0, p1, p2, p3) end

---@param p0 integer
function game._0x43ACC5F135472E82(p0) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 integer
function game._0x43D5F41AED047FF0(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._0x44726F38EDF74992(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 number
---@param p3 integer|string
---@param p4 malice.Vec
---@param p5 malice.Vec
---@param p6 number
---@param p7 number
---@param p8 number
---@param p9 number
---@param p10 boolean
function game._0x45F6FB2EF464C2C6(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0x485347F7F7732E64(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
---@param p3 integer
---@param p4 integer
---@param p5 number
function game._0x49303FCBD8C84B2C(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 malice.Vec
function game._0x4CA70A8B038A94FB(p0, p1) end

---@return boolean
function game._0x4D0BFDB9EB2EF3F4() end

---@return boolean
function game._0x4DD86ACDC0807F1A() end

---@param p0 malice.Thing
---@return boolean
function game._0x4ED3FB8C7EAA94AF(p0) end

function game._0x523FF6AA89343261() end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 number
---@param p3 malice.Vec
---@param p4 malice.Thing
---@param p5 number
---@param p6 number
function game._0x54D905CE96338FCF(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
function game._0x54FFAD20089058F9(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0x5680856F01EE7C7F(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0x56AB15273612967B(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
---@param p3 number
function game._0x590A808DDABEEE4A(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 malice.Thing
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
---@param p18 malice.Thing
---@param p19 any
---@param p20 any
---@return any ...
function game._0x593B20376E51EA4A(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20) end

---@param p0 malice.Thing
function game._0x5A6D974A56FD1096(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
---@param p3 number
function game._0x5BECFEAEC355D2C9(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x5CDA93460596EBD1(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0x5EBD4F93250CD485(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Thing
---@param p3 number
---@param p4 integer|string
---@param p5 number
function game._0x6031E80E0CB40FCC(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 boolean
---@param p3 boolean
---@return any ...
function game._0x62B93B18D3732493(p0, p1, p2, p3) end

function game._0x634900612E798E5C() end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
---@param p3 malice.Vec
---@param p4 any
---@param p5 number
---@param p6 integer
---@param p7 malice.Thing
---@return any ...
function game._0x6387B378476E7A0A(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 integer
function game._0x63FDF019F2DF4564(p0) end

---@param p0 malice.Thing
---@param p1 number
function game._0x6670D09317835129(p0, p1) end

---@param p0 boolean
function game._0x6674573ADCBC327A(p0) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x6A8C223DC7097FB8(p0, p1) end

---@param p0 malice.Thing
function game._0x6C140CF048131153(p0) end

---@param p0 integer
function game._0x6E0415B22141DB98(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x715BFA1C508041A0(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0x71D00491649F6893(p0, p1, p2) end

---@param p0 malice.Thing
---@return integer
function game._0x72E5B1FD17513080(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x738FA490DB1C35C1(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
---@param p3 boolean
---@param p4 boolean
---@param p5 boolean
function game._0x73B08EDD443F0130(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0x7446FD70077FF260(p0, p1) end

---@param p0 integer
---@param p1 boolean
---@param p2 boolean
function game._0x76399274BA3EB397(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 any
---@param p3 integer
---@param p4 boolean
---@param p5 integer
---@param p6 any
---@return any ...
function game._0x794E332BFAC1C285(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
function game._0x7A6DF518FE8F00DA(p0, p1, p2) end

---@param p0 malice.Thing
---@return integer
function game._0x7B1CA18912F391E0(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x7BB997E1B75ED3F8(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
---@param p3 integer
---@param p4 number
---@param p5 number
---@param p6 number
---@param p7 number
---@param p8 integer
function game._0x7BBFF09D6FE42966(p0, p1, p2, p3, p4, p5, p6, p7, p8) end

---@param p0 number
---@param p1 boolean
function game._0x80F03F9F84F9BF26(p0, p1) end

---@param p0 any
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 any
---@param p6 any
---@param p7 any
---@return any ...
function game._0x85C1827BF34DD7A0(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 any
---@return any ...
function game._0x85DB40816CF87C8E(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 number
---@param p3 integer
---@param p4 malice.Thing
---@param p5 malice.Thing
---@param p6 boolean
function game._0x8BE4B2446849EF14(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Thing
---@param p3 integer
---@param p4 integer|string
---@param p5 integer
---@param p6 number
---@param p7 number
function game._0x8D23E81F25D0258C(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 malice.Thing
function game._0x8D9A217ED906DA86(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@return integer
function game._0x8E62ADF720093A6E(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Vec
---@param p3 any
---@param p4 malice.Thing
---@return any ...
function game._0x8F32D78F7BC2CA1D(p0, p1, p2, p3, p4) end

function game._0x90A63DCA0338789C() end

---@param p0 boolean
function game._0x93987664031AED3F(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._0x95D7E0D259589299(p0, p1) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 integer
function game._0x99E3B31A96BBCDB7(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
function game._0xA012FE5FF833DC7F(p0, p1, p2) end

---@param p0 integer
function game._0xA0F0F71565FF603E(p0) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
function game._0xA15B990021F374EB(p0, p1, p2, p3, p4, p5) end

---@return boolean
function game._0xA190A50FF5C54423() end

---@param p0 boolean
function game._0xA1EA197B49682366(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0xA270090D76B26A72(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 number
---@param p3 integer
---@param p4 integer
---@param p5 number
function game._0xA295A3E7493C5D63(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
function game._0xA3AE83F2BD1CAD11(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Vec
---@param p3 integer|string
function game._0xA6DB2A5168DC59AD(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 number
---@param p3 integer
---@param p4 integer
---@param p5 number
---@param p6 number
---@param p7 number
---@param p8 number
---@param p9 number
---@param p10 boolean
function game._0xA7AB46F8C7289882(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10) end

---@param p0 malice.Thing
---@param p1 number
function game._0xA7C52ECA04D493C8(p0, p1) end

---@param p0 boolean
function game._0xACD35AD2F75B0765(p0) end

---@param p0 boolean
function game._0xAD1D7BF5EC838174(p0) end

---@param p0 integer
function game._0xAD4B41008393E020(p0) end

---@return boolean
function game._0xADC73992A7F4D4D9() end

---@return boolean
function game._0xAF1BDB6B235E0019() end

---@param p0 malice.Thing
---@return boolean
function game._0xB3BF6B4F52778969(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
function game._0xB453528FA42C4386(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game._0xB5664A396CABC709(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 malice.Vec
---@param p3 number
---@param p4 integer|string
function game._0xB79C24D385DE0363(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Vec
---@param p3 number
---@param p4 integer
---@param p5 number
---@param p6 integer
function game._0xB885A724498124A9(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xBCAEA8542F700DA7(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xBCC93DCE29E0A883(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@return malice.Thing
function game._0xBE6D5ABED21E81D5(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xBF5E0AC0FB7E20F1(p0) end

---@return boolean
function game._0xBFCFFA7EB291CB6F() end

---@param p0 malice.Thing
---@param p1 malice.Thing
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
---@param p18 malice.Thing
---@param p19 any
---@return any ...
function game._0xC16F576B054990AC(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19) end

---@param p0 malice.Thing
---@param p1 malice.Vec
function game._0xC2E08EC7A087E958(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game._0xC4FFB93352332618(p0, p1) end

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
---@param p13 any
---@param p14 any
---@param p15 any
---@param p16 any
---@param p17 boolean
---@return any ...
function game._0xC554E190C71CC675(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17) end

---@param p0 malice.Thing
function game._0xC5915E096167EC72(p0) end

---@param p0 integer
---@return integer
function game._0xC76D69C0D24A8814(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 number
---@param p3 integer
---@param p4 number
---@param p5 number
function game._0xC794B27456A4CCE0(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xC86FEA3B3089418C(p0, p1) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 integer
---@return boolean
function game._0xC8F712EF944356CC(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
---@param p3 integer
---@return boolean
function game._0xCA3844AB49934A59(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Vec
---@param p3 integer
---@param p4 integer
function game._0xCAB5B4FC7CB24446(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 malice.Thing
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
---@param p18 boolean
---@param p19 number
---@param p20 number
---@param p21 number
---@param p22 number
---@param p23 number
---@return any ...
function game._0xCC398F7355E68EE2(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20, p21, p22, p23) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0xCEEFB77101293046(p0, p1) end

---@param p0 integer
---@return boolean
function game._0xD3F95347D3DD9734(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@param p7 integer
function game._0xD49F6A56CC71810A(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 malice.Thing
function game._0xD55E176AFBCE32A7(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Thing
---@param p3 integer
function game._0xD580563EA0D2737B(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 number
function game._0xD62F05CC9AB7E9A5(p0, p1) end

---@return boolean
function game._0xD6634C05C27530A1() end

---@param p0 any
---@return any ...
function game._0xD718021CFCC036E7(p0) end

---@param p0 malice.Thing
---@return integer
function game._0xD74DEAB640ACE9DC(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xD972C27B2C02FCC7(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
---@param p3 number
---@param p4 boolean
function game._0xDC0D9CA87A56EFA0(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
function game._0xE0B32438927A18FF(p0) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
---@param p3 number
function game._0xE2890029CD45BC3A(p0, p1, p2, p3) end

---@param p0 malice.Thing
function game._0xE4F44DDCE5829C34(p0) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 integer
---@param p3 any
---@param p4 number
---@param p5 integer
---@param p6 malice.Thing
---@return any ...
function game._0xE66892DEEDA3D25F(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xE7F6642277E42D09(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game._0xE94D8ED728CDA515(p0, p1) end

---@param p0 malice.Thing
function game._0xE9ED1A8859FB5412(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Thing
---@param p3 boolean
---@param p4 integer
---@param p5 number
---@param p6 number
---@param p7 integer
function game._0xEBD307C0D2ACD155(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0xEC879BE0CF4540DF(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
---@param p3 any
---@param p4 number
---@param p5 integer
---@param p6 malice.Thing
---@return any ...
function game._0xEEA36FAE7FABEB0A(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
function game._0xEF7C1021FB479A54(p0) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 integer
---@param p3 boolean
---@return boolean
---@return any ...
function game._0xF0472BBAAAD07D6D(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xF121C1B254B9E9A0(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 integer
---@param p3 integer
---@param p4 boolean
function game._0xF3B516B4BECDC0B1(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xF658A1A982B7210A(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@return malice.Thing
function game._0xF7643302E64BE4F1(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Vec
---@param p3 number
---@param p4 integer
function game._0xFC3DA909062674AE(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
function game._ADD_FLEE_TARGET_COORDS(p0, p1, p2) end

---@param p0 malice.Thing
function game._CLEAR_VEHICLE_TASKS(p0) end

---@param p0 malice.Thing
function game._CLEAR_VEHICLE_TASKS_SECONDARY(p0) end

---@param p0 any
---@return any ...
function game._DELETE_SCENARIO_POINT(p0) end

---@param p0 integer|string
---@return boolean
function game._DOES_SCENARIO_GROUP_EXIST_HASH(p0) end

---@return integer
function game._GET_HOLD_TO_REEL_SETTING_ENABLED() end

---@param p0 malice.Thing
---@param p1 integer|string
---@return malice.Thing
function game._GET_ITEM_INTERACTION_ENTITY_FROM_PED(p0, p1) end

---@param p0 any
---@param p1 integer
---@return malice.Thing
---@return any ...
function game._GET_PED_USING_SCENARIO_POINT(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@return malice.Vec
function game._GET_SCENARIO_POINT_COORDS(p0, p1) end

---@param p0 malice.Thing
---@return malice.Thing
function game._GET_SCENARIO_POINT_ENTITY(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@return number
function game._GET_SCENARIO_POINT_HEADING(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@return malice.Thing
function game._GET_SCENARIO_POINT_PED_IS_USING(p0, p1) end

---@param p0 any
---@param p1 integer
---@return integer
---@return any ...
function game._GET_SCENARIO_POINT_TYPE(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._GET_SCENARIO_POINT_TYPE_PED_IS_USING(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
---@return number
function game._GET_SCRIPT_TASK_ACTION_TIME(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._GET_TASK_COMBAT_READY_TO_SHOOT(p0) end

---@param p0 integer|string
---@param p1 malice.Thing
---@return boolean
function game._HAS_REQUESTED_CARRIABLE_CONFIG_LOADED(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._IS_PED_ARRESTING_ANY_PED(p0) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
---@return boolean
function game._IS_PED_LOOKING_AT_COORD(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game._IS_SCENARIO_POINT_ACTIVE(p0) end

---@param p0 any
---@param p1 integer
---@param p2 integer
---@return boolean
---@return any ...
function game._IS_SCENARIO_POINT_FLAG_SET(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game._PED_IS_IN_SCENARIO_BASE(p0) end

---@param p0 integer|string
---@param p1 malice.Thing
function game._REQUEST_CARRIABLE_CONFIG(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@return boolean
function game._SET_FISHING_BAIT(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 number
function game._SET_ITEM_INTERACTION_STATE(p0, p1, p2) end

---@param p0 integer|string
---@param p1 boolean
function game._SET_SCENARIO_GROUP_ENABLED_HASH(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._SET_SCENARIO_POINT_ACTIVE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._SET_SCENARIO_POINT_FLAG(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
---@param p3 integer
---@param p4 number
---@param p5 integer
function game._TASK_BOARD_VEHICLE(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
---@param p3 integer
---@param p4 number
---@param p5 integer
function game._TASK_DISEMBARK_VEHICLE(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
---@param p3 integer
---@param p4 boolean
function game._TASK_FORCE_FIRE_AT_ENTITY_WHILE_AIMING(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 malice.Thing
---@param p3 number
---@param p4 number
---@param p5 integer
function game._TASK_GUARD_DEFENSIVE_AREA(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
---@param p3 boolean
---@param p4 boolean
---@param p5 boolean
---@param p6 boolean
---@param p7 boolean
---@return boolean
function game._TASK_INTIMIDATED_2(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 malice.Thing
function game._TASK_JUMP_2(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
function game._TASK_KNOCKED_OUT_SET_DURATION(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game._TASK_KNOCKED_OUT_SET_TUNING(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
---@param p3 number
function game._TASK_PERFORM_SEQUENCE_2(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Thing
---@param p3 malice.Vec
---@param p4 malice.Vec
---@param p5 integer
---@param p6 boolean
---@param p7 any
---@param p8 boolean
---@param p9 boolean
---@param p10 integer
---@param p11 boolean
---@param p12 boolean
---@param p13 boolean
---@return any ...
function game._TASK_PUT_PED_DIRECTLY_INTO_COVER_FROM_COORDS(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 any
---@param p3 integer
---@param p4 boolean
---@param p5 number
---@param p6 boolean
---@return any ...
function game._TASK_START_SCENARIO_IN_PLACE_2(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 malice.Vec
function game._TASK_VEHICLE_ADD_NEXT_DESTINATION(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
---@param p3 integer
---@param p4 integer
---@param p5 number
---@param p6 number
function game._TASK_VEHICLE_DRIVE_TO_COORD_2(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
---@param p3 integer|string
---@param p4 integer
---@param p5 number
---@param p6 number
function game._TASK_VEHICLE_DRIVE_TO_DESTINATION_2(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
---@param p3 number
---@param p4 integer|string
function game._TASK_VEHICLE_DRIVE_TO_POINT_2(p0, p1, p2, p3, p4) end
