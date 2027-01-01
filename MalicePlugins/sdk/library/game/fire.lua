---@meta
-- FIRE: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 malice.Vec
---@param p1 integer
---@param p2 number
---@param p3 boolean
---@param p4 boolean
---@param p5 number
function game.ADD_EXPLOSION(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Vec
---@param p1 integer
---@param p2 integer|string
---@param p3 number
---@param p4 boolean
---@param p5 boolean
---@param p6 number
function game.ADD_EXPLOSION_WITH_USER_VFX(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 integer
---@param p3 number
---@param p4 boolean
---@param p5 boolean
---@param p6 number
function game.ADD_OWNED_EXPLOSION(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 any
---@param p1 malice.Vec
---@return boolean
---@return any ...
function game.GET_CLOSEST_FIRE_POS(p0, p1) end

---@param p0 malice.Vec
---@param p1 number
---@return integer
function game.GET_NUMBER_OF_FIRES_IN_RANGE(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game.IS_ENTITY_ON_FIRE(p0) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 malice.Vec
---@return boolean
function game.IS_EXPLOSION_ACTIVE_IN_AREA(p0, p1, p2) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 malice.Vec
---@return boolean
function game.IS_EXPLOSION_IN_AREA(p0, p1, p2) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 number
---@return boolean
function game.IS_EXPLOSION_IN_SPHERE(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 integer
---@param p3 integer
function game.START_ENTITY_FIRE(p0, p1, p2, p3) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 any
---@param p3 number
---@param p4 integer
---@return integer
---@return any ...
function game.START_SCRIPT_FIRE(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
function game.STOP_ENTITY_FIRE(p0, p1, p2) end

---@param p0 malice.Vec
---@param p1 number
function game.STOP_FIRE_IN_RANGE(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x49C2A82A199DB28E(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._IS_ENTITY_BEING_DAMAGED_BY_FIRE(p0) end

---@param p0 malice.Thing
---@return boolean
function game._IS_ENTITY_CONSUMED_BY_FIRE(p0) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._IS_EXPLOSION_IN_VOLUME(p0, p1) end
