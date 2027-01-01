---@meta
-- PATHFIND: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 malice.Vec
---@param p1 malice.Vec
---@param p2 number
---@param p3 boolean
---@param p4 integer
---@return integer
function game.ADD_NAVMESH_BLOCKING_OBJECT(p0, p1, p2, p3, p4) end

---@param p0 number
---@param p1 number
---@param p2 number
function game.ADD_NAVMESH_REQUIRED_REGION(p0, p1, p2) end

---@return boolean
function game.ARE_ALL_NAVMESH_REGIONS_LOADED() end

---@param p0 integer
---@return boolean
function game.DOES_NAVMESH_BLOCKING_OBJECT_EXIST(p0) end

---@param p0 number
---@param p1 number
---@return number
function game.GET_APPROX_FLOOR_FOR_POINT(p0, p1) end

---@param p0 number
---@param p1 number
---@return number
function game.GET_APPROX_HEIGHT_FOR_POINT(p0, p1) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 boolean
---@param p3 any
---@param p4 any
---@param p5 any
---@param p6 malice.Thing
---@param p7 boolean
---@return boolean
---@return any ...
function game.GET_CLOSEST_ROAD(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 malice.Vec
---@param p1 any
---@param p2 any
---@param p3 integer
---@param p4 number
---@param p5 boolean
---@return boolean
---@return any ...
function game.GET_CLOSEST_VEHICLE_NODE_WITH_HEADING(p0, p1, p2, p3, p4, p5) end

---@return boolean
function game.GET_GPS_BLIP_ROUTE_FOUND() end

---@return integer
function game.GET_GPS_BLIP_ROUTE_LENGTH() end

---@param p0 malice.Vec
---@param p1 malice.Vec
---@param p2 integer
---@param p3 integer
---@param p4 malice.Thing
---@param p5 integer
---@return boolean
function game.GET_NTH_CLOSEST_VEHICLE_NODE_FAVOUR_DIRECTION(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Vec
---@param p1 integer
---@param p2 any
---@param p3 any
---@param p4 integer
---@param p5 number
---@param p6 boolean
---@return integer
---@return any ...
function game.GET_NTH_CLOSEST_VEHICLE_NODE_ID_WITH_HEADING(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Vec
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game.GET_POSITION_BY_SIDE_OF_ROAD(p0, p1, p2) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 boolean
---@param p3 boolean
---@param p4 boolean
---@param p5 any
---@param p6 any
---@return boolean
---@return any ...
function game.GET_RANDOM_VEHICLE_NODE(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Vec
---@param p1 boolean
---@param p2 any
---@param p3 integer
---@return boolean
---@return any ...
function game.GET_SAFE_COORD_FOR_PED(p0, p1, p2, p3) end

---@param p0 malice.Vec
---@param p1 any
---@param p2 any
---@return any ...
function game.GET_STREET_NAME_AT_COORD(p0, p1, p2) end

---@param p0 integer
---@return boolean
function game.GET_VEHICLE_NODE_IS_GPS_ALLOWED(p0) end

---@param p0 integer
---@return integer
function game.GET_VEHICLE_NODE_IS_SWITCHED_OFF(p0) end

---@param p0 integer
---@param p1 any
---@return any ...
function game.GET_VEHICLE_NODE_POSITION(p0, p1) end

---@param p0 malice.Vec
---@param p1 any
---@param p2 any
---@return boolean
---@return any ...
function game.GET_VEHICLE_NODE_PROPERTIES(p0, p1, p2) end

---@param p0 malice.Vec
---@param p1 malice.Thing
---@return boolean
function game.IS_NAVMESH_LOADED_IN_AREA(p0, p1) end

---@param p0 malice.Vec
---@param p1 malice.Thing
---@return boolean
function game.IS_POINT_ON_ROAD(p0, p1) end

---@param p0 integer
---@return boolean
function game.IS_VEHICLE_NODE_ID_VALID(p0) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 malice.Vec
---@param p3 integer
---@return integer
function game.NAVMESH_REQUEST_PATH(p0, p1, p2, p3) end

---@param p0 any
---@return any ...
function game.REMOVE_NAVMESH_BLOCKING_OBJECT(p0) end

---@param p0 integer
---@return number
function game.SIMULATED_ROUTE_GET_ETA(p0) end

---@param p0 integer
---@return boolean
function game.SIMULATED_ROUTE_IS_LOADED(p0) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 malice.Vec
---@param p3 number
---@param p4 integer
function game.UPDATE_NAVMESH_BLOCKING_OBJECT(p0, p1, p2, p3, p4) end

---@return integer
function game._0x0DA33E45F301059F() end

---@param p0 integer
---@return integer
function game._0x1460DCEE7DFF25A3(p0) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x34F86AE695B4F660(p0, p1) end

---@param p0 integer
---@return malice.Thing
function game._0x38C1AF6813EE286F(p0) end

---@param p0 malice.Thing
---@return integer
function game._0x48F99BB6E9DD9D4D(p0) end

---@param p0 integer
---@return integer
function game._0x53C4A60D683DA651(p0) end

---@return integer
function game._0x619D2A7C39F89B95() end

---@param p0 integer
---@return malice.Thing
function game._0x6220A49297974C21(p0) end

---@return boolean
function game._0x6803B06A9E424E19() end

---@param p0 malice.Vec
---@return integer
function game._0x70B3F63F7CD86634(p0) end

---@return integer
function game._0x749C90C786F9A031() end

---@param p0 malice.Thing
---@param p1 any
---@return malice.Thing
---@return any ...
function game._0x7B50C4B17652077A(p0, p1) end

---@return integer
function game._0x7D0EAC92549AC8DD() end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0x84A07D673D6789C5(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
---@return integer
function game._0x8CAFBB99DFF17B5F(p0, p1, p2) end

---@return integer
function game._0x8F82310ED7195F38() end

---@param p0 integer
---@param p1 integer
function game._0x95A9533DC8877A64(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
---@return integer
function game._0xAEC2F0891F05374F(p0, p1, p2) end

---@param p0 integer
---@return integer
function game._0xB2D3D1F420EDAE03(p0) end

---@param p0 integer
---@return integer
function game._0xB444D69D74E254E2(p0) end

---@param p0 integer
---@param p1 boolean
---@return integer
function game._0xB735284B7A23BA3C(p0, p1) end

---@return boolean
function game._0xD095E8D9E0EB8FBE() end

---@return integer
function game._0xDD2D3F7F25C4288A() end

---@param p0 integer
---@return integer
function game._0xE3FF9B99DC3C21A1(p0) end

---@param p0 integer
---@param p1 integer
function game._0xEA14A239DDF47B1B(p0, p1) end

---@return integer
function game._0xF138ABC713B17A4C() end

---@return boolean
function game._0xF4F166391FF105CB() end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._ADD_NAVMESH_BLOCKING_VOLUME(p0, p1) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 any
---@param p3 any
---@return any ...
function game._GET_SPAWN_DATA_FOR_ROAD_NODE(p0, p1, p2, p3) end

---@param p0 any
---@return integer
---@return any ...
function game._NAVMESH_ACTIVATE_SWAP(p0) end

---@param p0 integer
---@return boolean
function game._NAVMESH_CLEAR_REQUESTED_PATH(p0) end

---@param p0 any
---@return integer
---@return any ...
function game._NAVMESH_DEACTIVATE_SWAP(p0) end

---@param p0 any
---@return boolean
---@return any ...
function game._NAVMESH_IS_SWAP_ACTIVE(p0) end

---@param p0 integer
---@return integer
function game._NAVMESH_REQUESTED_PATH_NUM_WAYPOINTS(p0) end

---@param p0 integer
---@return integer
function game._NAVMESH_REQUESTED_PATH_QUERY_STATUS(p0) end

---@param p0 integer
---@return boolean
function game._NAVMESH_REQUESTED_PATH_WAYPOINTS_FOUND(p0) end

---@param p0 integer
---@return integer
function game._NAVMESH_REQUESTED_PATH_WAYPOINTS_TERRAIN(p0) end

---@param p0 integer
---@param p1 integer
---@return malice.Vec
function game._NAVMESH_REQUESTED_PATH_WAYPOINT_BY_INDEX(p0, p1) end

---@param p0 integer
function game._REMOVE_NAVMESH_BLOCKING_VOLUME(p0) end

---@param p0 malice.Vec
---@param p1 malice.Vec
---@return integer
function game._SIMULATED_ROUTE_CREATE(p0, p1) end

---@param p0 integer
function game._SIMULATED_ROUTE_DELETE(p0) end

---@param p0 integer
---@return boolean
function game._SIMULATED_ROUTE_EXISTS(p0) end
