---@meta
-- CAM: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 integer
---@param p1 boolean
function game.ALLOW_MOTION_BLUR_DECAY(p0, p1) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 malice.Vec
---@param p3 boolean
function game.ATTACH_CAM_TO_ENTITY(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 integer
---@param p3 malice.Vec
---@param p4 boolean
function game.ATTACH_CAM_TO_PED_BONE(p0, p1, p2, p3, p4) end

---@param p0 integer|string
---@param p1 boolean
---@return integer
function game.CREATE_CAMERA(p0, p1) end

---@param p0 integer|string
---@param p1 malice.Vec
---@param p2 malice.Vec
---@param p3 number
---@param p4 boolean
---@param p5 integer
---@return integer
function game.CREATE_CAMERA_WITH_PARAMS(p0, p1, p2, p3, p4, p5) end

---@param p0 integer
---@param p1 boolean
function game.DESTROY_CAM(p0, p1) end

---@param p0 integer
function game.DETACH_CAM(p0) end

---@param p0 malice.Thing
---@return boolean
function game.DISABLE_CINEMATIC_SLOW_MO_THIS_UPDATE(p0) end

---@param p0 integer
---@return boolean
function game.DOES_CAM_EXIST(p0) end

---@param p0 integer
---@return malice.Vec
function game.GET_CAM_COORD(p0) end

---@param p0 integer
---@return number
function game.GET_CAM_FOV(p0) end

---@param p0 integer
---@param p1 integer
---@return malice.Vec
function game.GET_CAM_ROT(p0, p1) end

---@return malice.Vec
function game.GET_FINAL_RENDERED_CAM_COORD() end

---@return number
function game.GET_FINAL_RENDERED_CAM_FOV() end

---@param p0 integer
---@return malice.Vec
function game.GET_FINAL_RENDERED_CAM_ROT(p0) end

---@return malice.Vec
function game.GET_GAMEPLAY_CAM_COORD() end

---@return number
function game.GET_GAMEPLAY_CAM_FOV() end

---@return number
function game.GET_GAMEPLAY_CAM_RELATIVE_HEADING() end

---@return number
function game.GET_GAMEPLAY_CAM_RELATIVE_PITCH() end

---@param p0 integer
---@return malice.Vec
function game.GET_GAMEPLAY_CAM_ROT(p0) end

---@return boolean
function game.IS_AIM_CAM_ACTIVE() end

---@param p0 integer
---@return boolean
function game.IS_CAM_ACTIVE(p0) end

---@param p0 integer
---@return boolean
function game.IS_CAM_INTERPOLATING(p0) end

---@param p0 integer
---@return boolean
function game.IS_CAM_RENDERING(p0) end

---@param p0 integer
---@return boolean
function game.IS_CAM_SHAKING(p0) end

---@return boolean
function game.IS_CINEMATIC_CAM_RENDERING() end

---@return boolean
function game.IS_CINEMATIC_CAM_SHAKING() end

---@return boolean
function game.IS_CINEMATIC_FIRST_PERSON_VEHICLE_INTERIOR_CAM_RENDERING() end

---@return boolean
function game.IS_CINEMATIC_IDLE_CAM_RENDERING() end

---@return boolean
function game.IS_FIRST_PERSON_AIM_CAM_ACTIVE() end

---@param p0 boolean
---@param p1 boolean
---@param p2 boolean
---@return boolean
function game.IS_FIRST_PERSON_CAMERA_ACTIVE(p0, p1, p2) end

---@return boolean
function game.IS_GAMEPLAY_CAM_LOOKING_BEHIND() end

---@return boolean
function game.IS_GAMEPLAY_CAM_RENDERING() end

---@return boolean
function game.IS_GAMEPLAY_CAM_SHAKING() end

---@return boolean
function game.IS_GAMEPLAY_HINT_ACTIVE() end

---@return boolean
function game.IS_INTERPOLATING_FROM_SCRIPT_CAMS() end

---@return boolean
function game.IS_INTERPOLATING_TO_SCRIPT_CAMS() end

---@return boolean
function game.IS_SCREEN_FADED_IN() end

---@return boolean
function game.IS_SCREEN_FADED_OUT() end

---@return boolean
function game.IS_SCREEN_FADING_IN() end

---@return boolean
function game.IS_SCREEN_FADING_OUT() end

---@return boolean
function game.IS_SCRIPT_GLOBAL_SHAKING() end

---@param p0 malice.Vec
---@param p1 number
---@return boolean
function game.IS_SPHERE_VISIBLE(p0, p1) end

---@param p0 integer
---@param p1 malice.Vec
function game.POINT_CAM_AT_COORD(p0, p1) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 malice.Vec
---@param p3 boolean
function game.POINT_CAM_AT_ENTITY(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 integer
---@param p3 malice.Vec
---@param p4 boolean
function game.POINT_CAM_AT_PED_BONE(p0, p1, p2, p3, p4) end

---@param p0 boolean
---@param p1 boolean
---@param p2 integer
---@param p3 boolean
---@param p4 boolean
---@param p5 integer
function game.RENDER_SCRIPT_CAMS(p0, p1, p2, p3, p4, p5) end

---@param p0 integer
---@param p1 boolean
function game.SET_CAM_ACTIVE(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@param p4 integer
function game.SET_CAM_ACTIVE_WITH_INTERP(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 boolean
function game.SET_CAM_CONTROLS_MINI_MAP_HEADING(p0, p1) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 boolean
function game.SET_CAM_COORD(p0, p1, p2) end

---@param p0 integer
---@param p1 number
function game.SET_CAM_FAR_CLIP(p0, p1) end

---@param p0 integer
---@param p1 number
function game.SET_CAM_FOV(p0, p1) end

---@param p0 integer
---@param p1 number
function game.SET_CAM_MOTION_BLUR_STRENGTH(p0, p1) end

---@param p0 integer
---@param p1 number
function game.SET_CAM_NEAR_CLIP(p0, p1) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 malice.Vec
---@param p3 number
---@param p4 integer
---@param p5 integer
---@param p6 integer
---@param p7 integer
---@param p8 boolean
---@param p9 boolean
function game.SET_CAM_PARAMS(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 integer
---@param p3 boolean
function game.SET_CAM_ROT(p0, p1, p2, p3) end

---@param p0 number
function game.SET_GAMEPLAY_CAM_SHAKE_AMPLITUDE(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 number
function game.SHAKE_CAM(p0, p1, p2) end

---@param p0 integer
---@param p1 number
function game.SHAKE_CINEMATIC_CAM(p0, p1) end

---@param p0 integer
---@param p1 number
function game.SHAKE_GAMEPLAY_CAM(p0, p1) end

---@param p0 integer
function game.STOP_CAM_POINTING(p0) end

---@param p0 integer
---@param p1 boolean
function game.STOP_CAM_SHAKING(p0, p1) end

---@param p0 boolean
function game.STOP_GAMEPLAY_CAM_SHAKING(p0) end

---@param p0 boolean
---@param p1 number
---@param p2 integer
---@param p3 boolean
function game.STOP_RENDERING_SCRIPT_CAMS_USING_CATCH_UP(p0, p1, p2, p3) end

function game._0x0AA7656EB23C0C68() end

---@param p0 integer
function game._0x0F64267B5E4B98B2(p0) end

---@param p0 integer
---@param p1 malice.Thing
function game._0x16BDCCE79127C2CE(p0, p1) end

---@param p0 number
---@param p1 number
function game._0x19A22EB794602C16(p0, p1) end

---@return integer
function game._0x1E39988B8EE0911D() end

---@param p0 any
---@param p1 number
---@param p2 boolean
---@return any ...
function game._0x20EC7702F599BCE0(p0, p1, p2) end

---@param p0 integer
---@return boolean
function game._0x2CA5AF396475846F(p0) end

---@param p0 boolean
function game._0x2FD87D99797956E1(p0) end

---@param p0 integer
---@param p1 boolean
function game._0x3348F633E2487727(p0, p1) end

---@param p0 any
---@param p1 boolean
---@param p2 integer
---@param p3 integer
---@param p4 integer
---@return any ...
function game._0x395269F19E3F424E(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 number
function game._0x3AE90DD31506F196(p0, p1) end

---@param p0 any
---@return any ...
function game._0x3B63083E829E8335(p0) end

---@param p0 any
---@param p1 number
---@param p2 boolean
---@return any ...
function game._0x3CE0D06D17E5230F(p0, p1, p2) end

---@return boolean
function game._0x3D5707022479A126() end

---@return boolean
function game._0x4772AFEDF55520CC() end

---@param p0 any
---@param p1 number
---@param p2 boolean
---@return any ...
function game._0x47ED6DBD9052004A(p0, p1, p2) end

---@return integer
function game._0x48850716AEC19525() end

function game._0x4AFC387AA4203167() end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0x4CEEDCC24AA10604(p0, p1, p2) end

---@param p0 integer
---@return integer
function game._0x4EEA37250E2A1346(p0) end

---@param p0 any
---@param p1 number
---@param p2 boolean
---@param p3 malice.Vec
---@return any ...
function game._0x5372511E1F717AFE(p0, p1, p2, p3) end

---@param p0 any
---@param p1 number
---@param p2 boolean
---@param p3 malice.Vec
---@return any ...
function game._0x560B2C8F98982057(p0, p1, p2, p3) end

function game._0x57A5A5F896D33466() end

---@return number
function game._0x5C1AA3DF0CD60C71() end

---@param p0 integer
---@return boolean
function game._0x5D51AD41BD033BA8(p0) end

---@param p0 any
---@return boolean
---@return any ...
function game._0x6412EED4713A26E5(p0) end

function game._0x6A7450138E6A4C29() end

---@return boolean
function game._0x6BA55EF6A2A154F5() end

---@return integer
function game._0x6E4F3215992D8BC6() end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
---@param p3 integer
---@return integer
function game._0x79066333149CF13C(p0, p1, p2, p3) end

---@param p0 boolean
function game._0x808588301E24E772(p0) end

---@param p0 integer
function game._0x817B0652BB38D9C2(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x82206BF62D26A401(p0) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0x85CF5CC01E0013D5(p0, p1) end

---@param p0 integer
---@return malice.Thing
function game._0x8F268E053AB28017(p0) end

---@return number
function game._0x8F2AF5909D142522() end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 integer
---@return boolean
function game._0x91F71D5FF7D9FD87(p0, p1, p2) end

---@param p0 integer
function game._0x9302CBE369889FFA(p0) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0x94072A1041DC457F(p0, p1) end

function game._0x95941094E5DD8264() end

---@param p0 integer
---@return malice.Thing
function game._0x99F2649F4A35382E(p0) end

---@param p0 integer
---@return integer
function game._0x9F423A432B425A7F(p0) end

---@param p0 integer
---@return number
function game._0xA26E871147659F51(p0) end

---@param p0 any
---@return any ...
function game._0xA2A64F95E82383DD(p0) end

---@param p0 any
---@return any ...
function game._0xAAAFF85ECD474B49(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return integer
function game._0xB33E8AB4585E4033(p0, p1, p2) end

---@param p0 any
---@param p1 boolean
---@param p2 boolean
---@return any ...
function game._0xB7D41A12927A624F(p0, p1, p2) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 integer
function game._0xBAF8F65A463DFB9E(p0, p1, p2) end

---@param p0 integer
---@return boolean
function game._0xBCEC04005EA61048(p0) end

---@param p0 integer
---@return integer
function game._0xC47DF8E8CE79AF1C(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 integer
---@param p3 boolean
function game._0xC4E16243430F7907(p0, p1, p2, p3) end

---@return integer
function game._0xC632EEABCBB403C9() end

---@param p0 any
---@return any ...
function game._0xCC07BD2C9EB2F4BA(p0) end

---@param p0 any
---@return malice.Thing
---@return any ...
function game._0xCE5A199ACE0F5739(p0) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0xCF39A624A3C86232(p0, p1) end

function game._0xD20E6BAF34F4CF18() end

---@param p0 integer
---@return boolean
function game._0xD6B5E3B63D7A02DE(p0) end

---@return boolean
function game._0xDC063390A9407E47() end

---@param p0 any
---@return boolean
---@return any ...
function game._0xDD4AA653EA2F8271(p0) end

---@param p0 malice.Thing
function game._0xDFF0F2C237224174(p0) end

---@param p0 integer
---@return malice.Thing
function game._0xE6730FDAA0BDEE03(p0) end

---@param p0 boolean
function game._0xE785627253B5B4E5(p0) end

---@param p0 boolean
---@param p1 number
---@param p2 integer
---@param p3 integer
---@param p4 integer
function game._0xEE35B42DB169C5D0(p0, p1, p2, p3, p4) end

---@param p0 integer
---@return integer
function game._0xF3D1E646C85D1103(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@param p4 integer
---@param p5 boolean
---@param p6 integer
---@param p7 integer
function game._0xF9D89F596FC8A650(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 any
---@return boolean
---@return any ...
function game._0xFB6559CAAF4BB56B(p0) end

---@param p0 any
---@return boolean
---@return any ...
function game._0xFE4F0AC3A113154B(p0) end

---@param p0 integer
---@return boolean
function game._IS_CAM_DATA_DICT_LOADED(p0) end

---@param p0 integer
function game._LOAD_CAMERA_DATA_DICT(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
function game._REACTIVATE_PED_HEADSHOT_EXECUTE_SLOWCAM(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._SET_CAM_DOF_PARAMS(p0, p1) end

---@param p0 integer
---@param p1 number
function game._SET_CAM_FOCUS_DISTANCE(p0, p1) end

---@param p0 integer
function game._UNLOAD_CAMERA_DATA_DICT(p0) end
