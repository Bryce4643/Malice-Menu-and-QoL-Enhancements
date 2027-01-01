---@meta
-- HUD: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@return boolean
function game.BUSYSPINNER_IS_ON() end

function game.BUSYSPINNER_OFF() end

---@param p0 integer
---@return boolean
function game.DOES_BLIP_EXIST(p0) end

---@param p0 integer
---@return malice.Vec
function game.GET_BLIP_COORDS(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
---@return integer
function game.GET_BLIP_FROM_ENTITY(p0, p1) end

---@param p0 malice.Vec
---@param p1 any
---@param p2 any
---@return integer
---@return any ...
function game.GET_HUD_SCREEN_POSITION_FROM_WORLD_POSITION(p0, p1, p2) end

---@return boolean
function game.IS_WAYPOINT_ACTIVE() end

function game.OPEN_REPORTUGC_MENU() end

---@param p0 any
---@return any ...
function game.REMOVE_BLIP(p0) end

---@param p0 integer
---@param p1 malice.Vec
---@return boolean
function game.SET_BLIP_COORDS(p0, p1) end

---@param p0 integer
---@param p1 integer
function game.SET_BLIP_NAME_TO_PLAYER_NAME(p0, p1) end

---@param p0 integer
---@param p1 number
---@return boolean
function game.SET_BLIP_SCALE(p0, p1) end

---@param p0 integer
---@param p1 integer|string
---@param p2 boolean
function game.SET_BLIP_SPRITE(p0, p1, p2) end

---@param p0 malice.Vec
---@param p1 integer|string
function game.SET_MINIMAP_FOW_REVEAL_COORDINATE(p0, p1) end

---@param p0 integer
function game.SET_TEXT_RENDER_ID(p0) end

function game.SET_WAYPOINT_OFF() end

---@param p0 integer|string
---@param p1 number
---@param p2 number
---@param p3 number
function game.TRIGGER_SONAR_BLIP(p0, p1, p2, p3) end

function game.UNLOCK_MINIMAP_ANGLE() end

---@param p0 boolean
function game._0x1B95E258670B3C14(p0) end

---@param p0 integer
---@param p1 malice.Thing
function game._0x2DC925CBECF754D5(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0x3CC4FD795B03AF0A(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 integer
function game._0x5A802FD298FC7A2C(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 boolean
---@return boolean
function game._0xB4FE99E6417FB9C0(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0xC0DFB7B3685F237B(p0, p1) end

---@param p0 boolean
function game._0xC153EA3E71DE8BD8(p0) end

---@param p0 malice.Thing
---@return integer
function game._0xC6FC12853E50A12C(p0) end

---@param p0 integer
---@param p1 integer|string
function game._0xD914996C71387FF6(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xEA9D86AA43C6E811(p0, p1) end

---@param p0 number
function game._0xF55FE44ED5868091(p0) end

---@param p0 any
---@return any ...
function game._BUSYSPINNER_SET_TEXT(p0) end

---@param p0 integer|string
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@return any ...
function game._GET_COLOR_FROM_NAME(p0, p1, p2, p3, p4) end

---@param p0 integer
function game._UI_PROMPT_CLEAR_HORIZONTAL_ORIENTATION(p0) end

---@param p0 integer
---@param p1 malice.Vec
function game._UI_PROMPT_CONTEXT_SET_POINT(p0, p1) end

---@param p0 integer
---@param p1 number
function game._UI_PROMPT_CONTEXT_SET_RADIUS(p0, p1) end

---@param p0 integer
---@param p1 malice.Thing
function game._UI_PROMPT_CONTEXT_SET_VOLUME(p0, p1) end

---@param p0 integer
function game._UI_PROMPT_DELETE(p0) end

---@param p0 integer
---@return boolean
function game._UI_PROMPT_HAS_HOLD_MODE_COMPLETED(p0) end

---@param p0 integer
---@return boolean
function game._UI_PROMPT_IS_ENABLED(p0) end

---@param p0 integer
---@return boolean
function game._UI_PROMPT_IS_JUST_PRESSED(p0) end

---@param p0 integer
---@return boolean
function game._UI_PROMPT_IS_PRESSED(p0) end

---@param p0 integer
---@return boolean
function game._UI_PROMPT_IS_VALID(p0) end

---@return integer
function game._UI_PROMPT_REGISTER_BEGIN() end

---@param p0 integer
function game._UI_PROMPT_REGISTER_END(p0) end

---@param p0 integer
---@param p1 integer|string
function game._UI_PROMPT_SET_ALLOWED_ACTION(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
function game._UI_PROMPT_SET_ATTRIBUTE(p0, p1, p2) end

---@param p0 integer
---@param p1 integer|string
---@return integer
function game._UI_PROMPT_SET_CONTROL_ACTION(p0, p1) end

---@param p0 integer
---@param p1 boolean
function game._UI_PROMPT_SET_ENABLED(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._UI_PROMPT_SET_HOLD_AUTO_FILL_MODE(p0, p1, p2) end

---@param p0 integer
function game._UI_PROMPT_SET_HOLD_INDEFINITELY_MODE(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._UI_PROMPT_SET_MASH_AUTO_FILL_MODE(p0, p1, p2) end

---@param p0 integer
function game._UI_PROMPT_SET_MASH_INDEFINITELY_MODE(p0) end

---@param p0 integer
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
function game._UI_PROMPT_SET_MASH_MANUAL_MODE(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 number
function game._UI_PROMPT_SET_MASH_MANUAL_MODE_DECAY_SPEED(p0, p1) end

---@param p0 integer
---@param p1 number
function game._UI_PROMPT_SET_MASH_MANUAL_MODE_INCREASE_PER_PRESS(p0, p1) end

---@param p0 integer
---@param p1 number
function game._UI_PROMPT_SET_MASH_MANUAL_MODE_PRESSED_GROWTH_SPEED(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._UI_PROMPT_SET_MASH_MODE(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 number
---@param p3 number
function game._UI_PROMPT_SET_MASH_WITH_RESISTANCE_MODE(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
function game._UI_PROMPT_SET_PRESSED_TIMED_MODE(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._UI_PROMPT_SET_PRIORITY(p0, p1) end

---@return integer
function game._UI_PROMPT_SET_REGISTER_HORIZONTAL_ORIENTATION() end

---@param p0 integer
---@param p1 number
---@param p2 integer
function game._UI_PROMPT_SET_ROTATE_MODE(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
function game._UI_PROMPT_SET_STANDARD_MODE(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._UI_PROMPT_SET_TRANSPORT_MODE(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._UI_PROMPT_SET_TYPE(p0, p1) end

---@param p0 integer
---@param p1 boolean
function game._UI_PROMPT_SET_URGENT_PULSING_ENABLED(p0, p1) end

---@param p0 integer
---@param p1 boolean
function game._UI_PROMPT_SET_VISIBLE(p0, p1) end
