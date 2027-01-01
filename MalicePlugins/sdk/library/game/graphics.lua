---@meta
-- GRAPHICS: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 malice.Vec
---@param p1 number
function game.ADD_PETROL_TRAIL_DECAL_INFO(p0, p1) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 integer
---@param p3 integer
---@param p4 malice.Thing
---@return integer
function game.ADD_VEG_MODIFIER_SPHERE(p0, p1, p2, p3, p4) end

---@param p0 integer|string
---@return boolean
function game.ANIMPOSTFX_IS_PRELOADING_BY_STACKHASH(p0) end

function game.ANIMPOSTFX_STOP_ALL() end

---@return boolean
function game.BEGIN_CREATE_MISSION_CREATOR_PHOTO_PREVIEW() end

---@return boolean
function game.BEGIN_TAKE_HIGH_QUALITY_PHOTO() end

function game.CLEAR_TIMECYCLE_MODIFIER() end

---@return integer
function game.CREATE_TRACKED_POINT() end

---@param p0 integer
function game.DESTROY_TRACKED_POINT(p0) end

function game.DISABLE_ENTITYMASK() end

---@param p0 integer
---@return boolean
function game.DOES_LATEST_BRIEF_STRING_EXIST(p0) end

---@param p0 integer
---@return boolean
function game.DOES_PARTICLE_FX_LOOPED_EXIST(p0) end

---@param p0 integer
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 integer
---@param p7 integer
---@param p8 integer
---@param p9 integer
function game.DRAW_BINK_MOVIE(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9) end

---@param p0 malice.Vec
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@param p4 number
---@param p5 number
function game.DRAW_LIGHT_WITH_RANGE(p0, p1, p2, p3, p4, p5) end

function game.ENABLE_ENTITYMASK() end

---@param p0 boolean
function game.ENABLE_MOVIE_SUBTITLES(p0) end

function game.ENABLE_PROCOBJ_CREATION() end

function game.END_PETROL_TRAIL_DECALS() end

---@param p0 integer
function game.FORCE_EXPOSURE_READBACK(p0) end

function game.FREE_MEMORY_FOR_HIGH_QUALITY_PHOTO() end

---@param p0 any
---@param p1 any
---@return any ...
function game.GET_ACTUAL_SCREEN_RESOLUTION(p0, p1) end

---@param p0 malice.Vec
---@param p1 any
---@param p2 any
---@return boolean
---@return any ...
function game.GET_SCREEN_COORD_FROM_WORLD_COORD(p0, p1, p2) end

---@return integer
function game.GET_STATUS_OF_SAVE_HIGH_QUALITY_PHOTO() end

---@return integer
function game.GET_STATUS_OF_SORTED_LIST_OPERATION() end

---@return integer
function game.GET_STATUS_OF_TAKE_HIGH_QUALITY_PHOTO() end

---@return integer
function game.GET_TIMECYCLE_MODIFIER_INDEX() end

---@return number
function game.GET_TV_VOLUME() end

---@return boolean
function game.GET_USINGNIGHTVISION() end

---@return boolean
function game.GET_USINGSEETHROUGH() end

---@param p0 integer
---@return boolean
function game.IS_TRACKED_POINT_VISIBLE(p0) end

---@return boolean
function game.QUEUE_OPERATION_TO_CREATE_SORTED_LIST_OF_PHOTOS() end

---@param p0 integer
function game.REMOVE_DECAL(p0) end

---@param p0 malice.Thing
function game.REMOVE_DECALS_FROM_OBJECT(p0) end

---@param p0 malice.Thing
function game.REMOVE_DECALS_FROM_VEHICLE(p0) end

---@param p0 malice.Vec
---@param p1 number
function game.REMOVE_DECALS_IN_RANGE(p0, p1) end

---@param p0 integer
---@param p1 boolean
function game.REMOVE_PARTICLE_FX(p0, p1) end

---@param p0 malice.Vec
---@param p1 number
function game.REMOVE_PARTICLE_FX_IN_RANGE(p0, p1) end

---@param p0 integer
---@param p1 boolean
function game.REMOVE_VEG_MODIFIER_SPHERE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game.REMOVE_VEHICLE_CREW_EMBLEM(p0, p1) end

