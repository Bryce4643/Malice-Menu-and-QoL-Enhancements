---@meta
-- STATS: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 integer|string
---@param p1 integer|string
---@return boolean
function game.CHAL_IS_GOAL_ACTIVE(p0, p1) end

---@param p0 integer|string
---@param p1 integer|string
---@return boolean
function game.CHAL_MISSION_IS_GOAL_COMPLETE(p0, p1) end

---@param p0 any
---@param p1 any
---@return boolean
---@return any ...
function game.STAT_ID_GET_BOOL(p0, p1) end

---@param p0 any
---@param p1 any
---@param p2 integer
---@return boolean
---@return any ...
function game.STAT_ID_GET_DATE(p0, p1, p2) end

---@param p0 any
---@param p1 any
---@return boolean
---@return any ...
function game.STAT_ID_GET_FLOAT(p0, p1) end

---@param p0 any
---@param p1 any
---@return boolean
---@return any ...
function game.STAT_ID_GET_INT(p0, p1) end

---@param p0 any
---@return boolean
---@return any ...
function game.STAT_ID_IS_VALID(p0) end

---@param p0 boolean
---@param p1 boolean
---@return boolean
function game.STAT_ID_SET_BOOL(p0, p1) end

---@param p0 any
---@param p1 number
---@return boolean
---@return any ...
function game.STAT_ID_SET_FLOAT(p0, p1) end

---@param p0 any
---@param p1 integer
---@return boolean
---@return any ...
function game.STAT_ID_SET_INT(p0, p1) end

---@return boolean
function game.STAT_IS_PLAYER_VEHICLE_ABOVE_OCEAN() end

---@param p0 any
---@param p1 any
---@return boolean
---@return any ...
function game._0xA2198AE3A7ABEE4B(p0, p1) end

---@param p0 any
---@param p1 integer
---@return any ...
function game._0xFE12A1B36E5B0A71(p0, p1) end

---@param p0 any
---@param p1 number
---@return any ...
function game._STAT_ID_INCREMENT_FLOAT(p0, p1) end

---@param p0 any
---@param p1 integer
---@return any ...
function game._STAT_ID_INCREMENT_INT(p0, p1) end
