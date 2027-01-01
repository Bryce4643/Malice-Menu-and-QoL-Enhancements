---@meta
-- AUDIO: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 integer
function game.ACTIVATE_AUDIO_SLOWMO_MODE(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
function game.ADD_ENTITY_TO_AUDIO_MIX_GROUP(p0, p1, p2) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 integer
function game.ADD_PED_TO_CONVERSATION(p0, p1, p2) end

---@return boolean
function game.AUDIO_IS_MUSIC_PLAYING() end

function game.CANCEL_ALL_POLICE_REPORTS() end

---@param p0 integer
---@return boolean
function game.CANCEL_MUSIC_EVENT(p0) end

function game.CLEAR_CONVERSATION_HISTORY() end

---@param p0 integer
---@return boolean
function game.CREATE_NEW_SCRIPTED_CONVERSATION(p0) end

---@param p0 integer
function game.DEACTIVATE_AUDIO_SLOWMO_MODE(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game.DISABLE_PED_PAIN_AUDIO(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 boolean
---@return boolean
function game.DOES_CONTEXT_EXIST_FOR_THIS_PED(p0, p1, p2) end

---@return boolean
function game.DOES_PLAYER_VEH_HAVE_RADIO() end

---@param p0 malice.Thing
---@param p1 boolean
function game.ENABLE_STALL_WARNING_SOUNDS(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game.GET_AMBIENT_VOICE_NAME_HASH(p0) end

---@param p0 integer
---@return integer
function game.GET_CURRENT_SCRIPTED_CONVERSATION_LINE(p0) end

---@return integer
function game.GET_MUSIC_PLAYTIME() end

---@return integer
function game.GET_NUM_UNLOCKED_RADIO_STATIONS() end

---@return integer
function game.GET_PLAYER_RADIO_STATION_GENRE() end

---@return integer
function game.GET_PLAYER_RADIO_STATION_INDEX() end

---@param p0 integer
---@return integer
function game.GET_RADIO_STATION_NAME(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_AMBIENT_SPEECH_DISABLED(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_AMBIENT_SPEECH_PLAYING(p0) end

---@return boolean
function game.IS_ANY_POSITIONAL_SPEECH_PLAYING() end

---@param p0 malice.Thing
---@return boolean
function game.IS_ANY_SPEECH_PLAYING(p0) end

---@param p0 integer
---@return boolean
function game.IS_AUDIO_SCENE_ACTIVE(p0) end

---@param p0 integer
---@return boolean
function game.IS_MISSION_NEWS_STORY_UNLOCKED(p0) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 boolean
---@return boolean
function game.IS_PED_IN_CURRENT_CONVERSATION(p0, p1, p2) end

---@return boolean
function game.IS_RADIO_RETUNING() end

---@param p0 integer
---@return boolean
function game.IS_SCRIPTED_CONVERSATION_LOADED(p0) end

---@param p0 integer
---@return boolean
function game.IS_SCRIPTED_CONVERSATION_PLAYING(p0) end

---@param p0 malice.Thing
---@return boolean
function game.IS_SCRIPTED_SPEECH_PLAYING(p0) end

---@param p0 integer
---@param p1 boolean
---@param p2 boolean
---@param p3 boolean
---@param p4 boolean
function game.PAUSE_SCRIPTED_CONVERSATION(p0, p1, p2, p3, p4) end

---@param p0 malice.Vec
---@param p1 any
---@return boolean
---@return any ...
function game.PLAY_AMBIENT_SPEECH_FROM_POSITION_NATIVE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
---@param p3 boolean
---@param p4 boolean
function game.PLAY_PAIN(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game.PLAY_PED_AMBIENT_SPEECH_NATIVE(p0, p1) end

function game.RELEASE_SCRIPT_AUDIO_BANK() end

---@param p0 malice.Thing
---@param p1 number
function game.REMOVE_ENTITY_FROM_AUDIO_MIX_GROUP(p0, p1) end

---@param p0 integer
function game.RESTART_SCRIPTED_CONVERSATION(p0) end

---@param p0 integer
---@param p1 boolean
---@param p2 boolean
function game.SET_AMBIENT_ZONE_STATE(p0, p1, p2) end

---@param p0 integer
---@param p1 integer|string
---@param p2 malice.Thing
function game.SET_ENTITY_FOR_NULL_CONV_PED(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_HORN_ENABLED(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_IS_SCRIPTED_SPEECH_DISABLED(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 malice.Vec
function game.SET_POSITION_FOR_NULL_CONV_PED(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_SIREN_BYPASS_MP_DRIVER_CHECK(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_SIREN_WITH_NO_DRIVER(p0, p1) end

---@param p0 boolean
---@param p1 boolean
---@param p2 boolean
function game.SET_VEHICLE_CONVERSATIONS_PERSIST(p0, p1, p2) end

---@param p0 malice.Thing
function game.SET_VEH_HAS_NORMAL_RADIO(p0) end

function game.SKIP_RADIO_FORWARD() end

---@param p0 integer
function game.SKIP_TO_NEXT_SCRIPTED_CONVERSATION_LINE(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game.STOP_CURRENT_PLAYING_AMBIENT_SPEECH(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game.STOP_CURRENT_PLAYING_SPEECH(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.STOP_PED_SPEAKING(p0, p1) end

---@param p0 integer
---@param p1 boolean
---@param p2 boolean
---@return integer
function game.STOP_SCRIPTED_CONVERSATION(p0, p1, p2) end

---@param p0 integer
function game.UNLOCK_MISSION_NEWS_STORY(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer|string
function game.USE_FOOTSTEP_SCRIPT_SWEETENERS(p0, p1, p2) end

---@param p0 any
---@param p1 integer
---@return any ...
function game._0x0207ADBAA8BE3B91(p0, p1) end

---@param p0 integer
function game._0x06400395719392FD(p0) end

---@param p0 integer
---@return boolean
function game._0x07A9CA3BC0D587C8(p0) end

---@param p0 any
---@return integer
---@return any ...
function game._0x091882DE52B6EA54(p0) end

---@return boolean
function game._0x09AEDBC5D4EFE526() end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x0D4C773BA6E9C6E8(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 integer
function game._0x0E476E913B7E5DC2(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 any
---@return integer
---@return any ...
function game._0x0EBE4BD680AD8903(p0, p1) end

---@param p0 malice.Thing
function game._0x114F718A70422197(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return integer
---@return any ...
function game._0x11D6D35159CBF789(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return integer
---@return any ...
function game._0x162F83ECA6218A46(p0, p1) end

---@return integer
function game._0x16DB948F087643BE() end

---@param p0 integer
---@return boolean
function game._0x16F651EFEC6190D0(p0) end

---@param p0 integer
---@return boolean
function game._0x18FA57490F9BD54C(p0) end

---@param p0 integer
---@param p1 malice.Vec
function game._0x1D7161413525F8A0(p0, p1) end

---@param p0 integer
function game._0x1D7887320A03644B(p0) end

---@param p0 integer
function game._0x214EBCB20C3E758F(p0) end

---@param p0 integer
---@param p1 number
---@return boolean
function game._0x26B0B99597630CA0(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 number
function game._0x28BB7619BA205458(p0, p1, p2) end

---@param p0 malice.Thing
function game._0x29BCE81127E769D6(p0) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0x2B5C25E06CA24269(p0, p1) end

---@param p0 integer
---@return integer
function game._0x2CD66CE71C0564AB(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game._0x3020D780C1CFFDD7(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game._0x30378601D0006082(p0, p1) end

---@param p0 integer
function game._0x313C58355FADCAEA(p0) end

---@return boolean
function game._0x3228AB1245B77A2D() end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0x334FA1E99A0A0520(p0, p1) end

---@param p0 boolean
function game._0x363CA2A4A1B8B6E3(p0) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0x363FB0C93D3B5E5D(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0x39C7B1995522E6E6(p0, p1) end

---@return boolean
function game._0x39CE54E0DDC713C1() end

---@param p0 malice.Thing
---@param p1 number
---@param p2 boolean
---@return boolean
function game._0x3ABE57D595F9AD3F(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0x3E1B167E817C02B3(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0x3EFE26EE3DC28856(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x424921CA61574C02(p0, p1) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0x44B99A791D87CAFE(p0, p1) end

---@param p0 integer
---@return boolean
function game._0x454D276746C6CF29(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
---@return boolean
function game._0x45C3A922203A309E(p0, p1, p2) end

---@param p0 integer
---@return boolean
function game._0x49243ABE3D72C715(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x49A52CDA1FAD0F2E(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 malice.Thing
function game._0x4ADBA08B32C26691(p0, p1, p2) end

function game._0x4AE59B3EDA5FC337() end

---@param p0 integer
---@return integer
function game._0x4B41572D497CC750(p0) end

---@param p0 integer
function game._0x4FFB01E04EA762C6(p0) end

---@param p0 boolean
function game._0x5228E1BFB8B1B049(p0) end

---@param p0 boolean
---@return boolean
function game._0x52E7C592801CC7D8(p0) end

---@param p0 boolean
---@return boolean
function game._0x53342055DCF38688(p0) end

---@param p0 integer
function game._0x536AF9217F976D97(p0) end

---@param p0 integer
function game._0x53B5B8096C181FAB(p0) end

---@param p0 malice.Thing
---@return integer
function game._0x56C92433B5671DD7(p0) end

---@param p0 integer
---@return boolean
function game._0x572591FA22E2583C(p0) end

---@return boolean
function game._0x5729033625EDA6F2() end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x584C4944E94361AA(p0, p1) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x5856A33AB305C4EB(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x58F42912BE725C5A(p0, p1) end

---@param p0 integer
---@param p1 malice.Thing
function game._0x5B7B50A4B51DBB0F(p0, p1) end

---@param p0 integer
function game._0x5BAB380BB336F715(p0) end

---@param p0 integer
---@param p1 malice.Vec
function game._0x5BCDDC748EB011D2(p0, p1) end

function game._0x5DCA2E8855A8FBAB() end

---@return boolean
function game._0x621221D12B11A7C3() end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x63864FBF4E83982E(p0, p1) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x677FF584DDFB6EF5(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
---@param p3 boolean
---@return integer
function game._0x67CFF02EF5DC43A0(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 malice.Thing
function game._0x6ABE55C01B13BF23(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@return boolean
function game._0x6AF65AE9540919BE(p0, p1, p2) end

---@param p0 malice.Vec
---@return boolean
function game._0x6BB578E4FC89D874(p0) end

---@param p0 boolean
---@return boolean
function game._0x6BB86CE0A5ECA795(p0) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0x6D452DECAA3BF48A(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 number
function game._0x6DFA31CE5F28660F(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@param p3 boolean
---@param p4 boolean
---@return integer
---@return any ...
function game._0x6E60C14FB1196778(p0, p1, p2, p3, p4) end

function game._0x6ECB2086C9366752() end

---@param p0 integer
function game._0x6EDC1C472F721353(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x74C4241B2912BA19(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0x752A35F2866CD4A8(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0x753E0E179AB2FF0F(p0, p1) end

---@param p0 integer
---@param p1 boolean
---@return integer
function game._0x75974C32670BA685(p0, p1) end

---@param p0 integer
---@param p1 malice.Thing
function game._0x76135DBC8D4B5FD5(p0, p1) end

function game._0x783FA32D64D39358() end

---@param p0 integer
---@param p1 malice.Thing
function game._0x79D1FF578D38C62B(p0, p1) end

---@param p0 integer
function game._0x7D02B81E75B54F63(p0) end

---@param p0 integer
function game._0x812D762A67DFAAF8(p0) end

---@return boolean
function game._0x89839F28C39A7645() end

---@param p0 integer
---@return boolean
function game._0x89AAC13D88289B4E(p0) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0x89D2DB8B713E6164(p0, p1) end

---@param p0 integer
---@return integer
function game._0x8B8397A4EF56FD70(p0) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x8CA0A2F245D5AFB7(p0, p1) end

---@param p0 integer
function game._0x8CEF1452C8BFAFA2(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 malice.Thing
---@param p3 integer
---@param p4 integer
---@param p5 integer
---@return boolean
function game._0x8E9AFE80626AEE27(p0, p1, p2, p3, p4, p5) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x8EC3AB43B3C128B2(p0, p1) end

---@param p0 integer
---@return boolean
function game._0x900CAA52D9109732(p0) end

---@param p0 any
---@return boolean
---@return any ...
function game._0x9204CFC4E4C4BC4B(p0) end

---@param p0 integer
function game._0x920E2B0799F57078(p0) end

---@param p0 malice.Thing
---@return malice.Thing
function game._0x9272C400555EBD7D(p0) end

---@return integer
function game._0x94CF96E6CE45C1FD() end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
---@return integer
function game._0x9A1EC039FD93F37D(p0, p1, p2) end

---@param p0 integer
function game._0x9AAB62BB8D2F5ADE(p0) end

---@param p0 any
---@return boolean
---@return any ...
function game._0x9D27516D9F8BE4F7(p0) end

---@return malice.Thing
function game._0x9E922CE01563A2C8() end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
function game._0xA029C510F280295A(p0, p1, p2) end

---@param p0 boolean
---@return boolean
function game._0xA284EF8E7B88B751(p0) end

---@param p0 integer
function game._0xA620727E5E485B16(p0) end

---@param p0 integer
function game._0xA8423A60990371F0(p0) end

---@param p0 integer
function game._0xAC83B9026F5A7956(p0) end

---@param p0 integer
---@param p1 malice.Vec
function game._0xB05553D0CDF5D425(p0, p1) end

---@param p0 integer
function game._0xB233F62AD14982A9(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
---@param p3 boolean
function game._0xB48309D0B2155BB0(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@param p3 boolean
---@return boolean
function game._0xBB4785FF35F169D8(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xBB80969118514B90(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0xBC148C5D06C16D55(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xBD6EFF58FEBCBE8E(p0, p1) end

---@param p0 integer
---@return boolean
function game._0xBE5C23272279A9D1(p0) end

---@param p0 integer
function game._0xBE7D321792EBCE8B(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xBEFA10375C914966(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@return boolean
function game._0xBF04DDD5E14CFA08(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
function game._0xBF1F301F1932F48A(p0, p1) end

---@param p0 integer
---@return boolean
function game._0xBF3948AADF480964(p0) end

function game._0xC4758A2FB7A7EB71() end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 boolean
---@param p4 boolean
---@param p5 boolean
---@param p6 any
---@param p7 integer
---@return integer
---@return any ...
function game._0xC66E5C39D8F38065(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0xC76DC72F6AB0DF3F(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0xC8579021B51E200C(p0, p1) end

---@param p0 integer
---@return boolean
function game._0xCC76678D9B79D22D(p0) end

---@param p0 integer
---@param p1 malice.Thing
function game._0xCF10B9349B27F688(p0, p1) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0xD081442414BA38CE(p0, p1) end

---@param p0 integer
function game._0xD248BA70D9C37382(p0) end

---@param p0 any
---@param p1 integer
---@return any ...
function game._0xD3DCFAF693C353C9(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xD7E6EB2F7F2ABEB3(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0xD98399CEB2DD4D4B(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 integer
---@param p3 integer
---@return boolean
function game._0xD9C01B4B8F539DCA(p0, p1, p2, p3) end

---@param p0 integer
---@return boolean
function game._0xDD2C81B69A33AB27(p0) end

---@param p0 integer
function game._0xDD9CFCED8AC3AD81(p0) end

---@param p0 integer
---@return integer
function game._0xE70B727DD6A7A614(p0) end

function game._0xE7DBA8155338C1E0() end

---@param p0 integer|string
---@param p1 malice.Thing
---@return boolean
function game._0xE97A422A2EF46064(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xE986E78B94B9F40F(p0) end

---@param p0 integer
function game._0xEA1371159A8FA03D(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return integer
---@return any ...
function game._0xEA8BDD2E7DA931BA(p0, p1, p2) end

---@param p0 any
---@param p1 boolean
---@return any ...
function game._0xEB9443B72FDDEC28(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0xEBD41FA0EF27A74F(p0, p1, p2) end

---@param p0 integer
---@param p1 malice.Vec
function game._0xEC81D1643DB667B2(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 integer
---@return any ...
function game._0xEC9C32E731043EA8(p0, p1, p2) end

function game._0xECE8CF69D3B02227() end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0xED6B56790E9B61F3(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0xEDE015BFB4DBF0BE(p0, p1, p2) end

---@param p0 integer
---@return boolean
function game._0xEE566962A01B2640(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 number
function game._0xEF0DACEE0FEC2E10(p0, p1, p2) end

---@param p0 integer
function game._0xEF18DF7F60B7E66F(p0) end

---@param p0 any
---@param p1 boolean
---@return boolean
---@return any ...
function game._0xEF211A4EE7D4075D(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return any ...
function game._0xF03D6B0B7AB5351B(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0xF1FD815062F68265(p0, p1) end

---@param p0 integer
function game._0xF3129B08E12A6992(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
---@return boolean
function game._0xF5FA75CD1DB37E7D(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 integer
---@param p3 integer
---@return boolean
function game._0xF625BBF071B1E61D(p0, p1, p2, p3) end

---@param p0 integer
---@return boolean
function game._0xF705EC66ECA84EBE(p0) end

---@param p0 malice.Thing
function game._0xF71B58FBDB6F515E(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 any
---@param p3 integer
---@param p4 integer
---@param p5 integer
---@return any ...
function game._0xF9A6FCBE6C5EBDEC(p0, p1, p2, p3, p4, p5) end

---@param p0 boolean
---@return boolean
function game._0xF9B42C6F01A39E88(p0) end

---@param p0 integer
---@return integer
function game._0xFBC5DA887D632DD1(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 boolean
---@return boolean
function game._0xFCBF9A1833FF0D29(p0, p1, p2) end

---@param p0 integer
---@param p1 boolean
function game._0xFD2745E884486216(p0, p1) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0xFDA0BC869A81E87B(p0, p1) end

---@param p0 integer
function game._CLEAR_CONVERSATION_HISTORY_FOR_SCRIPTED_CONVERSATION(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return integer
---@return any ...
function game._CREATE_NEW_SCRIPTED_PED_AMBIENT_SPEECH(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._GET_LAST_PLAYED_SPEECH_FOR_PED(p0) end

---@param p0 boolean
---@return boolean
function game._IS_ANY_CONVERSATION_PLAYING(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game._IS_PED_IN_ANY_CONVERSATION(p0, p1) end

---@param p0 integer
---@return boolean
function game._IS_SCRIPTED_CONVERSATION_CREATED(p0) end

---@param p0 integer
---@return boolean
function game._IS_SCRIPTED_CONVERSION_ONGOING(p0) end

---@param p0 integer
---@return integer
function game._PLAY_SOUND_FROM_SCRIPTED_PED_AMBIENT_SPEECH(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
function game._SET_WHISTLE_CONFIG_FOR_PED(p0, p1, p2) end

---@param p0 boolean
---@param p1 boolean
---@param p2 boolean
function game._STOP_ALL_SCRIPTED_CONVERSIONS(p0, p1, p2) end

---@param p0 integer|string
---@return boolean
function game._TRIGGER_MUSIC_EVENT_WITH_HASH(p0) end
