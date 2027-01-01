---@meta
-- TXD: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 integer|string
---@return boolean
function game.DOES_STREAMED_TXD_EXIST(p0) end

---@param p0 integer|string
---@return boolean
function game.HAS_STREAMED_TXD_LOADED(p0) end

---@param p0 integer|string
---@param p1 boolean
function game.REQUEST_STREAMED_TXD(p0, p1) end

---@param p0 integer|string
function game.SET_STREAMED_TXD_AS_NO_LONGER_NEEDED(p0) end
