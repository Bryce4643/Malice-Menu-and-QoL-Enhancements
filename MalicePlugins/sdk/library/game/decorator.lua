---@meta
-- DECORATOR: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game.DECOR_EXIST_ON(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game.DECOR_GET_BOOL(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return integer
function game.DECOR_GET_INT(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game.DECOR_IS_REGISTERED_AS_TYPE(p0, p1) end

---@param p0 integer
---@param p1 integer
function game.DECOR_REGISTER(p0, p1) end

function game.DECOR_REGISTER_LOCK() end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game.DECOR_REMOVE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@return boolean
function game.DECOR_SET_BOOL(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@return boolean
function game.DECOR_SET_INT(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@return boolean
function game.DECOR_SET_STRING(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@return boolean
function game.DECOR_SET_TIME(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@return integer
function game._0x3B4DC664B99D2889(p0, p1) end

function game._0x59921BFD86FE1993() end

---@param p0 malice.Thing
---@param p1 integer
---@return integer
function game._0x6B9D823F6721FBB8(p0, p1) end

function game._0xB6D82EB7FC834996() end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
function game._DECOR_REGISTER_NETWORKED(p0, p1, p2) end
