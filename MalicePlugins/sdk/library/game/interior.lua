---@meta
-- INTERIOR: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 boolean
function game.ACTIVATE_INTERIOR_ENTITY_SET(p0, p1, p2, p3) end

---@param p0 malice.Thing
function game.CLEAR_ROOM_FOR_ENTITY(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
function game.DEACTIVATE_INTERIOR_ENTITY_SET(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer|string
function game.FORCE_ROOM_FOR_ENTITY(p0, p1, p2) end

---@param p0 malice.Vec
---@return integer
function game.GET_INTERIOR_AT_COORDS(p0) end

---@param p0 malice.Vec
---@param p1 any
---@return integer
---@return any ...
function game.GET_INTERIOR_AT_COORDS_WITH_TYPE(p0, p1) end

---@param p0 malice.Vec
---@return integer
function game.GET_INTERIOR_FROM_COLLISION(p0) end

---@param p0 malice.Thing
---@return integer
function game.GET_INTERIOR_FROM_ENTITY(p0) end

---@return integer
function game.GET_INTERIOR_FROM_PRIMARY_VIEW() end

---@param p0 integer
---@param p1 any
---@param p2 any
---@return any ...
function game.GET_INTERIOR_LOCATION_AND_NAMEHASH(p0, p1, p2) end

---@param p0 malice.Thing
---@return integer
function game.GET_KEY_FOR_ENTITY_IN_ROOM(p0) end

---@param p0 malice.Thing
---@return integer
function game.GET_ROOM_KEY_FROM_ENTITY(p0) end

---@param p0 malice.Vec
---@return boolean
function game.IS_COLLISION_MARKED_OUTSIDE(p0) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game.IS_INTERIOR_ENTITY_SET_ACTIVE(p0, p1) end

---@param p0 integer
---@return boolean
function game.IS_INTERIOR_READY(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_INTERIOR_SCENE(p0) end

---@param p0 integer
---@return boolean
function game.IS_VALID_INTERIOR(p0) end

---@param p0 integer
function game.PIN_INTERIOR_IN_MEMORY(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game.RETAIN_ENTITY_IN_INTERIOR(p0, p1) end

---@param p0 integer
function game.UNPIN_INTERIOR(p0) end

---@param p0 integer
---@param p1 any
---@return malice.Thing
---@return any ...
function game._0x6C2584EC05513F56(p0, p1) end

---@param p0 any
---@return integer
---@return any ...
function game._0xABBC7BD3B2060572(p0) end

---@param p0 integer
---@return malice.Thing
function game._0xB5AD4707FB5E74A2(p0) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0xE06C2F161AC98A65(p0, p1) end

---@return integer
function game._0xF2EDD71C5A9AE9B1() end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._IS_INTERIOR_ENTITY_SET_VALID(p0, p1) end
