---@meta
-- ITEMDATABASE: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 integer|string
---@param p1 any
---@param p2 integer
---@return boolean
---@return any ...
function game.ITEMDATABASE_FILLOUT_ITEM_EFFECT_ID_INFO(p0, p1, p2) end

---@param p0 integer|string
---@param p1 any
---@param p2 integer
---@return boolean
---@return any ...
function game.ITEMDATABASE_FILLOUT_ITEM_INFO(p0, p1, p2) end

---@param p0 integer
---@param p1 integer|string
---@return boolean
function game.ITEMDATABASE_IS_BUYABLE_AWARD_VALID(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0x007D089A5F4A8CBA(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0x0EDEAC7A7A8ED961(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x3E2BAA92DAD86190(p0, p1) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@return boolean
---@return any ...
function game._0x3FBA615FA8BDD24A(p0, p1, p2) end

---@param p0 integer|string
---@param p1 any
---@param p2 integer
---@return boolean
---@return any ...
function game._0x47B8464CA68E127D(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return malice.Thing
function game._0x5A40EA054C33F259(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@return boolean
---@return any ...
function game._0x8BFBFDE2CEE11699(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return integer
function game._0x8F4C0D000EAB7E44(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@param p3 integer
---@return boolean
---@return any ...
function game._0xA3D6688E35566E81(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@return boolean
---@return any ...
function game._0xA5E78ACDE0708B78(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0xCBAAABFE40F0766F(p0, p1) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@return malice.Thing
---@return any ...
function game._0xD6970931B37304B3(p0, p1, p2) end

---@param p0 integer|string
---@param p1 integer
---@param p2 any
---@param p3 integer
---@param p4 integer
---@param p5 integer
---@return boolean
---@return any ...
function game._0xD69755B93B2427DE(p0, p1, p2, p3, p4, p5) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@param p3 integer
---@return boolean
---@return any ...
function game._0xF1F90ECDD790EABF(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@return boolean
---@return any ...
function game._0xF84A314BE7F31CCE(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@return integer
---@return any ...
function game._0xFFE079C8E451C6C2(p0, p1, p2) end

---@param p0 integer
---@param p1 integer|string
---@param p2 integer|string
---@param p3 integer|string
---@return boolean
function game._ITEMDATABASE_CAN_EQUIP_ITEM_ON_CATEGORY(p0, p1, p2, p3) end

---@param p0 any
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 any
---@param p6 any
---@param p7 integer
---@param p8 any
---@param p9 integer
---@param p10 integer
---@return integer
---@return any ...
function game._ITEMDATABASE_CREATE_ITEM_COLLECTION(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10) end

---@param p0 integer|string
---@param p1 integer|string
---@param p2 integer|string
---@return boolean
function game._ITEMDATABASE_DOES_ITEM_HAVE_TAG(p0, p1, p2) end

---@param p0 integer|string
---@param p1 integer
---@param p2 any
---@param p3 integer
---@return boolean
---@return any ...
function game._ITEMDATABASE_FILLOUT_AWARD_ITEM_INFO(p0, p1, p2, p3) end

---@param p0 integer|string
---@param p1 integer
---@param p2 any
---@param p3 integer
---@return boolean
---@return any ...
function game._ITEMDATABASE_FILLOUT_AWARD_UNLOCK_FLAG(p0, p1, p2, p3) end

---@param p0 integer|string
---@param p1 any
---@param p2 integer
---@return integer
---@return any ...
function game._ITEMDATABASE_FILLOUT_BUNDLE_UI_DATA(p0, p1, p2) end

---@param p0 integer|string
---@param p1 any
---@param p2 integer
---@return boolean
---@return any ...
function game._ITEMDATABASE_FILLOUT_BUY_AWARD_ACQUIRE_COSTS(p0, p1, p2) end

---@param p0 integer|string
---@param p1 any
---@param p2 integer
---@return boolean
---@return any ...
function game._ITEMDATABASE_FILLOUT_BUY_AWARD_UI_DATA(p0, p1, p2) end

---@param p0 integer|string
---@param p1 any
---@param p2 integer
---@return boolean
---@return any ...
function game._ITEMDATABASE_FILLOUT_ITEM_EFFECT_IDS(p0, p1, p2) end

---@param p0 integer|string
---@param p1 any
---@param p2 integer
---@return integer
---@return any ...
function game._ITEMDATABASE_FILLOUT_UI_DATA(p0, p1, p2) end

---@param p0 integer|string
---@param p1 integer
---@param p2 any
---@param p3 integer
---@param p4 integer
---@return boolean
---@return any ...
function game._ITEMDATABASE_GET_ACQUIRE_COST(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 integer|string
---@return integer
function game._ITEMDATABASE_GET_ACQUIRE_COSTS_COUNT(p0, p1) end

---@param p0 integer|string
---@param p1 any
---@param p2 integer
---@return boolean
---@return any ...
function game._ITEMDATABASE_GET_AWARD_COST_MODIFIERS(p0, p1, p2) end

---@param p0 integer
---@param p1 integer|string
---@return integer
function game._ITEMDATABASE_GET_AWARD_ITEM_COUNT(p0, p1) end

---@param p0 integer
---@param p1 integer|string
---@return integer
function game._ITEMDATABASE_GET_AWARD_UNLOCK_FLAG_COUNT(p0, p1) end

---@param p0 integer|string
---@param p1 integer
---@param p2 any
---@param p3 integer
---@return boolean
---@return any ...
function game._ITEMDATABASE_GET_BUNDLE_ACQUIRE_COST(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer|string
---@return integer
function game._ITEMDATABASE_GET_BUNDLE_ACQUIRE_COSTS_COUNT(p0, p1) end

---@param p0 integer
---@param p1 integer|string
---@return integer
function game._ITEMDATABASE_GET_BUNDLE_ID(p0, p1) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@return integer
---@return any ...
function game._ITEMDATABASE_GET_BUNDLE_ITEM_COUNT(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@param p3 integer
---@return boolean
---@return any ...
function game._ITEMDATABASE_GET_BUNDLE_ITEM_INFO(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._ITEMDATABASE_GET_COMPONENT_ITEM(p0, p1, p2) end

---@param p0 integer
---@param p1 integer|string
---@return integer
function game._ITEMDATABASE_GET_FITS_SLOT_COUNT(p0, p1) end

---@param p0 integer|string
---@param p1 integer
---@param p2 any
---@param p3 integer
---@return boolean
---@return any ...
function game._ITEMDATABASE_GET_FITS_SLOT_INFO(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer|string
---@return integer
function game._ITEMDATABASE_GET_HAS_SLOT_COUNT(p0, p1) end

---@param p0 integer|string
---@param p1 integer
---@param p2 any
---@param p3 integer
---@return boolean
---@return any ...
function game._ITEMDATABASE_GET_HAS_SLOT_INFO(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer|string
---@param p2 integer|string
---@return integer
function game._ITEMDATABASE_GET_ITEM_PATHSET(p0, p1, p2) end

---@param p0 integer|string
---@param p1 any
---@param p2 integer
---@return boolean
---@return any ...
function game._ITEMDATABASE_GET_ITEM_PRICE_MODIFIERS(p0, p1, p2) end

---@param p0 integer
---@param p1 integer|string
---@return boolean
function game._ITEMDATABASE_GET_PRIORITY_ACCESS_AWARD(p0, p1) end

---@param p0 integer|string
---@param p1 integer
---@return boolean
function game._ITEMDATABASE_IS_BUNDLE_VALID(p0, p1) end

---@param p0 integer
---@param p1 integer|string
---@return boolean
function game._ITEMDATABASE_IS_INTRINSIC_ITEM(p0, p1) end

---@param p0 integer|string
---@param p1 integer
---@return boolean
function game._ITEMDATABASE_IS_KEY_VALID(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._ITEMDATABASE_LOCALIZATION_GET_NUM_LABEL_TYPES(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return integer
function game._ITEMDATABASE_LOCALIZATION_GET_NUM_VALUES(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return integer
function game._ITEMDATABASE_LOCALIZATION_GET_TYPE(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 integer|string
---@param p3 integer
---@return integer
function game._ITEMDATABASE_LOCALIZATION_GET_VALUE(p0, p1, p2, p3) end

---@param p0 integer
---@return boolean
function game._ITEMDATABASE_RELEASE_ITEM_COLLECTION(p0) end
