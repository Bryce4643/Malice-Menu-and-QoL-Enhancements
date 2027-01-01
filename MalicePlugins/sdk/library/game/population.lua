---@meta
-- POPULATION: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 boolean
---@param p1 boolean
function game.DISABLE_AMBIENT_ROAD_POPULATION(p0, p1) end

function game.ENABLE_AMBIENT_ROAD_POPULATION() end

---@param p0 integer|string
---@return integer
function game.GET_NUM_MODELS_IN_POPULATION_SET(p0) end

---@param p0 integer|string
---@param p1 integer
---@return integer
function game.GET_PED_MODEL_NAME_IN_POPULATION_SET(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0xA95B3C2418E398C3(p0) end

---@return integer
function game._0xD619914E19AA62DD() end

---@param p0 integer
---@param p1 integer|string
---@param p2 integer
---@param p3 integer|string
---@param p4 integer|string
---@param p5 integer|string
---@param p6 integer
---@param p7 boolean
function game._ADD_AMBIENT_AVOIDANCE_RESTRICTION(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 integer
function game._REMOVE_AMBIENT_AVOIDANCE_RESTRICTION(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._SET_PED_SHOULD_IGNORE_AVOIDANCE_VOLUMES(p0, p1) end
