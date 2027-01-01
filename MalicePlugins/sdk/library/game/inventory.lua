---@meta
-- INVENTORY: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 integer
---@param p1 any
---@param p2 integer|string
---@return integer
---@return any ...
function game.INVENTORY_GET_CHILDREN_IN_SLOT_COUNT(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@param p2 integer|string
---@param p3 integer|string
---@param p4 any
---@return boolean
---@return any ...
function game.INVENTORY_GET_GUID_FROM_ITEMID(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 any
---@param p2 any
---@param p3 boolean
---@return boolean
---@return any ...
function game.INVENTORY_GET_INVENTORY_ITEM(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0x370F26D5ED02CF31(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0x406BB357E4B54984(p0) end

---@param p0 integer
---@return integer
function game._0x8F1FD60C134D4A0C(p0) end

---@param p0 integer
---@return boolean
function game._0x966C9177B27F5C85(p0) end

---@param p0 malice.Thing
---@return integer
function game._0xE4281958371DFEEC(p0) end

---@param p0 integer
---@param p1 integer|string
---@param p2 integer|string
---@return integer
function game._GET_DEFAULT_ITEM_SLOT_INFO(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 integer|string
---@return integer
function game._GET_ITEM_ROLE_MAX_LEVEL_COUNT(p0, p1, p2) end

---@param p0 integer
---@param p1 integer|string
---@param p2 integer|string
---@return integer
function game._GET_ITEM_SLOT_MAX_COUNT(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@param p2 any
---@return integer
---@return any ...
function game._INVENTORY_CREATE_ITEM_COLLECTION_WITH_FILTER(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@param p2 boolean
---@param p3 integer|string
---@return integer
---@return any ...
function game._INVENTORY_EQUIP_ITEM_WITH_GUID(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._INVENTORY_GET_FULL_INVENTORY_ITEM_DATA(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._INVENTORY_GET_INVENTORY_ID_FROM_PED(p0) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@param p3 any
---@return boolean
---@return any ...
function game._INVENTORY_GET_INVENTORY_ITEM_CHILD(p0, p1, p2, p3) end

---@param p0 integer|string
---@param p1 any
---@param p2 integer
---@return boolean
---@return any ...
function game._INVENTORY_GET_INVENTORY_ITEM_COMPATIBLE_SLOTS(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@param p2 boolean
---@return integer
---@return any ...
function game._INVENTORY_GET_INVENTORY_ITEM_COUNT_WITH_GUID(p0, p1, p2) end

---@param p0 integer
---@param p1 integer|string
---@param p2 boolean
---@return integer
function game._INVENTORY_GET_INVENTORY_ITEM_COUNT_WITH_ITEMID(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@param p2 integer|string
---@param p3 integer
---@param p4 any
---@return boolean
---@return any ...
function game._INVENTORY_GET_INVENTORY_ITEM_EQUIPPED_IN_SLOT(p0, p1, p2, p3, p4) end

---@param p0 integer|string
---@param p1 any
---@param p2 integer
---@return boolean
---@return any ...
function game._INVENTORY_GET_INVENTORY_ITEM_FIT_SLOT(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._INVENTORY_GET_ITEM_FROM_COLLECTION_INDEX(p0, p1, p2) end

---@param p0 integer
---@return boolean
function game._INVENTORY_RELEASE_ITEM_COLLECTION(p0) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._INVENTORY_SWAP_INVENTORY_ITEM(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._SET_ITEM_PROMPT_INFO_REQUEST(p0, p1) end
