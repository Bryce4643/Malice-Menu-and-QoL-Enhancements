---@meta
-- EVENT: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 integer
---@param p1 malice.Vec
---@param p2 number
---@return boolean
function game.IS_SHOCKING_EVENT_IN_SPHERE(p0, p1, p2) end

---@param p0 boolean
function game.REMOVE_ALL_SHOCKING_EVENTS(p0) end

---@param p0 integer|string
---@param p1 boolean
function game.REMOVE_ALL_SHOCKING_EVENTS_OF_TYPE(p0, p1) end

---@param p0 integer
---@return boolean
function game.REMOVE_SHOCKING_EVENT(p0) end

function game.REMOVE_SHOCKING_EVENT_SPAWN_BLOCKING_AREAS() end

---@param p0 malice.Thing
---@param p1 integer|string
function game.SET_DECISION_MAKER(p0, p1) end

---@param p0 malice.Thing
function game.SET_DECISION_MAKER_TO_DEFAULT(p0) end

function game.SUPPRESS_SHOCKING_EVENTS_NEXT_FRAME() end

---@param p0 integer|string
---@param p1 boolean
---@param p2 boolean
function game._ADD_MODEL_TO_EVENT_MONITOR(p0, p1, p2) end

---@param p0 any
---@return integer
---@return any ...
function game._CREATE_SHOCKING_EVENT(p0) end

---@param p0 malice.Thing
function game._EVENT_FLUSH_ALL_EVENT_TRACKERS(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 integer
---@param p3 integer
---@return malice.Thing
function game._EVENT_GET_SOURCE_ENTITY_FROM_EVENT(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 integer
---@param p3 integer
---@return integer
function game._EVENT_GET_TIME_SINCE_EVENT(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
function game._SET_EVENT_TRACKER_FOR_PED(p0, p1, p2) end
