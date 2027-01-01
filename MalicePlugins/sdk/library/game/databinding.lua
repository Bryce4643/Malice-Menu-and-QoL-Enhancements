---@meta
-- DATABINDING: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 integer
---@return integer
function game.DATABINDING_READ_INT(p0) end

---@param p0 integer
---@param p1 integer|string
---@param p2 boolean
---@return integer
function game._DATABINDING_ADD_DATA_BOOL_BY_HASH(p0, p1, p2) end

---@param p0 integer
---@param p1 integer|string
---@return integer
function game._DATABINDING_ADD_DATA_CONTAINER_BY_HASH(p0, p1) end

---@param p0 any
---@param p1 integer|string
---@return integer
---@return any ...
function game._DATABINDING_ADD_DATA_CONTAINER_FROM_PATH_BY_HASH(p0, p1) end

---@param p0 integer
---@param p1 integer|string
---@param p2 integer
---@return integer
function game._DATABINDING_ADD_DATA_INT_BY_HASH(p0, p1, p2) end

---@param p0 integer
---@return boolean
function game._DATABINDING_READ_DATA_BOOL(p0) end

---@param p0 integer|string
function game._DATABINDING_REMOVE_DATA_ENTRY(p0) end

---@param p0 integer
---@param p1 boolean
function game._DATABINDING_WRITE_DATA_BOOL(p0, p1) end

---@param p0 integer
---@param p1 number
function game._DATABINDING_WRITE_DATA_FLOAT(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._DATABINDING_WRITE_DATA_INT(p0, p1) end
