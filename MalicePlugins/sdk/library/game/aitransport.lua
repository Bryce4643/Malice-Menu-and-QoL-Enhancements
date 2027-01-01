---@meta
-- AITRANSPORT: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game.GET_TRANSPORT_CONFIG_FLAG(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
---@return boolean
function game.IS_PED_ENTERING_TRANSPORT(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game.IS_PED_EXITING_TRANSPORT(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game.SET_PED_OFF_TRANSPORT_SEAT(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game.SET_TRANSPORT_CONFIG_FLAG(p0, p1, p2) end

---@param p0 any
---@return any ...
function game.TASK_ENTER_TRANSPORT(p0) end

---@param p0 any
---@return any ...
function game.TASK_EXIT_TRANSPORT(p0) end

---@param p0 malice.Thing
function game._CLEAR_ALL_SEAT_PREFERENCE_SLOTS(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return malice.Thing
function game._GET_PED_IN_TRANSPORT_SEAT(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game._IS_PED_ON_TRANSPORT_ENTITY(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._IS_TRANSPORT_SEAT_OCCUPIED(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
---@param p3 integer
---@param p4 integer
function game._SET_PED_USE_TRANSPORT_SEAT_PREFERENCE(p0, p1, p2, p3, p4) end
