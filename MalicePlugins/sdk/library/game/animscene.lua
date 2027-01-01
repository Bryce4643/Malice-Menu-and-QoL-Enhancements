---@meta
-- ANIMSCENE: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 malice.Thing
---@param p1 integer
---@param p2 malice.Thing
---@return boolean
function game.IS_ENTITY_PLAYING_ANIM_SCENE(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@return integer
function game._SET_BREAKOUT_ARCHETYPE(p0, p1) end
