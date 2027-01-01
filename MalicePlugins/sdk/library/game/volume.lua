---@meta
-- VOLUME: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@return integer
function game.CREATE_VOLUME_AGGREGATE() end

---@param p0 integer
function game.DELETE_VOLUME(p0) end

---@param p0 integer
---@return boolean
function game.DOES_VOLUME_EXIST(p0) end

---@param p0 integer
---@return malice.Vec
function game.GET_VOLUME_COORDS(p0) end

---@param p0 integer
---@return integer
function game.GET_VOLUME_LOCK_REQUEST_STATUS(p0) end

---@param p0 integer
---@return malice.Vec
function game.GET_VOLUME_ROTATION(p0) end

---@param p0 integer
---@return malice.Vec
function game.GET_VOLUME_SCALE(p0) end

---@param p0 integer
---@param p1 malice.Vec
---@return boolean
function game.IS_POINT_IN_VOLUME(p0, p1) end

---@param p0 integer
---@param p1 malice.Vec
---@return boolean
function game.SET_VOLUME_COORDS(p0, p1) end

---@param p0 integer
---@param p1 malice.Vec
---@return boolean
function game.SET_VOLUME_ROTATION(p0, p1) end

---@param p0 integer
---@param p1 malice.Vec
---@return boolean
function game.SET_VOLUME_SCALE(p0, p1) end

---@param p0 integer
---@return integer
function game._0x48D47A74CAE28E47(p0) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 boolean
function game._0xAA1583712AD20CFC(p0, p1, p2) end

---@param p0 malice.Thing
---@return integer
function game._0xBE72557D090ABB82(p0) end

---@param p0 integer
---@param p1 integer
function game._0xD9EA41BA8BC5573A(p0, p1) end

---@param p0 integer
---@return malice.Thing
function game._0xF3A2846480287202(p0) end

---@param p0 integer
---@param p1 integer
function game._ADD_BOUNDS_TO_AGGREGATE_VOLUME(p0, p1) end

---@param p0 integer|string
---@param p1 malice.Vec
---@param p2 malice.Vec
---@param p3 malice.Vec
---@param p4 boolean
---@return integer
function game._CREATE_ANTI_GRIEF_VOLUME(p0, p1, p2, p3, p4) end

---@param p0 any
---@param p1 malice.Vec
---@param p2 malice.Vec
---@param p3 malice.Vec
---@param p4 any
---@param p5 any
---@param p6 any
---@param p7 boolean
---@param p8 boolean
---@return integer
---@return any ...
function game._CREATE_SPEED_VOLUME(p0, p1, p2, p3, p4, p5, p6, p7, p8) end

---@param p0 integer|string
---@param p1 malice.Vec
---@param p2 malice.Vec
---@param p3 malice.Vec
---@return integer
function game._CREATE_VOLUME_BY_HASH(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 any
---@param p2 any
---@return any ...
function game._GET_VOLUME_BOUNDS(p0, p1, p2) end

---@param p0 integer
---@return boolean
function game._IS_VOLUME_LOCK_REQUEST_VALID_2(p0) end

---@param p0 integer
---@param p1 malice.Vec
function game._MODIFY_VOLUME_LOCK_LOCATION(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._RELEASE_LOCK_VOLUME(p0, p1) end
