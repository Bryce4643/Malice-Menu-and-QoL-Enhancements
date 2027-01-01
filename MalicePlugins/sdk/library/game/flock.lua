---@meta
-- FLOCK: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game.GET_ANIMAL_TUNING_BOOL_PARAM(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game.SET_ANIMAL_TUNING_BOOL_PARAM(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
function game.SET_ANIMAL_TUNING_FLOAT_PARAM(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
function game._SET_ANIMAL_IS_WILD(p0, p1) end
