---@meta
-- SHAPETEST: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 integer
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 boolean
---@return integer
---@return any ...
function game.GET_SHAPE_TEST_RESULT(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Vec
---@param p1 malice.Vec
---@param p2 integer
---@param p3 malice.Thing
---@param p4 integer
---@return integer
function game.START_EXPENSIVE_SYNCHRONOUS_SHAPE_TEST_LOS_PROBE(p0, p1, p2, p3, p4) end

---@param p0 malice.Vec
---@param p1 malice.Vec
---@param p2 malice.Vec
---@param p3 integer
---@param p4 integer
---@param p5 malice.Thing
---@param p6 integer
---@return integer
function game.START_SHAPE_TEST_BOX(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Vec
---@param p1 malice.Vec
---@param p2 number
---@param p3 integer
---@param p4 malice.Thing
---@param p5 integer
---@return integer
function game.START_SHAPE_TEST_CAPSULE(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Vec
---@param p1 malice.Vec
---@param p2 integer
---@param p3 malice.Thing
---@param p4 integer
---@return integer
function game.START_SHAPE_TEST_LOS_PROBE(p0, p1, p2, p3, p4) end

---@param p0 malice.Vec
---@param p1 malice.Vec
---@param p2 number
---@param p3 integer
---@param p4 malice.Thing
---@param p5 integer
---@return integer
function game.START_SHAPE_TEST_SWEPT_SPHERE(p0, p1, p2, p3, p4, p5) end

---@param p0 any
---@return any ...
function game._0x0D8AD85198086247(p0) end

---@param p0 any
---@return any ...
function game._0x418326E5C44A0CB2(p0) end

---@param p0 any
---@return any ...
function game._0x4FE0642E29F94E2F(p0) end

---@param p0 malice.Vec
---@param p1 malice.Vec
---@param p2 malice.Vec
---@param p3 any
---@param p4 integer
---@param p5 integer
---@param p6 integer
---@return integer
---@return any ...
function game._0x50842C300C43409C(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x805795B80008F164(p0, p1) end
