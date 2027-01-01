---@meta
-- DATAFILE: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 integer
---@return boolean
function game.PARSEDDATA_IS_FILE_LOADED(p0) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._PARSEDDATA_GET_NUM_CHILDREN(p0, p1) end

---@param p0 integer|string
---@return integer
function game._PARSEDDATA_LOAD_FILE_HASH(p0) end

---@param p0 integer
function game._PARSEDDATA_UNLOAD_FILE(p0) end
