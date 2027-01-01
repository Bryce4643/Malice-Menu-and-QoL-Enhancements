---@meta
-- ATTRIBUTE: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 malice.Thing
---@param p1 integer
---@return integer
function game.GET_ATTRIBUTE_RANK(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
function game.SET_ATTRIBUTE_BASE_RANK(p0, p1, p2) end
