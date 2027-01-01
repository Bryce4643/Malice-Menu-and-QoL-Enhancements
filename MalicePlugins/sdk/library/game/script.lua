---@meta
-- SCRIPT: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 integer
---@return boolean
function game.DOES_SCRIPT_EXIST(p0) end

---@param p0 integer|string
---@return boolean
function game.DOES_SCRIPT_WITH_NAME_HASH_EXIST(p0) end

---@return integer
function game.GET_HASH_OF_THIS_SCRIPT_NAME() end

---@return integer
function game.GET_ID_OF_THIS_THREAD() end

---@return boolean
function game.IS_THREAD_EXIT_REQUESTED() end

---@return integer
function game.SCRIPT_THREAD_ITERATOR_GET_NEXT_THREAD_ID() end

function game.SCRIPT_THREAD_ITERATOR_RESET() end

---@param p0 boolean
function game.SET_NO_LOADING_SCREEN(p0) end

---@param p0 integer|string
function game.SET_SCRIPT_WITH_NAME_HASH_AS_NO_LONGER_NEEDED(p0) end

function game.SHUTDOWN_LOADING_SCREEN() end

---@param p0 integer
function game.TERMINATE_THREAD(p0) end

---@param p0 integer
---@return malice.Vec
function game.VI_GET_AREA_COORDS(p0) end

---@param p0 integer
---@return integer
function game.VI_GET_SCRIPT_AREA_BY_NAME(p0) end

---@param p0 integer|string
---@return integer
function game.VI_GET_SCRIPT_ARRAY_BY_NAME(p0) end

---@param p0 integer|string
---@param p1 integer
---@return integer
function game.VI_GET_SCRIPT_ARRAY_ELEMENT_BY_NAME(p0, p1) end

---@param p0 integer|string
---@return integer
function game.VI_GET_SCRIPT_ARRAY_LENGTH_BY_NAME(p0) end

---@param p0 integer|string
---@return malice.Thing
function game.VI_GET_SCRIPT_ENTITY_BY_NAME(p0) end

---@param p0 integer|string
---@return integer
function game.VI_GET_SCRIPT_INDEX_BY_NAME(p0) end

---@param p0 integer|string
---@return malice.Thing
function game.VI_GET_SCRIPT_PERSCHAR_BY_NAME(p0) end

---@param p0 integer|string
---@return malice.Thing
function game.VI_GET_SCRIPT_PROP_BY_NAME(p0) end

---@param p0 integer|string
---@return malice.Thing
function game.VI_GET_SCRIPT_VEHICLE_BY_NAME(p0) end

---@param p0 integer
---@param p1 malice.Vec
---@return boolean
function game.VI_IS_POINT_IN_AREA(p0, p1) end

---@param p0 integer|string
---@param p1 malice.Thing
---@return boolean
function game.VI_SET_SCRIPT_ENTITY_BY_NAME(p0, p1) end

---@param p0 integer|string
---@param p1 malice.Thing
---@return boolean
function game.VI_SET_SCRIPT_PROP_BY_NAME(p0, p1) end

---@param p0 integer|string
---@param p1 malice.Thing
---@return boolean
function game.VI_SET_SCRIPT_VEHICLE_BY_NAME(p0, p1) end

---@param p0 integer|string
---@param p1 any
---@param p2 boolean
---@return any ...
function game._0x03ED278E087DC09F(p0, p1, p2) end

---@param p0 malice.Vec
---@return integer
function game._0x1BB5DAAD21AA23D1(p0) end

---@param p0 any
---@return any ...
function game._0x34C4F8991623E404(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0x42781B0042461BAD(p0, p1) end

---@param p0 integer|string
---@param p1 integer
---@return integer
function game._0x6A1E5D2F30F2398B(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 malice.Thing
---@param p4 any
---@return boolean
---@return any ...
function game._0x969E32AABA75C352(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 malice.Thing
---@param p4 any
---@return any ...
function game._0x9F6BE602193BA61B(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 integer
function game._0xA1CFFEF1A3F42846(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0xC20997AF2658F6AD(p0, p1, p2) end

---@param p0 integer|string
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0xE4F7CE1717B715B2(p0, p1, p2) end

---@param p0 integer|string
---@param p1 boolean
---@param p2 boolean
---@param p3 boolean
function game._0xEF59D745E01C1081(p0, p1, p2, p3) end

---@param p0 integer
---@return integer
function game._GET_HASH_OF_THREAD(p0) end

---@param p0 integer
function game._REQUEST_THREAD_EXIT(p0) end
