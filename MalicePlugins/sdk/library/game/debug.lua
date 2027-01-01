---@meta
-- DEBUG: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 boolean
function game.PRINTBOOL(p0) end

---@param p0 number
function game.PRINTFLOAT(p0) end

---@param p0 integer
function game.PRINTINT(p0) end

---@param p0 any
---@return any ...
function game.PRINTSTRING(p0) end

---@param p0 malice.Vec
function game.PRINTVECTOR(p0) end

---@param p0 integer
function game.VI_CRASH_NOW_INT(p0) end

---@param p0 any
---@return any ...
function game.VI_CRASH_NOW_STRING(p0) end
