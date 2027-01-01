---@meta
-- ITEMSET: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 boolean
---@return integer
function game.CREATE_ITEMSET(p0) end

---@param p0 integer
function game.DESTROY_ITEMSET(p0) end

---@param p0 integer
---@param p1 integer
---@return integer
function game.GET_INDEXED_ITEM_IN_ITEMSET(p0, p1) end

---@param p0 integer
---@return integer
function game.GET_ITEMSET_SIZE(p0) end

---@param p0 integer
---@return boolean
function game.IS_ITEMSET_VALID(p0) end

---@param p0 integer
---@param p1 integer
function game.REMOVE_FROM_ITEMSET(p0, p1) end

---@param p0 integer
function game._CLEAR_ITEMSET(p0) end
