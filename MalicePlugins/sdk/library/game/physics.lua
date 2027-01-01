---@meta
-- PHYSICS: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 malice.Thing
function game.ACTIVATE_PHYSICS(p0) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
---@param p3 malice.Vec
---@param p4 number
---@param p5 integer
---@param p6 boolean
function game.BREAK_ENTITY_GLASS(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@return malice.Vec
function game.GET_CGOFFSET(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_DISABLE_BREAKING(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_DISABLE_FRAG_DAMAGE(p0, p1) end
