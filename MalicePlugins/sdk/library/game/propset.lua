---@meta
-- PROPSET: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 malice.Thing
---@param p1 integer|string
function game._ADD_PROP_SET_FOR_VEHICLE(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
function game._DELETE_PROP_SET(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer|string
---@param p3 boolean
---@param p4 boolean
---@return integer
function game._GET_ENTITIES_FROM_PROP_SET(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 integer
---@return malice.Thing
function game._GET_VEHICLE_PROP_SET(p0, p1) end

---@param p0 integer|string
---@return boolean
function game._HAS_PROP_SET_LOADED_2(p0) end

---@param p0 integer|string
---@return boolean
function game._REQUEST_PROP_SET_2(p0) end
