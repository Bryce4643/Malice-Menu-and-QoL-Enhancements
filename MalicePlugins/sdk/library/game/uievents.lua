---@meta
-- UIEVENTS: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 integer|string
---@return boolean
function game.EVENTS_UI_IS_PENDING(p0) end

---@param p0 integer|string
---@param p1 any
---@return boolean
---@return any ...
function game.EVENTS_UI_PEEK_MESSAGE(p0, p1) end

---@param p0 integer|string
function game.EVENTS_UI_POP_MESSAGE(p0) end
