---@meta
-- WATER: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 malice.Vec
---@param p1 any
---@return boolean
---@return any ...
function game.GET_WATER_HEIGHT(p0, p1) end

---@param p0 malice.Vec
---@param p1 any
---@return boolean
---@return any ...
function game.GET_WATER_HEIGHT_NO_WAVES(p0, p1) end

---@param p0 number
function game.SET_CALMED_WAVE_HEIGHT_SCALER(p0) end

---@param p0 malice.Vec
---@param p1 integer
---@param p2 any
---@return integer
---@return any ...
function game.TEST_VERTICAL_PROBE_AGAINST_ALL_WATER(p0, p1, p2) end
