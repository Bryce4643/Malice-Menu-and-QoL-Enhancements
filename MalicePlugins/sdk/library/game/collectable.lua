---@meta
-- COLLECTABLE: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 integer|string
---@param p1 integer|string
---@return integer
function game._COLLECTABLE_CATEGORY_GET_NUM_COLLECTABLES(p0, p1) end

---@param p0 integer|string
---@param p1 integer|string
---@return integer
function game._COLLECTABLE_CATEGORY_GET_NUM_FOUND(p0, p1) end

---@param p0 integer|string
---@param p1 integer|string
---@return integer
function game._COLLECTABLE_CATEGORY_GET_NUM_TURNED_IN(p0, p1) end

---@param p0 integer|string
---@return integer
function game._COLLECTABLE_GET_CATEGORY(p0) end

---@param p0 integer|string
---@return integer
function game._COLLECTABLE_GET_NUM_FOUND(p0) end

---@param p0 integer|string
---@return integer
function game._COLLECTABLE_GET_NUM_TURNED_IN(p0) end

---@param p0 integer|string
---@return integer
function game._COLLECTABLE_GET_SUBCATEGORY(p0) end

---@param p0 integer|string
---@param p1 integer
function game._COLLECTABLE_INCREMENT_NUM_FOUND(p0, p1) end
