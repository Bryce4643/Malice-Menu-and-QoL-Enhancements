---@meta
-- SYSTEM: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 integer
function game.SET_THIS_THREAD_PRIORITY(p0) end

---@param p0 integer|string
---@param p1 any
---@param p2 integer
---@param p3 any
---@return integer
---@return any ...
function game.START_NEW_SCRIPT_WITH_NAME_HASH(p0, p1, p2, p3) end

---@param p0 any
---@return any ...
function game._0x0DBE8AFEE93E1FA1(p0) end

---@param p0 any
---@param p1 any
---@return integer
---@return any ...
function game._0x5B66B36A0DF963D0(p0, p1) end
