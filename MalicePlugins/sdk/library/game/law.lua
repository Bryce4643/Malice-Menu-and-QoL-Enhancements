---@meta
-- LAW: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 malice.Thing
---@return boolean
function game.ARE_WITNESSES_ACTIVE(p0) end

---@param p0 malice.Thing
---@return integer
function game.GET_WANTED_SCORE(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@return boolean
function game.IS_LAW_INCIDENT_ACTIVE(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer|string
---@return integer
function game.NUM_CRIMES_SUPPRESSED(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._ARE_ANY_LAW_PEDS_INVESTIGATING(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._ARE_LAW_PEDS_ENABLED_FOR_TRAIN(p0) end

---@param p0 integer
---@param p1 malice.Vec
---@return boolean
function game._CREATE_GUARD_ZONE_FOR_ENTITY(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 integer
---@param p3 integer
---@param p4 integer|string
---@param p5 integer
---@param p6 boolean
---@return integer
function game._CREATE_LAW_DISPATCH_RESPONSE_FOR_COORDS(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 boolean
function game._ENABLE_DISPATCH_LAW_2(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer|string
---@return integer
function game._FORCE_LAW_ON_LOCAL_PLAYER_IMMEDIATELY(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@return integer
function game._GET_CRIME_DISPATCH_TYPE_FOR_PLAYER(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@return number
function game._GET_TIME_SINCE_LAST_SEEN_BY_LAW(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@return boolean
function game._HAS_PLAYER_BEEN_FOUND_BY_LAW_ACTIVE_SEARCH(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game._IS_GUARD_PED_INVESTIGATING(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 integer
function game._SET_CUSTOM_LAW_DISPATCH_RESPONSE(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
function game._SET_PED_LAW_BEHAVIOUR(p0, p1) end
