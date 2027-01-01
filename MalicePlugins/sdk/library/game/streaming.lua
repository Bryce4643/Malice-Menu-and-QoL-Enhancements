---@meta
-- STREAMING: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

function game.CLEAR_FOCUS() end

function game.CLEAR_HD_AREA() end

---@param p0 integer
---@return boolean
function game.DOES_ANIM_DICT_EXIST(p0) end

---@return integer
function game.GET_NUMBER_OF_STREAMING_REQUESTS() end

---@param p0 integer
---@return boolean
function game.HAS_ANIM_DICT_LOADED(p0) end

---@param p0 integer
---@return boolean
function game.HAS_ANIM_SET_LOADED(p0) end

---@param p0 integer
---@return boolean
function game.HAS_CLIP_SET_LOADED(p0) end

---@param p0 integer|string
---@param p1 malice.Thing
---@return boolean
function game.HAS_COLLISION_FOR_MODEL_LOADED(p0, p1) end

---@param p0 integer|string
---@return boolean
function game.HAS_MODEL_LOADED(p0) end

---@param p0 integer|string
---@return boolean
function game.HAS_NAMED_PTFX_ASSET_LOADED(p0) end

---@return boolean
function game.IPL_GROUP_SWAP_IS_ACTIVE() end

---@param p0 any
---@return boolean
---@return any ...
function game.IS_IPL_ACTIVE_HASH(p0) end

---@return boolean
function game.IS_LOAD_SCENE_ACTIVE() end

---@return boolean
function game.IS_LOAD_SCENE_LOADED() end

---@param p0 integer|string
---@return boolean
function game.IS_MODEL_A_PED(p0) end

---@param p0 integer|string
---@return boolean
function game.IS_MODEL_A_VEHICLE(p0) end

---@param p0 integer|string
---@return boolean
function game.IS_MODEL_IN_CDIMAGE(p0) end

---@param p0 integer|string
---@return boolean
function game.IS_MODEL_VALID(p0) end

---@return boolean
function game.IS_PLAYER_SWITCH_IN_PROGRESS() end

---@param p0 malice.Vec
---@param p1 malice.Vec
---@param p2 number
---@param p3 integer
---@return boolean
function game.NEW_LOAD_SCENE_START(p0, p1, p2, p3) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 integer
---@return boolean
function game.NEW_LOAD_SCENE_START_SPHERE(p0, p1, p2) end

function game.NEW_LOAD_SCENE_STOP() end

---@param p0 integer
function game.REMOVE_ANIM_DICT(p0) end

---@param p0 integer
function game.REMOVE_ANIM_SET(p0) end

---@param p0 integer
function game.REMOVE_CLIP_SET(p0) end

---@param p0 any
---@return any ...
function game.REMOVE_IPL(p0) end

---@param p0 integer|string
function game.REMOVE_NAMED_PTFX_ASSET(p0) end

---@param p0 malice.Vec
function game.REQUEST_ADDITIONAL_COLLISION_AT_COORD(p0) end

---@param p0 integer
function game.REQUEST_ANIM_DICT(p0) end

---@param p0 integer
function game.REQUEST_CLIP_SET(p0) end

---@param p0 malice.Vec
function game.REQUEST_COLLISION_AT_COORD(p0) end

---@param p0 integer|string
function game.REQUEST_COLLISION_FOR_MODEL(p0) end

---@param p0 integer|string
function game.REQUEST_IPL_HASH(p0) end

---@param p0 integer|string
---@param p1 boolean
function game.REQUEST_MODEL(p0, p1) end

---@param p0 integer|string
function game.REQUEST_NAMED_PTFX_ASSET(p0) end

---@param p0 malice.Thing
function game.SET_FOCUS_ENTITY(p0) end

---@param p0 malice.Vec
---@param p1 malice.Vec
function game.SET_FOCUS_POS_AND_VEL(p0, p1) end

---@param p0 malice.Vec
---@param p1 number
function game.SET_HD_AREA(p0, p1) end

---@param p0 integer|string
function game.SET_MODEL_AS_NO_LONGER_NEEDED(p0) end

---@param p0 malice.Vec
---@param p1 malice.Vec
---@param p2 number
---@param p3 number
---@param p4 integer
function game.SET_PLAYER_SWITCH_OUTRO(p0, p1, p2, p3, p4) end

function game._0x05E8F916B13E5B9F() end

---@param p0 integer
function game._0x060375BA5678B755(p0) end

---@param p0 integer
---@param p1 boolean
---@param p2 boolean
function game._0x0FA73EDF06E56BE5(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
---@param p3 boolean
---@return integer
function game._0x1C5FD52FA5B1E5BE(p0, p1, p2, p3) end

---@param p0 any
---@param p1 any
---@return any ...
function game._0x24F432657ED52B5A(p0, p1) end

---@param p0 integer|string
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x2E10519A07E5E22B(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
function game._0x307E2A711E175731(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@return boolean
function game._0x3666A6F0D1E16AE4(p0, p1, p2) end

---@param p0 any
---@param p1 any
---@param p2 malice.Thing
---@param p3 integer
---@param p4 boolean
---@return boolean
---@return any ...
function game._0x36EB3900A8A0EB2F(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@return boolean
function game._0x40685E48ED5D7DE5(p0) end

function game._0x444D4E68C11F28C9() end

function game._0x4820097651A478B6() end

---@param p0 integer
---@param p1 malice.Thing
function game._0x67680E44A9AF860E(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x6935E212F470F8EE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@return boolean
function game._0x7DE5578A4424564E(p0, p1, p2) end

---@return boolean
function game._0x81BF65AC657CD72E() end

---@param p0 any
---@param p1 boolean
---@return any ...
function game._0x8CD770D90B402AE8(p0, p1) end

function game._0x92EB55352A36EB37() end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 boolean
---@param p3 any
---@return boolean
---@return any ...
function game._0x96C24F740576EE02(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
function game._0x96C6E47F52783B96(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@return boolean
function game._0xAE5032B6D67DF055(p0, p1, p2) end

---@param p0 integer|string
---@return boolean
function game._0xBB37C9E0E033A2A5(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 malice.Thing
---@param p3 integer
function game._0xC1C7C0904B53C419(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0xC2195EB4C8D8B319(p0, p1) end

function game._0xCDF4D1D82322E8B4() end

function game._0xD0C1413D14AC9171() end

function game._0xD40E14D34DE9A5BE() end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0xD987FDDB1BFED843(p0, p1) end

---@param p0 integer|string
function game._0xD9EAEE483BF333D0(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
---@param p3 boolean
---@return integer
function game._0xE1B0BCC79A07F917(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 boolean
function game._0xFD5D0406E0A81C8A(p0, p1) end

---@param p0 integer|string
---@param p1 boolean
---@return boolean
function game._HAS_SCENARIO_TYPE_LOADED(p0, p1) end

---@param p0 integer|string
---@return boolean
function game._IS_MODEL_AN_OBJECT(p0) end

---@param p0 integer|string
---@return boolean
function game._REMOVE_SCENARIO_ASSET(p0) end
