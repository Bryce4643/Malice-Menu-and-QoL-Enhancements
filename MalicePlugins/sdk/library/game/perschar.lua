---@meta
-- PERSCHAR: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 malice.Thing
---@return integer
function game.VI_GET_PERSCHAR_CHARACTER_HASH(p0) end

---@param p0 integer|string
---@return malice.Thing
function game.VI_GET_PERSISTENT_CHARACTER(p0) end

---@param p0 integer|string
---@return malice.Thing
function game._CREATE_PERSISTENT_CHARACTER(p0) end

---@param p0 malice.Thing
function game._DELETE_PERSCHAR(p0) end

---@param p0 malice.Thing
function game._FORCE_DESPAWN_PERSCHAR(p0) end

---@param p0 malice.Thing
---@return malice.Thing
function game._FORCE_SPAWN_PERSCHAR(p0) end

---@param p0 malice.Thing
---@return malice.Thing
function game._GET_PERSCHAR_INDEX_FROM_PED_INDEX(p0) end

---@param p0 integer|string
---@return integer
function game._GET_PERSCHAR_MODEL_NAME(p0) end

---@param p0 integer|string
---@return integer
function game._GET_PERSCHAR_OUTFIT(p0) end

---@param p0 malice.Thing
---@return malice.Thing
function game._GET_PERSCHAR_PED_INDEX(p0) end

---@param p0 malice.Thing
---@return boolean
function game._IS_PERSISTENT_CHARACTER_DEAD(p0) end

---@param p0 malice.Thing
---@return boolean
function game._IS_PERSISTENT_CHARACTER_VALID(p0) end

---@param p0 integer|string
function game._RESET_PERSCHAR_SCHEDULE(p0) end

---@param p0 malice.Thing
function game._RETASK_PERSISTENT_CHARACTER(p0) end

---@param p0 malice.Thing
---@return boolean
function game._REVIVE_PERSCHAR(p0) end

---@param p0 integer|string
---@param p1 integer|string
function game._SET_PERSCHAR_OUTFIT(p0, p1) end

---@param p0 integer|string
---@param p1 integer
function game._SET_PERSCHAR_SCHEDULE(p0, p1) end
