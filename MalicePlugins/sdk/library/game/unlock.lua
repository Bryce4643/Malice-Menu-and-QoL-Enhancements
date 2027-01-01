---@meta
-- UNLOCK: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 integer|string
---@param p1 integer
---@return boolean
function game.UNLOCK_IS_UNLOCKED(p0, p1) end

---@param p0 integer|string
---@param p1 integer
---@return boolean
function game.UNLOCK_IS_VISIBLE(p0, p1) end

---@param p0 integer|string
---@param p1 integer
---@return boolean
function game._0xA690DB2A8556E584(p0, p1) end

---@param p0 integer
---@param p1 integer|string
---@return boolean
function game._UNLOCK_IS_LOOTABLE(p0, p1) end

---@param p0 integer
---@param p1 integer|string
---@return boolean
function game._UNLOCK_IS_NEW(p0, p1) end
