---@meta
-- PAD: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 integer
---@param p1 integer|string
---@param p2 boolean
function game.DISABLE_CONTROL_ACTION(p0, p1, p2) end

---@param p0 integer
---@param p1 integer|string
---@param p2 boolean
function game.ENABLE_CONTROL_ACTION(p0, p1, p2) end

---@param p0 integer
---@return integer
function game.GET_CONTROL_HOW_LONG_AGO(p0) end

---@param p0 integer
---@param p1 integer|string
---@return number
function game.GET_CONTROL_NORMAL(p0, p1) end

---@param p0 integer
---@param p1 integer|string
---@return number
function game.GET_CONTROL_UNBOUND_NORMAL(p0, p1) end

---@param p0 integer
---@param p1 integer|string
---@return integer
function game.GET_CONTROL_VALUE(p0, p1) end

---@param p0 integer
---@param p1 integer|string
---@return boolean
function game.IS_CONTROL_JUST_PRESSED(p0, p1) end

---@param p0 integer
---@param p1 integer|string
---@return boolean
function game.IS_CONTROL_JUST_RELEASED(p0, p1) end

---@param p0 integer
---@param p1 integer|string
---@return boolean
function game.IS_CONTROL_PRESSED(p0, p1) end

---@param p0 integer
---@param p1 integer|string
---@return boolean
function game.IS_CONTROL_RELEASED(p0, p1) end

---@return boolean
function game.IS_LOOK_INVERTED() end

---@param p0 integer
---@return integer
function game.IS_USING_KEYBOARD_AND_MOUSE(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game.SET_CONTROL_SHAKE(p0, p1, p2) end

---@param p0 integer
---@param p1 integer|string
---@param p2 number
---@return boolean
function game.SET_CONTROL_VALUE_NEXT_FRAME(p0, p1, p2) end

---@param p0 integer
---@param p1 integer|string
function game.SET_INPUT_EXCLUSIVE(p0, p1) end

---@param p0 integer
function game.STOP_CONTROL_SHAKE(p0) end
