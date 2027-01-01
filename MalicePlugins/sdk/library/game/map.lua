---@meta
-- MAP: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 integer|string
---@param p1 malice.Vec
---@return integer
function game.BLIP_ADD_FOR_COORDS(p0, p1) end

---@param p0 integer|string
---@param p1 malice.Thing
---@param p2 integer|string
---@param p3 integer
---@param p4 malice.Vec
---@param p5 boolean
---@return integer
function game.BLIP_ADD_FOR_ENTITY(p0, p1, p2, p3, p4, p5) end

---@param p0 integer|string
---@param p1 malice.Vec
---@param p2 number
---@param p3 boolean
---@return integer
function game.BLIP_ADD_FOR_RADIUS(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer|string
---@return boolean
function game.BLIP_ADD_MODIFIER(p0, p1) end

---@param p0 integer
---@param p1 integer|string
---@return boolean
function game.BLIP_REMOVE_MODIFIER(p0, p1) end

---@param p0 integer|string
function game.RESET_MINIMAP_FOW(p0) end

---@param p0 integer
---@param p1 boolean
---@param p2 malice.Vec
---@return boolean
function game._0x054A6C54798FC8A8(p0, p1, p2) end

---@param p0 integer
---@param p1 boolean
---@param p2 boolean
---@return boolean
function game._0x432C7F795B63E048(p0, p1, p2) end

---@param p0 integer
---@return integer
function game._0x5733B712B1BCAFC1(p0) end

---@param p0 integer
---@param p1 boolean
---@param p2 integer
---@return boolean
function game._0xB8122E322D15FD34(p0, p1, p2) end

---@param p0 integer|string
---@param p1 integer
---@param p2 boolean
---@param p3 boolean
---@return integer
function game._0xBC36B10812F5D5B8(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
---@param p2 malice.Vec
---@param p3 boolean
---@param p4 boolean
---@return integer
function game._0xD25677C4A0CFEB4F(p0, p1, p2, p3, p4) end

---@param p0 integer|string
---@param p1 number
---@param p2 number
---@param p3 integer
---@param p4 integer
function game._ADD_PROP_TO_MINIMAP(p0, p1, p2, p3, p4) end

---@param p0 integer|string
---@return integer
function game._BLIP_ADD_FOR_STYLE(p0) end

---@param p0 integer|string
---@param p1 integer
---@param p2 boolean
---@return integer
function game._BLIP_ADD_FOR_VOLUME(p0, p1, p2) end

---@param p0 integer
---@param p1 integer|string
---@return boolean
function game._BLIP_ADD_STYLE(p0, p1) end

---@param p0 integer
---@param p1 integer|string
---@return boolean
function game._BLIP_SET_STYLE(p0, p1) end

---@param p0 integer
---@return boolean
function game._CLEAR_BLIP(p0) end

function game._CLEAR_PAUSEMAP_COORDS() end

---@return malice.Vec
function game._GET_WAYPOINT_COORDS() end

---@param p0 integer
---@return boolean
function game._IS_BLIP_ATTACHED_TO_ANY_ENTITY(p0) end

---@param p0 integer|string
function game._REMOVE_PROP_FROM_MINIMAP(p0) end

---@param p0 boolean
---@param p1 integer|string
function game._SET_MINIMAP_FOW_SHOULD_UPDATE(p0, p1) end

---@param p0 integer|string
function game._SET_MINIMAP_ZONE(p0) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 boolean
function game._SET_PAUSEMAP_COORDS_WITH_RADIUS(p0, p1, p2) end

---@param p0 integer|string
---@param p1 malice.Thing
---@param p2 number
function game._TRIGGER_SONAR_BLIP_ON_ENTITY(p0, p1, p2) end