---@param p0 any
---@param p1 boolean
---@return any ...
function game.REQUEST_STREAMED_TEXTURE_DICT(p0, p1) end

---@param p0 integer
function game.RESET_PARTICLE_FX_OVERRIDE(p0) end

---@param p0 boolean
---@return boolean
function game.SAVE_HIGH_QUALITY_PHOTO(p0) end

---@param p0 integer
---@param p1 number
function game.SET_PARTICLE_FX_LOOPED_ALPHA(p0, p1) end

---@param p0 integer
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 boolean
function game.SET_PARTICLE_FX_LOOPED_COLOUR(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 integer
---@param p2 number
---@param p3 boolean
function game.SET_PARTICLE_FX_LOOPED_EVOLUTION(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 number
function game.SET_PARTICLE_FX_LOOPED_FAR_CLIP_DIST(p0, p1) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 malice.Vec
function game.SET_PARTICLE_FX_LOOPED_OFFSETS(p0, p1, p2) end

---@param p0 integer
---@param p1 number
function game.SET_PARTICLE_FX_LOOPED_SCALE(p0, p1) end

---@param p0 number
function game.SET_PARTICLE_FX_NON_LOOPED_ALPHA(p0) end

---@param p0 number
---@param p1 number
---@param p2 number
function game.SET_PARTICLE_FX_NON_LOOPED_COLOUR(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
function game.SET_PARTICLE_FX_OVERRIDE(p0, p1) end

---@param p0 integer
function game.SET_SCRIPT_GFX_DRAW_ORDER(p0) end

---@param p0 boolean
function game.SET_SEETHROUGH(p0) end

---@param p0 number
function game.SET_SKIDMARK_RANGE_SCALE(p0) end

---@param p0 number
function game.SET_TIMECYCLE_MODIFIER_STRENGTH(p0) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 number
function game.SET_TRACKED_POINT_INFO(p0, p1, p2) end

---@param p0 number
function game.SET_TRANSITION_OUT_OF_TIMECYCLE_MODIFIER(p0) end

---@param p0 integer
---@param p1 number
function game.SET_TRANSITION_TIMECYCLE_MODIFIER(p0, p1) end

---@param p0 integer
---@param p1 number
function game.START_PETROL_TRAIL_DECALS(p0, p1) end

---@param p0 integer
---@param p1 boolean
function game.STOP_PARTICLE_FX_LOOPED(p0, p1) end

function game.UI3DSCENE_CLEAR_PATCHED_DATA() end

---@param p0 integer
function game.USE_PARTICLE_FX_ASSET(p0) end

---@param p0 malice.Thing
---@param p1 number
function game.WASH_DECALS_FROM_VEHICLE(p0, p1) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 number
function game.WASH_DECALS_IN_RANGE(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 any
---@return integer
---@return any ...
function game._0x08659E40A09AAA6C(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x0AFE63CD19E102C4(p0, p1) end

---@param p0 integer
---@param p1 boolean
---@param p2 malice.Thing
function game._0x0D96F281DFAF76C5(p0, p1, p2) end

---@param p0 malice.Vec
---@param p1 malice.Vec
---@param p2 number
---@param p3 number
---@param p4 number
---@return integer
function game._0x1901FB8088931194(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 integer
function game._0x1BBEB270B8C1C77B(p0, p1) end

---@param p0 integer
function game._0x1C9988A5E9EC7241(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
function game._0x1D7FBA4C5BE761AA(p0, p1, p2) end

---@param p0 any
---@param p1 boolean
---@return any ...
function game._0x2182A6CDBAE7E971(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0x2193BF6A96393F03(p0, p1, p2) end

function game._0x21A3A4042A77F3DC() end

---@param p0 integer
---@param p1 integer
function game._0x22FB932ECB86D078(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x2A600D742A318BD9(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
---@param p3 integer
function game._0x36F111084DF563F4(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 boolean
function game._0x3DC7ED18A4717EB2(p0, p1) end

---@param p0 integer
---@param p1 boolean
---@param p2 boolean
---@return integer
function game._0x3E0305B7E716C140(p0, p1, p2) end

---@param p0 number
function game._0x4216A58F72734BD2(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x444E2D56C3138C38(p0, p1) end

function game._0x453A5B27FB788D81() end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x45A95ACAA3489E76(p0, p1) end

---@param p0 malice.Vec
---@param p1 number
function game._0x4867B623E50FD1C3(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 boolean
---@param p3 number
---@param p4 boolean
function game._0x4A6560C618A11572(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x4B19141A09177B76(p0, p1) end

---@param p0 malice.Vec
---@param p1 malice.Vec
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
function game._0x56DA22EEE710CD38(p0, p1, p2, p3, p4, p5) end

---@param p0 any
---@return boolean
---@return any ...
function game._0x57CF6D095691C719(p0) end

---@param p0 integer
---@param p1 integer
function game._0x581750061E0C2116(p0, p1) end

---@param p0 integer
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 integer
---@param p6 boolean
---@param p7 boolean
---@return any ...
function game._0x5AABB75840D3E886(p0, p1, p2, p3, p4, p5, p6, p7) end

---@return number
function game._0x60C3ABAF41CD75E1() end

---@param p0 malice.Thing
function game._0x664F7B66A047DC8C(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x6D8EA72D59D06D57(p0, p1, p2) end

---@param p0 integer
---@param p1 boolean
function game._0x6EE1E720B7892B16(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0x77949F0967B23000(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0x7DFC3475D2052D4E(p0, p1, p2) end

---@param p0 any
---@param p1 any
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@param p7 integer
---@param p8 integer
---@param p9 integer
---@param p10 integer
---@param p11 integer
---@param p12 number
---@param p13 number
---@param p14 number
---@param p15 number
---@return any ...
function game._0x7EA9CE4910A25596(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15) end

---@param p0 integer
---@param p1 integer
function game._0x83CD1CF74C1DBDBA(p0, p1) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@param p7 number
---@param p8 number
---@param p9 malice.Vec
---@param p10 number
---@param p11 number
---@param p12 boolean
---@param p13 integer
---@param p14 integer
---@return integer
function game._0x89076BDD80270C41(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14) end

---@param p0 integer|string
---@param p1 boolean
function game._0x8B744E64C8395EDC(p0, p1) end

---@param p0 any
---@param p1 any
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@param p7 integer
---@param p8 integer
---@param p9 integer
---@param p10 integer
---@param p11 number
---@param p12 number
---@param p13 number
---@param p14 number
---@return any ...
function game._0x8D4DB9B0A2CE7065(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0x8D895E22CC55EBB1(p0, p1) end

---@param p0 any
---@return integer
---@return any ...
function game._0x8F3A432BAA08CFCE(p0) end

---@param p0 malice.Thing
---@param p1 number
---@return boolean
function game._0x918BC0E7BB2C0EA6(p0, p1) end

---@param p0 any
---@param p1 integer
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@param p7 integer
---@param p8 integer
---@param p9 integer
---@param p10 integer
---@param p11 number
---@param p12 number
---@param p13 number
---@param p14 number
---@return any ...
function game._0x9F47B86CD5A28148(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14) end

---@return number
function game._0xA1522E40CA1C2973() end

---@param p0 any
---@param p1 malice.Vec
---@param p2 malice.Vec
---@param p3 number
---@param p4 number
---@param p5 number
---@return any ...
function game._0xA199544B1C8095C8(p0, p1, p2, p3, p4, p5) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0xA465BA109B2A16B7(p0, p1) end

---@param p0 any
---@return any ...
function game._0xA639BE0BAF3CDDB1(p0) end

---@param p0 integer
---@param p1 integer
function game._0xA88D9297C4D9358E(p0, p1) end

---@param p0 integer
---@return boolean
function game._0xAC2DB18EE255D205(p0) end

---@param p0 malice.Thing
function game._0xAF4381759A6B481F(p0) end

---@param p0 integer
---@param p1 boolean
---@param p2 boolean
---@param p3 malice.Thing
---@param p4 integer
---@param p5 any
---@return any ...
function game._0xB1E7B22CB8441C23(p0, p1, p2, p3, p4, p5) end

---@param p0 integer
function game._0xB6FE1171701C7161(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
function game._0xBA025254EF860BBA(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
function game._0xBA22CF0CD6185A91(p0, p1) end

---@param p0 integer
function game._0xC46319F18F5AA1F3(p0) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 boolean
---@return any ...
function game._0xC98DB4FF5D1D01DF(p0, p1, p2) end

---@param p0 boolean
function game._0xC9A1158E603136A2(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xCA1DD9726ADFE8A4(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xCA831A2D6C5430B0(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0xDDEAD1843B42BA2C(p0, p1) end

---@param p0 integer
function game._0xDF6B189FEBC2F881(p0) end

---@param p0 number
function game._0xE2BC8358B4D4E576(p0) end

---@param p0 boolean
function game._0xE2FA57BA011ABD92(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@param p3 integer
---@param p4 integer
---@param p5 integer
---@param p6 integer
---@param p7 integer
---@param p8 integer
---@param p9 integer
---@param p10 integer
function game._0xE6A2A7B65BB06E72(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10) end

---@param p0 integer
---@return malice.Thing
function game._0xEA6B439C08E995B1(p0) end

---@param p0 number
---@param p1 number
---@param p2 number
function game._0xEB4BDA9D2F48B992(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
function game._0xF109D710F4ED27E7(p0, p1, p2) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@param p7 number
---@param p8 number
---@param p9 malice.Vec
---@param p10 number
---@param p11 integer
---@param p12 integer
---@return integer
function game._0xF64ADA162607BAAB(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12) end

---@param p0 integer
function game._0xF87ECCFCBCE9C5B7(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
---@return malice.Thing
function game._0xF9190E61D22BD052(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
function game._0xFA642BD906057434(p0, p1) end

---@param p0 malice.Vec
---@param p1 boolean
function game._ADD_BLOOD_POOL(p0, p1) end

---@param p0 malice.Thing
function game._ADD_BLOOD_POOLS_FOR_PED(p0) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 integer
function game._ADD_BLOOD_POOLS_FOR_PED_WITH_PARAMS(p0, p1, p2, p3, p4) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 boolean
---@param p5 number
---@param p6 boolean
function game._ADD_BLOOD_POOL_2(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 integer
function game._ADD_ENTITY_TO_ENTITY_MASK(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
function game._ADD_ENTITY_TO_ENTITY_MASK_WITH_INTENSITY(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 malice.Thing
---@return integer
function game._ADD_VEG_MODIFIER_ZONE(p0, p1, p2, p3) end

---@param p0 integer
---@return integer
function game._ANIMPOSTFX_GET_STACKHASH(p0) end

---@param p0 integer|string
---@return boolean
function game._ANIMPOSTFX_IS_STACKHASH_PLAYING(p0) end

---@param p0 integer|string
function game._ANIMPOSTFX_PLAY_TAG(p0) end

---@param p0 integer|string
function game._ANIMPOSTFX_PRELOAD_POSTFX_BY_STACKHASH(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 number
function game._ANIMPOSTFX_SET_POTENCY(p0, p1, p2) end

---@param p0 integer
---@param p1 number
function game._ANIMPOSTFX_SET_STRENGTH(p0, p1) end

---@param p0 integer|string
function game._ANIMPOSTFX_STOP_STACKHASH_POSTFX(p0) end

---@param p0 integer
function game._ANIMPOSTFX_STOP_TAG(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._BLOCK_PICKUP_OBJECT_LIGHT(p0, p1) end

---@param p0 boolean
function game._DISABLE_FAR_ARTIFICIAL_LIGHTS(p0) end

---@return number
function game._GET_ASPECT_RATIO() end

---@return integer
function game._GET_CURRENT_NUMBER_OF_LOCAL_PHOTOS() end

---@param p0 any
---@param p1 integer|string
---@return boolean
---@return any ...
function game._IS_TEXTURE_IN_DICT(p0, p1) end

---@param p0 integer
---@return integer
function game._NUM_PIXELS_VISIBLE_AT_TRACKED_POINT(p0) end

---@param p0 malice.Thing
function game._REMOVE_ENTITY_FROM_ENTITY_MASK(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 integer
function game._SET_LIGHTS_COLOR_FOR_ENTITY(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 number
function game._SET_LIGHTS_INTENSITY_FOR_ENTITY(p0, p1) end
