---@meta
-- CLOCK: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game.ADD_TO_CLOCK_TIME(p0, p1, p2) end

---@return integer
function game.GET_CLOCK_DAY_OF_MONTH() end

---@return integer
function game.GET_CLOCK_DAY_OF_WEEK() end

---@return integer
function game.GET_CLOCK_HOURS() end

---@return integer
function game.GET_CLOCK_MINUTES() end

---@return integer
function game.GET_CLOCK_MONTH() end

---@return integer
function game.GET_CLOCK_SECONDS() end

---@return integer
function game.GET_CLOCK_YEAR() end

---@return integer
function game.GET_MILLISECONDS_PER_GAME_MINUTE() end

---@param p0 any
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 malice.Thing
---@return any ...
function game.GET_POSIX_TIME(p0, p1, p2, p3, p4) end

---@param p0 boolean
---@param p1 boolean
function game.PAUSE_CLOCK(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game.SET_CLOCK_DATE(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 boolean
function game.SET_CLOCK_TIME(p0, p1, p2, p3) end

---@return integer
function game.VI_GET_CLOCK_EPOCH_SECONDS() end

---@param p0 integer
---@param p1 integer
function game._0x61BC3587F75FBDFC(p0, p1) end

---@param p0 any
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@param p4 integer
---@param p5 integer
---@param p6 integer
---@return any ...
function game._0x78887E27C51AC622(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 number
---@param p1 boolean
function game._0xB8D92EFD5703A770(p0, p1) end

---@param p0 integer
function game._SET_MILLISECONDS_PER_GAME_MINUTE(p0) end
