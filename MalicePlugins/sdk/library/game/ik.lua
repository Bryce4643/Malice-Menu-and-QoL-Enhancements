---@meta
-- IK: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._INVERSE_KINEMATICS_IS_ACTIVE(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._INVERSE_KINEMATICS_POINT_AT(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._INVERSE_KINEMATICS_REQUEST_LOOK_AT(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._INVERSE_KINEMATICS_SET_DISABLED_FOR_PED(p0, p1, p2) end
