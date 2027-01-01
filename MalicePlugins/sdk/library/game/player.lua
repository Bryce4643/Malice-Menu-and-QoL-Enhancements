---@meta
-- PLAYER: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 malice.Thing
function game.CLEAR_PLAYER_WANTED_LEVEL(p0) end

---@param p0 any
---@param p1 boolean
---@return any ...
function game.DISABLE_PLAYER_FIRING(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return integer
---@return any ...
function game.GET_DISCOVERABLE_NAME_HASH_AND_TYPE_FOR_ENTITY(p0, p1) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game.GET_ENTITY_PLAYER_IS_FREE_AIMING_AT(p0, p1) end

---@return integer
function game.GET_MAX_WANTED_LEVEL() end

---@return malice.Thing
function game.GET_PLAYERS_LAST_VEHICLE() end

---@return integer
function game.GET_PLAYER_INDEX() end

---@param p0 integer
---@param p1 any
---@param p2 boolean
---@param p3 boolean
---@return boolean
---@return any ...
function game.GET_PLAYER_INTERACTION_TARGET_ENTITY(p0, p1, p2, p3) end

---@param p0 integer
---@return malice.Thing
function game.GET_PLAYER_PED(p0) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game.GET_PLAYER_TARGET_ENTITY(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game.GET_PLAYER_WANTED_LEVEL(p0) end

---@param p0 integer
---@return integer
function game.GET_WANTED_LEVEL_THRESHOLD(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game.GIVE_PLAYER_RAGDOLL_CONTROL(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game.IS_PLAYER_BEING_ARRESTED(p0, p1) end

---@return boolean
function game.IS_PLAYER_BEING_ARRESTED_C7F3() end

---@param p0 integer
---@return boolean
function game.IS_PLAYER_DEAD(p0) end

---@param p0 integer
---@return boolean
function game.IS_PLAYER_FREE_AIMING(p0) end

---@param p0 integer
---@param p1 malice.Thing
---@return boolean
function game.IS_PLAYER_FREE_AIMING_AT_ENTITY(p0, p1) end

---@return boolean
function game.IS_PLAYER_ONLINE() end

---@param p0 integer
---@return boolean
function game.IS_PLAYER_PLAYING(p0) end

---@param p0 integer
---@return boolean
function game.IS_PLAYER_TARGETTING_ANYTHING(p0) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 boolean
---@return boolean
function game.IS_PLAYER_TARGETTING_ENTITY(p0, p1, p2) end

---@return boolean
function game.IS_PLAYER_TELEPORT_ACTIVE() end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game.IS_PLAYER_WANTED_LEVEL_GREATER(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game.IS_SPECIAL_ABILITY_ACTIVE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game.IS_SPECIAL_ABILITY_ENABLED(p0, p1) end

---@return malice.Thing
function game.PLAYER_PED_ID() end

function game.REMOVE_SCRIPT_FIRE_POSITION() end

---@param p0 integer
function game.REPORT_CRIME(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game.REPORT_POLICE_SPOTTED_PLAYER(p0, p1) end

---@param p0 malice.Thing
function game.RESET_PLAYER_ARREST_STATE(p0) end

---@param p0 integer
function game.RESET_PLAYER_INPUT_GAIT(p0) end

---@param p0 malice.Thing
function game.RESET_WANTED_LEVEL_DIFFICULTY(p0) end

---@param p0 integer
---@param p1 number
function game.SET_AIR_DRAG_MULTIPLIER_FOR_PLAYERS_VEHICLE(p0, p1) end

---@param p0 malice.Thing
function game.SET_ALL_NEUTRAL_RANDOM_PEDS_FLEE_THIS_FRAME(p0) end

---@param p0 malice.Thing
function game.SET_ALL_RANDOM_PEDS_FLEE_THIS_FRAME(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_DISABLE_AMBIENT_MELEE_MOVE(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_EVERYONE_IGNORE_PLAYER(p0, p1) end

---@param p0 integer
function game.SET_MAX_WANTED_LEVEL(p0) end

---@param p0 integer
---@param p1 boolean
---@param p2 malice.Thing
---@param p3 integer
---@param p4 boolean
---@param p5 boolean
function game.SET_PLAYER_FORCED_AIM(p0, p1, p2, p3, p4, p5) end

---@param p0 integer
---@param p1 number
function game.SET_PLAYER_HEALTH_RECHARGE_MULTIPLIER(p0, p1) end

---@param p0 integer
---@param p1 integer|string
---@param p2 boolean
function game.SET_PLAYER_MODEL(p0, p1, p2) end

---@param p0 integer
---@param p1 boolean
function game.SET_PLAYER_SIMULATE_AIMING(p0, p1) end

---@param p0 integer
---@param p1 boolean
function game.SET_PLAYER_TARGETING_MODE(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game.SET_POLICE_IGNORE_PLAYER(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game.SET_WANTED_LEVEL_DIFFICULTY(p0, p1) end

---@param p0 integer
---@param p1 number
---@param p2 integer
---@param p3 number
---@param p4 boolean
---@param p5 boolean
function game.SIMULATE_PLAYER_INPUT_GAIT(p0, p1, p2, p3, p4, p5) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 number
---@param p3 boolean
---@param p4 boolean
---@param p5 boolean
---@param p6 boolean
---@param p7 boolean
---@param p8 boolean
function game.START_PLAYER_TELEPORT(p0, p1, p2, p3, p4, p5, p6, p7, p8) end

function game.STOP_PLAYER_TELEPORT() end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 integer
---@param p3 integer
---@param p4 integer
function game.SUPPRESS_CRIME_THIS_FRAME(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 boolean
---@return boolean
function game.UPDATE_PLAYER_TELEPORT(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
---@param p3 boolean
---@param p4 boolean
function game.VI_CHARGE_SPECIAL_ABILITY(p0, p1, p2, p3, p4) end

---@return integer
function game.VI_CREATE_OUTFIT_COLLECTION() end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
function game.VI_FILL_PLAYER_SPECIAL_ABILITY_PART(p0, p1, p2) end

---@return integer
function game.VI_GET_LEADS_RELATIONSHIP_LEVEL() end

---@return number
function game.VI_GET_LEADS_RELATIONSHIP_VALUE() end

---@return malice.Thing
function game.VI_GET_PLAYERS_LAST_VEHICLE_B() end

---@param p0 integer
---@return integer
function game.VI_GET_PLAYER_CHARACTER_HASH(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return number
function game.VI_GET_PLAYER_SPECIAL_ABILITY_AMOUNT(p0, p1) end

---@return malice.Thing
function game.VI_GET_SECONDARY_PLAYER_PED() end

---@param p0 malice.Thing
---@param p1 integer
function game.VI_RAISE_PLAYER_WANTED_LEVEL(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game.VI_RESET_PLAYER_SPECIAL_ABILITY(p0, p1) end

---@param p0 integer
---@param p1 integer
function game.VI_SET_LEADS_RELATIONSHIP_VALUE(p0, p1) end

---@param p0 integer
function game._0x00F6E2618E1D85F7(p0) end

---@return boolean
function game._0x0250A25D02FF11AC() end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x0272DACEE5EA99AD(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0x0321DB0FF7E8A7FE(p0, p1) end

---@param p0 integer
function game._0x05A8BB5E53B65B80(p0) end

---@return integer
function game._0x079CC8ACD422F8FD() end

---@param p0 integer
---@return boolean
function game._0x07A98578D6B1A671(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x0872A3BC859C70FC(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
function game._0x095E71ED26659C90(p0, p1) end

---@param p0 malice.Vec
---@param p1 number
function game._0x0BEF45D465F8523F(p0, p1) end

---@param p0 any
---@return boolean
---@return any ...
function game._0x0C6D702E1CFE82CE(p0) end

---@param p0 integer
---@param p1 integer
function game._0x0CC0B6F6B3F609C7(p0, p1) end

---@param p0 boolean
---@param p1 integer
function game._0x0CF3C62C507E765A(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 any
---@param p3 integer
---@return integer
---@return any ...
function game._0x0D705C30D6E46F42(p0, p1, p2, p3) end

---@param p0 any
---@return integer
---@return any ...
function game._0x0E602F844822A017(p0) end

---@param p0 any
---@return any ...
function game._0x0F47A25C1177B3F4(p0) end

---@param p0 integer
---@param p1 integer
function game._0x0F8559501E73048A(p0, p1) end

---@param p0 malice.Vec
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x10117A64433BD4FA(p0, p1, p2) end

---@return integer
function game._0x1042FF45EADB37E1() end

---@param p0 malice.Thing
function game._0x105DBD64EA6217F7(p0) end

---@return boolean
function game._0x11826210DD9800F0() end

---@param p0 any
---@return integer
---@return any ...
function game._0x11FC6C41BCF22916(p0) end

---@param p0 any
---@return any ...
function game._0x120682EEA28614CE(p0) end

---@param p0 integer
---@param p1 boolean
---@return boolean
function game._0x127634E91716C1A1(p0, p1) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 malice.Thing
---@param p3 boolean
---@param p4 integer
---@param p5 number
---@param p6 malice.Vec
function game._0x1347937AA833A71A(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x1398B9B9FEC0649D(p0, p1) end

---@param p0 integer
---@param p1 boolean
function game._0x15233839FD942F2F(p0, p1) end

---@return integer
function game._0x1686F04F5757B0FB() end

---@param p0 any
---@return boolean
---@return any ...
function game._0x16C336425232BA14(p0) end

---@param p0 integer
---@param p1 number
function game._0x16CA1E254AE061BD(p0, p1) end

---@param p0 integer
---@param p1 integer|string
function game._0x19029EC4DFC9512D(p0, p1) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@param p3 integer
---@return any ...
function game._0x1932244C80CF42D2(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x19FD7C058006B8CD(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x1A909A105245CF7D(p0, p1) end

---@param p0 integer
---@return integer
function game._0x1AD78A0216DC5A93(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return any ...
function game._0x1B4FFB599E891ED5(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
function game._0x1BEBB141206D576B(p0, p1) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x1D3E605C8C266E8F(p0, p1) end

---@param p0 integer
function game._0x1E2183CFA8476A5B(p0) end

---@param p0 integer
function game._0x1F8E421B2B0BE4E2(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 any
---@return boolean
---@return any ...
function game._0x1F92EB6E86D71533(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x1FA587E85DE97A2A(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 any
---@return boolean
---@return any ...
function game._0x2082B2A2816D154D(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
function game._0x21568C7116B0B85B(p0, p1, p2) end

---@param p0 any
---@return any ...
function game._0x23B6603D00ED49EC(p0) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 boolean
---@param p3 boolean
function game._0x255C369E30953857(p0, p1, p2, p3) end

---@param p0 integer
---@return boolean
function game._0x28C9D763666638E0(p0) end

---@param p0 integer
---@return integer
function game._0x2914A92283CD0C67(p0) end

---@param p0 integer
function game._0x2A5FB5EBF1CD7145(p0) end

---@param p0 any
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 any
---@param p6 any
---@param p7 any
---@param p8 any
---@param p9 any
---@param p10 any
---@param p11 any
---@param p12 any
---@param p13 any
---@param p14 any
---@param p15 any
---@param p16 any
---@param p17 any
---@param p18 any
---@param p19 any
---@param p20 any
---@param p21 integer
---@return integer
---@return any ...
function game._0x2B0F9CBA8D1367CD(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20, p21) end

---@return boolean
function game._0x2B97DF47AF6EA711() end

---@param p0 integer
function game._0x2BE0C75F0255927C(p0) end

---@param p0 any
---@return integer
---@return any ...
function game._0x2C9D74213EE6EBC6(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
function game._0x2DE77B7763A8DBB0(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 integer
function game._0x2DF725BF818561D3(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 number
function game._0x30C8ED8D2018A988(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 number
function game._0x30E8571B2AD85E6A(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@return malice.Thing
function game._0x310E70095B7F69CA(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x317FC19343F91A7B(p0) end

---@param p0 integer
---@return number
function game._0x31E7474CF5A25DAC(p0) end

---@param p0 integer
---@param p1 boolean
function game._0x33C12DA87A6E1196(p0, p1) end

---@param p0 integer|string
---@param p1 integer
function game._0x33D253FD995F1CE2(p0, p1) end

---@param p0 integer
function game._0x33E6427C2AD626D6(p0) end

---@param p0 integer
---@return integer
function game._0x344BA8917949F47F(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x3485F4AEA9569DED(p0, p1, p2) end

---@param p0 boolean
function game._0x34F56E76DC3AA7C8(p0) end

---@param p0 integer
function game._0x35C0E668B47569B5(p0) end

---@param p0 integer
---@param p1 malice.Vec
function game._0x35C71FAC24C9D519(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x36281907A619C964(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return number
function game._0x3667B44F0B027E92(p0, p1) end

---@param p0 integer
---@param p1 malice.Vec
function game._0x36689205015F57C6(p0, p1) end

---@param p0 number
function game._0x370CEFE995818886(p0) end

---@param p0 boolean
function game._0x37108DFD10146EFA(p0) end

---@return boolean
function game._0x379D9C2ABBEBA368() end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x382E44B1F99F91B5(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 boolean
---@param p4 any
---@param p5 integer
---@return integer
---@return any ...
function game._0x3917CCB414B4228D(p0, p1, p2, p3, p4, p5) end

---@param p0 integer
---@return boolean
function game._0x3960C73EA0A64600(p0) end

---@param p0 integer
---@param p1 number
function game._0x3AF152C8B50EC629(p0, p1) end

---@param p0 integer
---@return integer
function game._0x3BD829C2732F126A(p0) end

---@param p0 integer
---@param p1 integer
function game._0x3CEB6BF68C309CC0(p0, p1) end

---@param p0 integer
---@param p1 number
function game._0x3D243633C505CAE3(p0, p1) end

---@param p0 integer
---@return number
function game._0x3D2CC1941DB023F0(p0) end

---@param p0 integer
---@param p1 integer
function game._0x3DF5AF260BEF017B(p0, p1) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x3E19E6E89A725429(p0, p1) end

---@param p0 integer
---@param p1 number
function game._0x3EE8264B24D69DA8(p0, p1) end

---@param p0 integer
function game._0x3F29BC097139E9E0(p0) end

---@param p0 integer
---@param p1 integer|string
function game._0x3F46B351D9994B21(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x3F4D07D3293F5738(p0, p1) end

---@return boolean
function game._0x40077D8A2516D4DC() end

---@param p0 integer
---@param p1 number
function game._0x4095C5D4D9C37B64(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 integer
---@param p3 number
---@param p4 number
function game._0x40BAB5B3BF4A5426(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x40CFD84F380A3AC0(p0, p1) end

---@param p0 malice.Vec
---@param p1 malice.Vec
---@param p2 integer
---@param p3 malice.Thing
---@param p4 integer
---@param p5 boolean
---@return boolean
function game._0x40EE23F48CCDCC65(p0, p1, p2, p3, p4, p5) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x4120447EF3E09F9E(p0, p1) end

---@param p0 any
---@param p1 any
---@return integer
---@return any ...
function game._0x43248C3614268FBD(p0, p1) end

---@param p0 integer
function game._0x43DE909335093488(p0) end

---@param p0 integer
---@return boolean
function game._0x4433B5071F5FDAB2(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x452DF102B925F743(p0, p1, p2) end

---@param p0 integer
function game._0x4541F51EECC19AE1(p0) end

---@param p0 integer
---@param p1 malice.Thing
---@return boolean
function game._0x45CF7A3B32D3D988(p0, p1) end

---@param p0 integer
---@param p1 number
function game._0x45D685814FA02FEC(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 any
---@return boolean
---@return any ...
function game._0x45E7400267E0181B(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer|string
function game._0x476D759F624BD885(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x481800777FFB3580(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 any
---@return boolean
---@return any ...
function game._0x484BDE13288DF543(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x48C6960883FA7617(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game._0x4940038CC22DA48C(p0) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x49C4F0018C4927CC(p0, p1) end

---@param p0 any
---@return any ...
function game._0x49FA947272EDF6CF(p0) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x4A36708A59FA5270(p0, p1) end

---@param p0 integer
---@return number
function game._0x4A845CCF34305926(p0) end

---@param p0 integer
function game._0x4A921D6297615511(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x4C2A12F35187DD87(p0) end

---@param p0 integer|string
---@param p1 malice.Vec
---@param p2 malice.Thing
---@param p3 malice.Vec
---@param p4 boolean
---@param p5 boolean
---@param p6 integer
---@param p7 boolean
---@param p8 boolean
---@return integer
function game._0x4C941FA2C85614FE(p0, p1, p2, p3, p4, p5, p6, p7, p8) end

---@param p0 integer|string
---@return boolean
function game._0x4C95611645602345(p0) end

---@param p0 integer
---@param p1 malice.Thing
function game._0x4D5F7DEC800379F1(p0, p1) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x4DE9EE52F9F0508C(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x4E2819059500D803(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
function game._0x4EC4A0C4EDAF53C4(p0, p1, p2) end

---@param p0 any
---@param p1 integer
---@param p2 boolean
---@param p3 integer
---@return any ...
function game._0x4EF83194F9141FBD(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
---@return malice.Thing
function game._0x4F82B1292711B1BA(p0, p1) end

---@param p0 integer|string
---@param p1 number
function game._0x4FA3A918D3A62600(p0, p1) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 boolean
function game._0x4FBF328F0E1881D9(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0x500B1E24F3ADC6D1(p0, p1, p2) end

---@param p0 integer
---@return integer
function game._0x5200D00C0C67AB21(p0) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x5223E33416987939(p0, p1) end

---@param p0 any
---@return any ...
function game._0x52BAA7CC38F38D5B(p0) end

---@param p0 integer
function game._0x52D6F505B13A14A4(p0) end

---@param p0 integer
---@param p1 boolean
function game._0x54A7A9BEF9C3D1B2(p0, p1) end

---@param p0 malice.Thing
---@return number
function game._0x54EB353FB695866D(p0) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 boolean
function game._0x57B35A271FB52BD2(p0, p1, p2) end

---@param p0 integer|string
---@param p1 integer
---@return integer
function game._0x57CE93EFA49B9295(p0, p1) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 number
function game._0x58ECF63BF0556EC8(p0, p1, p2) end

---@param p0 integer
---@param p1 number
function game._0x58ED5B3D7759DB80(p0, p1) end

---@param p0 integer
function game._0x5960D85E51D7D4E1(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0x5A42A88C8E7AD8BB(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
function game._0x5A8ADE4B0F7A70F5(p0, p1) end

---@param p0 boolean
function game._0x5B05B42C8B16249B(p0) end

function game._0x5BAF165C48306867() end

---@param p0 malice.Thing
---@param p1 number
function game._0x5C14911DCD0BCDF9(p0, p1) end

---@return malice.Thing
function game._0x5C2CB31B3FF34ADB() end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
function game._0x5C7300FDB87C96D6(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x5C99C16D0BAD88EF(p0, p1) end

---@param p0 integer
function game._0x5CFF2D77BF7C43F5(p0) end

function game._0x5D4685E6C5EFEE4F() end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x5E217FC139B197E3(p0, p1) end

function game._0x5F097CD78E049BE2() end

---@param p0 integer
---@return boolean
function game._0x5F1FCCF0AE7A57DB(p0) end

---@param p0 any
---@return any ...
function game._0x5FA7F3EA1E9AB816(p0) end

---@param p0 integer
---@return boolean
function game._0x6123E19EF13A5583(p0) end

---@param p0 integer|string
---@param p1 malice.Thing
---@param p2 any
---@return any ...
function game._0x6176263D9ADFEB38(p0, p1, p2) end

---@return boolean
function game._0x618C23260BB535A9() end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x61A08CBC8E835091(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x6289CDECA0F87635(p0, p1) end

---@param p0 integer
function game._0x62D6FDFEA82F839E(p0) end

---@param p0 integer
---@param p1 integer
function game._0x6377BDA09140EF83(p0, p1) end

---@param p0 boolean
function game._0x644F42ECD6C19481(p0) end

---@param p0 integer|string
---@param p1 malice.Thing
---@param p2 any
---@return any ...
function game._0x6462C1BE6BD5B700(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x6537F43C1BA186C5(p0, p1, p2) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 malice.Vec
---@param p3 number
---@param p4 number
---@return boolean
function game._0x653DF80E741CFB2E(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 any
---@return boolean
---@return any ...
function game._0x65C66DBA6C3C6A4B(p0, p1, p2, p3) end

---@return boolean
function game._0x66290311F0CBB909() end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x67EA04702D722FD5(p0, p1, p2) end

---@param p0 integer
---@return integer
function game._0x67F00F0822E9711A(p0) end

---@param p0 integer
---@param p1 boolean
---@param p2 number
---@param p3 boolean
---@param p4 number
function game._0x6835F9ADE2D4DF71(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 integer|string
---@param p2 integer
function game._0x6880512C68E877A4(p0, p1, p2) end

---@param p0 integer
---@param p1 number
function game._0x68AB1A770D784686(p0, p1) end

---@param p0 integer
---@param p1 malice.Thing
---@return boolean
function game._0x68BFF247DAC48441(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 any
---@return boolean
---@return any ...
function game._0x6A6B0A7AC35D2D29(p0, p1, p2, p3) end

---@param p0 any
---@return any ...
function game._0x6A9862855B3B2CB4(p0) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x6AB115D955C103DB(p0, p1) end

function game._0x6BE770A989A03770() end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x6C86541175C8A400(p0, p1, p2) end

---@param p0 integer|string
---@return boolean
function game._0x6CCA5195C8F61FA8(p0) end

---@param p0 integer
---@param p1 malice.Vec
function game._0x6D028598F91FEBEC(p0, p1) end

---@param p0 integer
---@param p1 malice.Vec
function game._0x6DE1B7DFF88BCCBE(p0, p1) end

---@param p0 boolean
function game._0x6FA839AEDCE7E1F0(p0) end

---@param p0 integer
---@param p1 integer
function game._0x6FB943AA32795E6E(p0, p1) end

---@param p0 integer|string
---@return integer
function game._0x6FD083FFCF8D1155(p0) end

---@param p0 integer
---@param p1 boolean
function game._0x7042B9CCAD69C9EC(p0, p1) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x738CECCD5D3E098C(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
function game._0x74C5D2DAF356C98E(p0, p1, p2) end

---@return boolean
function game._0x760409C0C75079C0() end

---@param p0 integer
---@param p1 number
function game._0x77F2547ADB18F370(p0, p1) end

---@return integer
function game._0x77F6F7E56E58787C() end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 boolean
---@param p3 boolean
---@return boolean
function game._0x78E472443269B83F(p0, p1, p2, p3) end

---@param p0 number
function game._0x78EDA3613BACC1C1(p0) end

function game._0x792FBBF0DA35D0F9() end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return malice.Thing
function game._0x7BD20023EF9828A2(p0, p1, p2) end

---@param p0 integer
---@return integer
function game._0x7BEA0023BBB4007C(p0) end

---@param p0 integer
---@param p1 boolean
function game._0x7C0C547C04BDE545(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 any
---@return boolean
---@return any ...
function game._0x7C8D371B53AD0347(p0, p1, p2, p3) end

---@param p0 number
function game._0x7CFBFA5CE1F132D0(p0) end

---@param p0 integer
---@param p1 number
function game._0x7EB0DE33FDE2E64E(p0, p1) end

---@param p0 integer|string
---@param p1 boolean
function game._0x7EC277E8679C958F(p0, p1) end

---@param p0 integer
---@param p1 number
function game._0x7F915646B0FA53CA(p0, p1) end

---@param p0 integer
---@param p1 boolean
function game._0x7FB384F8DD8F14DF(p0, p1) end

---@return boolean
function game._0x7FDE211BF54D8DD8() end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 malice.Thing
---@param p3 malice.Vec
---@param p4 boolean
---@param p5 boolean
---@param p6 integer
---@param p7 boolean
---@return integer
function game._0x80354D9FD1E3C19F(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 integer|string
---@return boolean
function game._0x80DAB6C990766F75(p0) end

---@param p0 integer
---@param p1 boolean
function game._0x8157FC4FAB4EF884(p0, p1) end

---@return boolean
function game._0x81CF99FFBB51FFFD() end

---@param p0 boolean
---@return boolean
function game._0x822CE9FAF9E9B7DE(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x838FC95D5910AAFA(p0, p1, p2) end

---@param p0 integer
---@param p1 number
function game._0x83F2E001054E1B01(p0, p1) end

---@param p0 integer
---@param p1 boolean
function game._0x8472E3D7B337BF50(p0, p1) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x85D46A373AFC11FC(p0, p1) end

---@param p0 malice.Thing
function game._0x86172DA55B3ACE36(p0) end

---@param p0 integer
---@param p1 integer
function game._0x878AF648126F5AA0(p0, p1) end

---@param p0 integer|string
---@param p1 integer
function game._0x87AEEACD9CD27646(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 number
---@param p3 number
function game._0x8858FA4DABAF01CF(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 boolean
function game._0x8A31B74018B9ED44(p0, p1) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x8A98AA610C184525(p0, p1) end

---@param p0 integer
---@return boolean
function game._0x8BA5CC8DCA89ED52(p0) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x8C7E3B143C915291(p0, p1) end

---@param p0 integer
---@param p1 boolean
function game._0x8D5494F147225499(p0, p1) end

---@param p0 integer
---@return integer
function game._0x8E7E5529D775CC9F(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
---@param p3 boolean
---@return boolean
function game._0x8F65275C99A73674(p0, p1, p2, p3) end

---@return number
function game._0x90E741FD01D39097() end

---@param p0 integer
function game._0x91076E7ED67819C1(p0) end

---@param p0 boolean
---@param p1 integer
function game._0x924B1FEF0B26A913(p0, p1) end

---@param p0 integer
---@return boolean
function game._0x930F936E10AE013E(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0x948B0AEE2B0AB789(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0x96151F28F799DF19(p0, p1) end

---@param p0 integer
---@param p1 number
function game._0x96E1A749575028DD(p0, p1) end

---@param p0 integer
---@param p1 number
function game._0x9716FF6D86EA6F24(p0, p1) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@return any ...
function game._0x985271180EE35A67(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x98DD4F2C716723DD(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0x99F1DCCA3222B48B(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
function game._0x9A558B3E4F762C70(p0, p1, p2) end

---@param p0 boolean
function game._0x9A6A856B3A41D3AB(p0) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x9AFBCFD872BA77EC(p0, p1) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 boolean
function game._0x9BC489587F2FAA6A(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x9CC6DDA5C7E2C82E(p0, p1) end

---@param p0 integer|string
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@param p4 integer
---@param p5 integer
function game._0x9CDD08BFDE9ED873(p0, p1, p2, p3, p4, p5) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x9D082B7562BFD308(p0, p1) end

---@param p0 integer
function game._0x9D6986B2C94D16FD(p0) end

---@param p0 any
---@param p1 integer
---@return integer
---@return any ...
function game._0x9F27CDC3B3F9CCBF(p0, p1) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x9F9B421BBF06A4A4(p0, p1) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0xA04DB08D465E063D(p0, p1) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0xA0FF88CCEB14A8C0(p0, p1) end

function game._0xA124491FF5466661() end

---@param p0 integer
---@return integer
function game._0xA165B007F6008060(p0) end

---@param p0 integer
function game._0xA39FA4DD3F91F338(p0) end

---@param p0 integer
---@return boolean
function game._0xA490FD69BDBE9F54(p0) end

---@return boolean
function game._0xA4C7A256FEF781ED() end

---@param p0 integer
---@param p1 boolean
function game._0xA60F156AFF14261A(p0, p1) end

---@param p0 integer
---@param p1 integer|string
---@param p2 any
---@return boolean
---@return any ...
function game._0xA70D7ED4A603BE28(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0xA879DC766CAD02DF(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
function game._0xA8EB713BC9EADFD5(p0, p1) end

---@param p0 integer
---@param p1 malice.Thing
function game._0xA99AE56F6F8C13AB(p0, p1) end

---@param p0 boolean
function game._0xA9E47CBABF8E33DD(p0) end

---@return integer
function game._0xAA91E3E128F036AA() end

---@return boolean
function game._0xAAA541CDE20D92EE() end

---@param p0 integer
function game._0xABFD1F427D5D3214(p0) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 any
---@return any ...
function game._0xAC416AA38CE5CC87(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
---@param p3 any
---@param p4 integer
---@return integer
---@return any ...
function game._0xAC4EF8F92E5C040C(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 any
---@return any ...
function game._0xAE02983B35A67F71(p0, p1, p2) end

---@param p0 integer
function game._0xAE493F570ABD521B(p0) end

---@param p0 integer
---@param p1 integer
---@return malice.Thing
function game._0xAFEFEECB03608D2A(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0xB0376315DFDECD2D(p0, p1, p2) end

---@param p0 malice.Thing
---@return integer
function game._0xB25C555AF7717B77(p0) end

---@param p0 integer
---@return integer
function game._0xB330F335BBABBCF7(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xB38E458478468B1A(p0, p1) end

function game._0xB448D91A495F1B5F() end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
function game._0xB47AFE1F79A7F3AB(p0, p1, p2) end

---@param p0 integer
---@return boolean
function game._0xB48A4EDED52CC46D(p0) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 malice.Thing
---@param p3 integer
function game._0xB4C04754C63F26C5(p0, p1, p2, p3) end

---@param p0 integer
function game._0xB73A05ABFF4ED420(p0) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 boolean
function game._0xB75562FC1AFDD722(p0, p1, p2) end

---@param p0 integer
function game._0xB7B70316C9EB9659(p0) end

---@param p0 integer
---@param p1 number
function game._0xB916583434FD0762(p0, p1) end

---@param p0 integer
function game._0xB97DFBC724BFCF47(p0) end

---@param p0 boolean
function game._0xB99A6A1A02BBBC84(p0) end

---@param p0 integer
---@param p1 integer
function game._0xB99BA0E3611EFFBB(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0xBA435D08165B8026(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0xBB8624235B4B2E37(p0, p1, p2) end

---@param p0 integer|string
function game._0xBB8CF52675D3F118(p0) end

---@param p0 integer
---@param p1 number
function game._0xBC6DD5B70B37AD93(p0, p1) end

---@param p0 integer
function game._0xBC6E96708F707FD3(p0) end

---@param p0 integer
---@return boolean
function game._0xBEBA30120A24985E(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 any
---@return boolean
---@return any ...
function game._0xBECF73D91A46571D(p0, p1, p2, p3) end

---@param p0 integer
---@return boolean
function game._0xBF3072E0CFFAE89E(p0) end

---@return boolean
function game._0xBFAB5EA7388E1A98() end

---@param p0 integer
---@param p1 number
function game._0xBFECBD7BB26944AA(p0, p1) end

---@param p0 integer
---@param p1 boolean
function game._0xC049EED3DA515380(p0, p1) end

---@param p0 integer
function game._0xC0A47B91D6754971(p0) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0xC0AA44A215CB8933(p0, p1) end

---@param p0 integer
---@param p1 malice.Vec
function game._0xC0BACCE30B51C3D2(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xC1633965659D7DBA(p0, p1) end

---@param p0 integer
---@return integer
function game._0xC1C129DDC33173A2(p0) end

---@param p0 integer
---@param p1 integer
function game._0xC38B72A5450365B5(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0xC4ED6B529523720E(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0xC564DBE7301F124C(p0, p1, p2) end

---@param p0 integer
---@param p1 boolean
function game._0xC62EB7180D2D9B96(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0xC6396759E4A85D45(p0, p1, p2) end

---@param p0 integer
function game._0xC6BE24CDE9C138D4(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
---@param p3 boolean
function game._0xC728BBA9810D5D01(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xC7AE675388554FF1(p0, p1) end

---@param p0 malice.Vec
---@param p1 boolean
---@param p2 number
---@param p3 integer
function game._0xC8CDC967C4EE1412(p0, p1, p2, p3) end

---@return integer
function game._0xC8DE3428BE5FEAE4() end

---@param p0 any
---@param p1 any
---@return any ...
function game._0xCAD84A37FF790367(p0, p1) end

---@param p0 integer
function game._0xCBF2E7041A83E514(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xCC94A82A03884C23(p0, p1) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0xCD925ECB4523357F(p0, p1) end

---@param p0 any
---@param p1 integer
---@param p2 integer
---@return integer
---@return any ...
function game._0xCE0179A02562841D(p0, p1, p2) end

---@param p0 any
---@return any ...
function game._0xCE0D593AE3BF0383(p0) end

---@param p0 integer
---@return boolean
function game._0xCEB79E5C9BB2370A(p0) end

---@param p0 integer
---@param p1 integer|string
function game._0xCFA33217B89C90E4(p0, p1) end

---@param p0 integer
function game._0xD00BBC05BA38C563(p0) end

---@param p0 integer
---@param p1 integer|string
function game._0xD05CADA973CF184D(p0, p1) end

---@return malice.Thing
function game._0xD17899AA468EB30F() end

---@param p0 integer
function game._0xD19125F05C349A7D(p0) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0xD27A4E61E75152D3(p0, p1) end

---@param p0 integer
function game._0xD3A9B7AF2AB611C6(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 any
---@return boolean
---@return any ...
function game._0xD4A05A2A942363DA(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0xD4CB61185D342A33(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0xD4F9C2B334B25C21(p0, p1) end

---@param p0 integer
function game._0xD54B365970D5FA20(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xD552A25ECFC8B5DD(p0, p1) end

---@param p0 integer
function game._0xD5763288B2950DA6(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 number
---@param p3 number
---@param p4 integer
---@param p5 number
function game._0xD5BE0FA996E3E704(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
function game._0xD83F573FD2C90F1C(p0, p1, p2) end

function game._0xD887F29B1E4B71CB() end

---@param p0 malice.Thing
function game._0xD8D8F1CE7E5BC02B(p0) end

---@return boolean
function game._0xD91F18C8268DCF73() end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0xD9EE36D7A7D55161(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0xDA932CAEE92F54FB(p0, p1) end

---@param p0 integer
function game._0xDAAF288E4A0E2383(p0) end

---@param p0 integer
---@return integer
function game._0xDAE6089FC1D93D22(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xDB92BB9C153F1B6B(p0, p1) end

---@param p0 boolean
function game._0xDBAEABF8D0727603(p0) end

---@param p0 integer
---@return number
function game._0xDBC5FD94E329B1B7(p0) end

---@param p0 integer
---@param p1 number
function game._0xDCB62106D19F9F6E(p0, p1) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0xDE0658B8A0336CC0(p0, p1) end

---@param p0 boolean
---@param p1 boolean
function game._0xDE8BEF85898FC871(p0, p1) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0xDEDAFF13C9A5FF1F(p0, p1) end

---@param p0 integer|string
function game._0xDF53BC95D788C9F5(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0xE039897F40DCC014(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
function game._0xE0550C30FFE276C6(p0, p1, p2) end

---@param p0 malice.Vec
---@param p1 boolean
---@return boolean
function game._0xE05F82BA56E21D23(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
function game._0xE0D1FF3D2AB4AA5C(p0, p1, p2) end

---@param p0 integer
function game._0xE269CCAD7058F5EE(p0) end

---@param p0 any
---@return any ...
function game._0xE41ABC868C0EEA17(p0) end

---@param p0 integer
---@param p1 integer
function game._0xE511D254B392363D(p0, p1) end

---@param p0 boolean
function game._0xE51744387071BD00(p0) end

---@param p0 integer
function game._0xE5D63792B56C6889(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xE62D59D72E80E65E(p0, p1) end

---@param p0 integer
---@param p1 boolean
function game._0xE63049942B4F0B55(p0, p1) end

function game._0xE682DACD61620579() end

---@param p0 integer
---@param p1 boolean
---@return integer
function game._0xE6A54FA37EBEEFF1(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0xE7AB508CEB716DB9(p0, p1) end

---@param p0 any
---@param p1 integer
---@return any ...
function game._0xE7F3E8D743D569FC(p0, p1) end

---@param p0 integer
function game._0xE8BB5A4A12A329E1(p0) end

---@return boolean
function game._0xE8EB16D7A1645CA2() end

---@param p0 integer
---@param p1 boolean
function game._0xE998671F8936516F(p0, p1) end

---@param p0 integer
---@return integer
function game._0xEA6D2F94BF0EA4A4(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xEA6D46237CA963C7(p0, p1) end

function game._0xEB7F0F5F5731E5B8() end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 any
---@return boolean
---@return any ...
function game._0xEDA1A08A5A88D791(p0, p1, p2, p3) end

---@param p0 integer
function game._0xEDDAD55304277265(p0) end

---@param p0 integer
function game._0xEE166C178BAE6C3F(p0) end

---@param p0 integer
function game._0xEE180F2C60D99935(p0) end

---@param p0 integer
---@param p1 integer
function game._0xEE600F22A0657B1F(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0xEE97F74570FB187B(p0, p1) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@return any ...
function game._0xEEDC4C8A4BC07989(p0, p1, p2) end

---@param p0 integer
---@return number
function game._0xEF7E0783BE5A240B(p0) end

---@param p0 integer
---@param p1 number
function game._0xF01696A418381024(p0, p1) end

---@param p0 integer
---@param p1 integer|string
function game._0xF0A78BF97A818BD1(p0, p1) end

---@return boolean
function game._0xF1249BCCAA424A1E() end

---@param p0 integer
---@return malice.Thing
function game._0xF2713A2FA9ED06EC(p0) end

---@param p0 integer
---@return integer
function game._0xF29380B47E3A6801(p0) end

---@return integer
function game._0xF3C87E2F9F2FF6B1() end

---@return boolean
function game._0xF43518F1377A2AB1() end

---@param p0 integer|string
function game._0xF4450B5400C2BB2D(p0) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0xF48DDC9DEA4ABEAA(p0, p1) end

---@param p0 integer
function game._0xF4E59044312A85F6(p0) end

---@param p0 any
---@param p1 integer
---@param p2 any
---@param p3 integer
---@return integer
---@return any ...
function game._0xF5232E6708E87849(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
function game._0xF5D69687CA910266(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
function game._0xF634C00BC3BB6355(p0, p1) end

---@param p0 integer
---@param p1 boolean
function game._0xF646A4510EBC893F(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 any
---@return any ...
function game._0xF6D6BFE6D03EA251(p0, p1, p2) end

---@param p0 malice.Thing
function game._0xF707E2C0E9A5A84B(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xF7EA3C00D74A1F86(p0) end

---@param p0 integer
---@param p1 number
---@param p2 number
function game._0xF876C0378780331F(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xF9576EEE796A546A(p0, p1) end

---@param p0 integer|string
function game._0xFA3EA7E79BDE845D(p0) end

---@param p0 malice.Thing
---@param p1 number
function game._0xFB6FD02E5B5417ED(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xFB7F68BFFB948678(p0) end

---@param p0 integer
---@param p1 integer
function game._0xFB9613A8A15AECAF(p0, p1) end

---@return boolean
function game._0xFC9DAA97C5BAA3B1() end

---@param p0 integer
---@return number
function game._0xFCF65A8A1F781AF0(p0) end

---@param p0 integer
---@param p1 boolean
function game._0xFD87F42BFDE69021(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@param p4 integer
---@param p5 number
function game._0xFF04DAC2F12D72B5(p0, p1, p2, p3, p4, p5) end

---@param p0 any
---@param p1 integer
---@return any ...
function game._0xFFE8FBF09FF2555D(p0, p1) end

---@param p0 integer
---@param p1 number
function game._0xFFF1E79D2F051FFC(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._DISABLE_PLAYER_INTERACTIVE_FOCUS_PRESET(p0, p1) end

---@param p0 integer|string
---@param p1 integer
---@param p2 integer|string
---@return integer
function game._GET_CONSTRUCTED_DISCOVERED_CHARACTER_NAME(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 integer|string
---@return boolean
function game._GET_HAS_PLAYER_DISCOVERED_CHARACTER_NAME_SP(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._GET_PLAYER_FREE_AIM_CLOSEST_ENTITY(p0, p1) end

---@param p0 integer
---@return boolean
function game._IS_PLAYER_FREE_FOCUSING(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._MODIFY_INFINITE_TRAIL_VISION(p0, p1, p2) end

---@param p0 integer
---@param p1 integer|string
---@param p2 integer
---@param p3 boolean
function game._MODIFY_PLAYER_UI_PROMPT(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 integer|string
---@param p3 integer
---@param p4 boolean
function game._MODIFY_PLAYER_UI_PROMPT_FOR_PED(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 number
function game._SET_AI_PLAYER_DEFENSE_MODIFIER_AGAINST_AI(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._SET_DISABLE_PLAYER_WANTED_LEVEL(p0, p1) end

---@param p0 integer
function game._SET_MAX_WANTED_LEVEL_2(p0) end

---@param p0 integer
---@param p1 boolean
function game._SET_PLAYER_CAN_PICKUP_HAT(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer|string
function game._SET_PLAYER_DEAD_EYE_AURA_BY_HASH(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 number
function game._SET_PLAYER_DEFENSE_TYPE_MODIFIER(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 integer|string
---@param p3 boolean
---@param p4 boolean
function game._SET_PLAYER_HAS_DISCOVERED_CHARACTER_NAME_SP(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 number
function game._SET_PLAYER_LOCAL_ACCURACY_FLOOR_MODIFIER(p0, p1) end

---@param p0 integer
---@param p1 boolean
function game._SET_SHOW_INFO_CARD(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
function game._SET_SPECIAL_ABILITY_TYPE(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
function game._SPECIAL_ABILITY_SET_ACTIVATE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._SPECIAL_ABILITY_SET_DISABLED(p0, p1, p2) end
