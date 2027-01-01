---@meta
-- _UNNAMED: functions of the game.  Names and types: GTA VI NativeDB of ScriptHook VI, https://github.com/modpapi/scripthook-vi,
-- CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); changed: written for Lua editors.

---@class malice.Game
local game = {}

---@param p0 number
function game.SET_CINEMATIC_CAM_SHAKE_AMPLITUDE(p0) end

---@param p0 boolean
function game.SET_NIGHTVISION(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game.VI_ADD_VEHICLE_PART(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 integer
---@param p3 boolean
---@return boolean
---@return any ...
function game.VI_APPLY_ITEM_TO_PED(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 boolean
---@param p3 boolean
---@param p4 boolean
---@return boolean
function game.VI_CHANGE_PLAYER_PED(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game.VI_COPY_PED_OUTFIT_TO_COLLECTION(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@param p4 integer
---@return boolean
function game.VI_DOES_SHOP_OFFER_ITEM(p0, p1, p2, p3, p4) end

---@param p0 integer|string
---@param p1 integer
---@return integer
function game.VI_GET_CHARACTER_ATTRIBUTE_BASE_RANK(p0, p1) end

---@param p0 integer
---@return integer
function game.VI_GET_CHARACTER_ID_FROM_RECORD_HASH(p0) end

---@param p0 integer
---@return integer
function game.VI_GET_DOOR_ID_FROM_NAME_HASH(p0) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game.VI_GRANT_AWARD_TO_INVENTORY(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game.VI_IS_AWARD_GIVEN_TO_INVENTORY(p0, p1) end

---@param p0 any
---@param p1 integer
---@return boolean
---@return any ...
function game.VI_IS_OUTFIT_LOOK_LOADED(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game.VI_REMOVE_VEHICLE_PART(p0, p1) end

---@param p0 integer
---@param p1 integer
function game.VI_SET_BLIP_LABEL(p0, p1) end

---@return boolean
function game.VI_START_FREE_ROAM_AUTOSAVE() end

function game._0x0027EED4D15D9B32() end

---@param p0 integer|string
function game._0x002A59EEA87021CF(p0) end

---@param p0 integer
---@return malice.Thing
function game._0x004F03956E95666E(p0) end

---@return integer
function game._0x0067EE82A39D21CF() end

---@param p0 integer|string
---@param p1 integer|string
---@return boolean
function game._0x00C44276B5567FED(p0, p1) end

---@param p0 malice.Thing
function game._0x00D2F92BE706DCA6(p0) end

---@param p0 malice.Thing
---@return integer
function game._0x00D31BCE46639701(p0) end

---@param p0 any
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 any
---@param p6 integer
---@return any ...
function game._0x00E281C3F67257A4(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x015459341C6A1F83(p0, p1) end

---@param p0 any
---@return any ...
function game._0x01668BE528FB3042(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x017A5FD5D6677F0C(p0, p1) end

---@param p0 any
---@return boolean
---@return any ...
function game._0x018EAFFAA2C501E5(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x01905CE10F8F2159(p0, p1) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0x01E80CB455F4D57A(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
function game._0x01FA1D628C520E9D(p0, p1, p2) end

---@param p0 integer
---@param p1 integer|string
function game._0x021990947F4E56D6(p0, p1) end

---@param p0 integer
function game._0x023176B41DE41F5D(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x024B350665F335D4(p0) end

---@param p0 malice.Thing
function game._0x0261F9CB4CC307DC(p0) end

---@param p0 integer|string
---@param p1 malice.Thing
---@param p2 malice.Thing
---@param p3 malice.Thing
---@return integer
function game._0x0278580BE56C28AC(p0, p1, p2, p3) end

---@param p0 any
---@return any ...
function game._0x029900C58121D059(p0) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x02A538AE86A73FC5(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
---@return malice.Thing
function game._0x02ABA24F57D5672D(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0x02F2A0E141F18198(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 any
---@param p3 boolean
---@param p4 boolean
---@return integer
---@return any ...
function game._0x03029916C19AE4B1(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@return boolean
---@return any ...
function game._0x0307BB72CAD44418(p0, p1, p2) end

---@param p0 any
---@return integer
---@return any ...
function game._0x030D885829952274(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@param p3 boolean
---@param p4 boolean
---@param p5 boolean
---@return integer
function game._0x030E16E5AB6D70F9(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
function game._0x031736BF9126F80D(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 any
---@return boolean
---@return any ...
function game._0x0328E842CB0780BF(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x0333B71EC5ECD7C7(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 any
---@return integer
---@return any ...
function game._0x034AA91DFBAF133D(p0, p1, p2) end

---@param p0 malice.Vec
---@param p1 boolean
---@param p2 integer|string
---@param p3 integer
---@return boolean
function game._0x038E89DC55611D55(p0, p1, p2, p3) end

---@param p0 boolean
function game._0x03E1D92B25423A35(p0) end

---@param p0 integer|string
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x03E9775F2B4218A4(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game._0x03F6C255F1B3A65F(p0) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0x040A2DCCD0A3E2E6(p0, p1) end

---@param p0 integer
---@param p1 integer|string
---@param p2 integer
---@param p3 integer
---@param p4 integer
---@param p5 integer
---@param p6 integer
function game._0x041DB127F268CA75(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 integer|string
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x046647A0E676706E(p0, p1, p2) end

---@param p0 integer
---@return integer
function game._0x04B1499DB603A82E(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 any
---@return boolean
---@return any ...
function game._0x04B2C374EA2D9616(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 any
---@return boolean
---@return any ...
function game._0x04D5B3652DDC5779(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 boolean
---@return boolean
function game._0x051A91985E653B3A(p0, p1) end

---@param p0 integer
function game._0x052867662CC3A791(p0) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@return boolean
---@return any ...
function game._0x053DFCF9204C3328(p0, p1, p2) end

---@param p0 integer
---@return integer
function game._0x0556C8FC52328DC2(p0) end

---@param p0 integer|string
---@param p1 integer|string
---@return boolean
function game._0x0570E526EFE38435(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 integer
---@return number
function game._0x0576C0D444F18393(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x05A39E4AC2EB3F37(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x05ACF97CB2FF90DC(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return integer
function game._0x05DB53CE80F94EE6(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0x05EEB529A39B2789(p0, p1) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x05F23D92E3E4FE8D(p0, p1) end

---@param p0 malice.Thing
---@return malice.Thing
function game._0x060CE1CFB5EC3AE0(p0) end

---@param p0 integer|string
---@return boolean
function game._0x0621945AFE1CE937(p0) end

---@param p0 any
---@param p1 integer
---@return any ...
function game._0x06553FFF8EA70F66(p0, p1) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 any
---@return malice.Thing
---@return any ...
function game._0x0655B748BDA840CC(p0, p1, p2, p3, p4) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 any
---@param p3 integer
---@param p4 malice.Thing
---@return malice.Thing
---@return any ...
function game._0x067936C0C47A72C9(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0x0679B1B4C9972BAE(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0x067B9E561DF371FB(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x067CE418333A1B8A(p0, p1) end

---@param p0 any
---@param p1 any
---@return any ...
function game._0x0681EF3CF8D7BDD6(p0, p1) end

---@param p0 boolean
function game._0x06AE570AB66D82EB(p0) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 integer
---@return any ...
function game._0x06CF752F2E7B4B9C(p0, p1, p2) end

function game._0x06E9466BDBC31217() end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x06F21BD7CCDA4770(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0x06FB542BB1BCCDC7(p0, p1) end

---@param p0 integer
function game._0x072D43FA5D8F67C2(p0) end

---@param p0 integer
---@param p1 any
---@param p2 any
---@return any ...
function game._0x074EB246A5DC4D0B(p0, p1, p2) end

---@return integer
function game._0x077C944C9453210E() end

---@param p0 integer
---@param p1 boolean
function game._0x077EC09603F21411(p0, p1) end

---@param p0 boolean
function game._0x07ADF76021B07857(p0) end

---@param p0 integer
---@return integer
function game._0x07AE058BDDD392EC(p0) end

---@param p0 malice.Thing
function game._0x07B8F9CD43E93C89(p0) end

---@param p0 malice.Thing
function game._0x07D64BA4BED55C55(p0) end

---@param p0 integer
---@return integer
function game._0x07DF407B3A0722FF(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x07E9C92EEC14D8A4(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return integer
---@return any ...
function game._0x07F708582FFBA237(p0, p1, p2) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 integer
---@return boolean
function game._0x07F7AC553636FE1F(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0x080ED752EDC9FB6E(p0, p1) end

---@param p0 integer
---@param p1 boolean
function game._0x080FFE81EDA3499E(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0x083361F73537FD2C(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x084EA65F90B3C606(p0, p1, p2) end

---@param p0 malice.Thing
function game._0x08584BD1E6D5028F(p0) end

---@param p0 boolean
function game._0x0888FECCDB7E6084(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x08A5D54B45F63C56(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
---@return integer
function game._0x08B4C7DCDAD55422(p0, p1) end

---@param p0 any
---@param p1 number
---@return any ...
function game._0x08E7C6BC9F842D48(p0, p1) end

---@param p0 number
function game._0x08FF8E6019BAF963(p0) end

---@param p0 integer
---@return integer
function game._0x0915253D05EC4541(p0) end

---@param p0 integer|string
---@return integer
function game._0x091F78A6E0F81670(p0) end

function game._0x093061ED44F74207() end

---@param p0 integer
---@param p1 integer
---@return malice.Thing
function game._0x094D350D658FC9FF(p0, p1) end

---@param p0 integer
function game._0x096670BC462BAF50(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return integer
function game._0x0966BC4A9F574FC6(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x097C22FBD51D88D4(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0x0982690E6B551B14(p0, p1) end

function game._0x098B4FCD5AC5BBC7() end

---@param p0 malice.Vec
---@param p1 number
---@param p2 integer
---@param p3 any
---@return boolean
---@return any ...
function game._0x099EECD180E7F9E9(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
function game._0x09E3FC0CC35714E5(p0, p1) end

---@param p0 boolean
function game._0x0A0B3C3BB7F62F27(p0) end

---@param p0 malice.Thing
---@return integer
function game._0x0A39FD3BB0CC7794(p0) end

---@param p0 malice.Thing
---@return number
function game._0x0A701377E82B5CF3(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x0A928622DD3031B6(p0, p1) end

---@return integer
function game._0x0AA0D35B0AD89469() end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x0AAC99DD4E228B5E(p0, p1) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 boolean
---@param p3 boolean
---@param p4 boolean
---@return boolean
function game._0x0AB768C90340657C(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 boolean
---@return malice.Vec
function game._0x0AD17D3FEACC4526(p0, p1) end

---@param p0 integer
---@param p1 number
function game._0x0AD4C346F4CD486B(p0, p1) end

---@param p0 integer
---@return boolean
function game._0x0AEFBBF666EBA88C(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
---@return boolean
function game._0x0B4FE790A3F92FF0(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 any
---@param p4 malice.Thing
---@return boolean
---@return any ...
function game._0x0B88DA9E042A8057(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 boolean
function game._0x0B980F3A6C922340(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 any
---@return boolean
---@return any ...
function game._0x0BA017E7BE1AA375(p0, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@return boolean
function game._0x0BA06E2224DE73DF(p0, p1) end

---@return integer
function game._0x0BB20F74B5A25613() end

---@param p0 boolean
function game._0x0BB4E5BDAF5B995F(p0) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x0BBFCA70F8D303A0(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@return boolean
function game._0x0BD67FB8D7739376(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@return boolean
function game._0x0BE9ACFC940DE496(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 integer
function game._0x0C193C41D7E53FD3(p0, p1, p2) end

---@param p0 integer
---@return number
function game._0x0C1B0CE52D9F9DE1(p0) end

---@param p0 integer|string
---@return malice.Thing
function game._0x0C201D841C5F1050(p0) end

---@param p0 number
function game._0x0C32ECC43A566964(p0) end

---@param p0 integer
---@param p1 boolean
function game._0x0C684A9E1350568E(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x0C76704333786CA0(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@return boolean
function game._0x0C9944B00BBAAA5B(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
---@return malice.Thing
function game._0x0CA73D1CBCB7EB67(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x0CB72C05680C2188(p0) end

---@param p0 integer
---@param p1 any
---@param p2 any
---@return boolean
---@return any ...
function game._0x0CD6A57D5C8BD79E(p0, p1, p2) end

---@param p0 integer
---@return integer
function game._0x0CDE8ACB5D22736D(p0) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x0CF51CD7FE7BFD8A(p0, p1) end

---@param p0 integer
---@param p1 any
---@param p2 boolean
---@return boolean
---@return any ...
function game._0x0D1C6CB33404B6AE(p0, p1, p2) end

---@param p0 integer
---@param p1 malice.Thing
---@return boolean
function game._0x0D225FE03F489D7F(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 any
---@param p3 integer
---@return any ...
function game._0x0D26F145E9363803(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x0D3B02C0A1B2C9A8(p0, p1) end

---@param p0 any
---@param p1 integer
---@return any ...
function game._0x0D3F1ADC72DBF7CB(p0, p1) end

---@param p0 any
---@return boolean
---@return any ...
function game._0x0D47F8294BEF4CB2(p0) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@return integer
---@return any ...
function game._0x0DD97259FFBCB442(p0, p1, p2) end

---@param p0 integer
function game._0x0DFE70EE03F21411(p0) end

---@param p0 integer
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 malice.Thing
---@return integer
---@return any ...
function game._0x0DFE90FD03F21411(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x0E0890576740DC77(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 any
---@param p3 any
---@return any ...
function game._0x0E0FD900737C79F8(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 boolean
---@return number
function game._0x0E2EAF351DD42328(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x0E31A388B1913533(p0, p1) end

---@param p0 any
---@param p1 any
---@param p2 integer
---@return any ...
function game._0x0E65466DBDACA6B2(p0, p1, p2) end

function game._0x0E67C0FE03F21411() end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 any
---@param p3 malice.Vec
---@return any ...
function game._0x0E6ECF1C245613A7(p0, p1, p2, p3) end

---@param p0 boolean
---@param p1 boolean
function game._0x0EC0B5A6047BD465(p0, p1) end

---@param p0 any
---@return integer
---@return any ...
function game._0x0ED48AFE8A2DE9E3(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x0EDAF24C4F42011D(p0) end

---@param p0 integer|string
---@param p1 integer
---@param p2 boolean
---@return integer
function game._0x0EECA5B3CCE76195(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x0F03683D848CC760(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
---@return number
function game._0x0F04157E0D2A0329(p0, p1, p2) end

---@param p0 malice.Thing
---@return integer
function game._0x0F6BB7512E461A16(p0) end

---@param p0 integer
---@return integer
function game._0x0F6ED769F4BE5742(p0) end

---@param p0 integer|string
---@param p1 integer|string
function game._0x0F729B8EE9DD1766(p0, p1) end

---@param p0 integer
---@return integer
function game._0x0F7C0675598327EC(p0) end

---@param p0 any
---@param p1 integer
---@return any ...
function game._0x0F8F552D681885A3(p0, p1) end

---@param p0 malice.Thing
function game._0x0FD5071A3B9FCF98(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return boolean
function game._0x0FE70805F79483CA(p0, p1, p2) end

---@param p0 integer|string
function game._0x0FEAC5B8054E4D49(p0) end

---@param p0 boolean
function game._0x0FEB1DD85C7F7C88(p0) end

function game._0x0FFFA09603F21411() end

---@param p0 number
function game._0x0FFFC09603F21411(p0) end

---@param p0 malice.Thing
function game._0x0FFFD09603F21411(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return integer
---@return any ...
function game._0x100615D94FDC6AED(p0, p1) end

---@param p0 malice.Vec
---@param p1 number
function game._0x100DBD1AE690A29E(p0, p1) end

---@param p0 integer|string
---@param p1 integer
---@return integer
function game._0x101DC030D715D333(p0, p1) end

---@param p0 integer
---@return integer
function game._0x102D596C28D54642(p0) end

---@param p0 any
---@param p1 any
---@param p2 integer
---@param p3 any
---@return any ...
function game._0x10440F8E0FE74B32(p0, p1, p2, p3) end

---@param p0 integer
function game._0x10487757FAA18802(p0) end

function game._0x105C32C8D8DF39C0() end

---@param p0 any
---@return any ...
function game._0x10793BF8FF8B4B75(p0) end

---@param p0 integer
function game._0x107BB423DDF436EA(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x10808EA2BD9E11FA(p0, p1) end

---@param p0 malice.Thing
function game._0x108DEA55A83574A6(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 number
function game._0x109B805CBD34042B(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 boolean
---@param p4 boolean
---@param p5 boolean
---@param p6 boolean
---@return integer
function game._0x10C356DB91BC37FE(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 integer|string
---@param p1 integer|string
---@param p2 integer
---@return boolean
function game._0x10EBE15121CAB32A(p0, p1, p2) end

---@param p0 integer|string
function game._0x110A18B434463D0D(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x11246020E3745561(p0, p1) end

---@return integer
function game._0x11368BCD95E31E73() end

function game._0x11529EB50F2ABA3E() end

---@param p0 malice.Thing
---@return boolean
function game._0x115D54F1C14FDA93(p0) end

---@param p0 integer
---@return malice.Thing
function game._0x11B15EEA1371A386(p0) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x11C13DD5C42EF056(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x11ECF43F24F334C0(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 integer
---@param p3 integer
---@return any ...
function game._0x11F70E936A5BD8C4(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 integer
---@return any ...
function game._0x1201450B0E4B25BA(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@return boolean
function game._0x12066AC5987D965F(p0, p1, p2) end

---@param p0 malice.Thing
function game._0x1220024A2C5E21A7(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x12200912444685B0(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x1232269F0A2039BD(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return number
function game._0x127FAA37E18754BC(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 integer
function game._0x128FB78EEF05D67F(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@return boolean
function game._0x12AA8DACC19C47DC(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return integer
---@return any ...
function game._0x12BD107A5DF6EB7D(p0, p1) end

---@param p0 integer
---@return integer
function game._0x12BE9A65F39CEAC2(p0) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 boolean
---@param p3 boolean
---@param p4 integer
---@return boolean
function game._0x12E3B40F13CFCC30(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 number
---@param p3 integer
---@param p4 boolean
---@param p5 boolean
---@param p6 integer
function game._0x12F6388599A76A09(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x13066B13F0A0EA11(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game._0x13271B19192BEE83(p0, p1) end

---@param p0 integer
---@return integer
function game._0x13280013DA93A704(p0) end

---@param p0 integer
---@param p1 any
---@param p2 any
---@return any ...
function game._0x132937CB80C520A3(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._0x134DBE063DED7CF7(p0, p1) end

---@param p0 any
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 any
---@param p6 malice.Vec
---@return any ...
function game._0x1371DE4D38730410(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@param p3 boolean
---@param p4 boolean
---@param p5 boolean
---@return integer
function game._0x13862361F7FDA81F(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 boolean
---@return malice.Thing
function game._0x13B739484ECAD9A9(p0, p1) end

---@param p0 integer
---@return boolean
function game._0x13EDF6655820CE6F(p0) end

---@param p0 integer
---@param p1 boolean
function game._0x1447D878C2BBC92C(p0, p1) end

---@param p0 any
---@return integer
---@return any ...
function game._0x144D456E691F7AD6(p0) end

---@param p0 integer|string
---@param p1 integer|string
---@param p2 integer
---@return boolean
function game._0x146B1CD1E0D9C3C3(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x1484A0E459DAA87E(p0, p1) end

---@param p0 integer|string
---@param p1 integer
---@return malice.Thing
function game._0x14854FAF0156CE5F(p0, p1) end

---@param p0 any
---@param p1 integer
---@return any ...
function game._0x14C14198DE653C4E(p0, p1) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x14CD904C595AE9FD(p0, p1) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0x14CF9C31606769B5(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x14D76F7A8AFEFF04(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game._0x14DE7FE35905C6C5(p0, p1) end

---@param p0 any
---@param p1 integer
---@return any ...
function game._0x14EE85DCABFB012E(p0, p1) end

---@return integer
function game._0x15235934F23A5F99() end

---@param p0 malice.Thing
---@param p1 integer
---@return malice.Thing
function game._0x1526D90058E77B0B(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 any
---@param p6 any
---@param p7 any
---@return any ...
function game._0x15A392F3BE10012F(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
---@param p3 boolean
---@param p4 boolean
---@param p5 number
function game._0x15BCF836160842C5(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 malice.Thing
---@param p3 boolean
---@return boolean
function game._0x15FA506FF1BA23FF(p0, p1, p2, p3) end

function game._0x160F24D0D535E0F7() end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@param p4 integer
function game._0x161F03958F48C2E0(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game._0x165C0B56704F11C7(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0x16622DEA083F0D14(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@return integer
function game._0x16960EE3286DA07D(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return malice.Thing
function game._0x169B4BAFDAB4FDBE(p0, p1) end

---@param p0 any
---@return boolean
---@return any ...
function game._0x16B21D1D1304863F(p0) end

---@param p0 malice.Thing
function game._0x16CFD25ABCDDB94E(p0) end

---@return boolean
function game._0x16D2DC408C14D10D() end

---@param p0 integer
---@param p1 boolean
function game._0x16D61BD21189FA24(p0, p1) end

---@param p0 integer
---@return boolean
function game._0x16DF3E8BC4D96160(p0) end

---@return boolean
function game._0x16EB5DC7B31C08F6() end

---@param p0 integer
---@param p1 integer
function game._0x16F835B4613DC2DA(p0, p1) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x1709ABE3666B28F6(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@return malice.Thing
function game._0x1717D2008BA47666(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
function game._0x1739EA0648CE27FD(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x1747ECB9021335F9(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0x1790CCB4DF2EC0CF(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@param p2 malice.Thing
---@param p3 any
---@param p4 integer
---@param p5 any
---@param p6 integer
---@param p7 boolean
---@param p8 boolean
---@param p9 malice.Thing
---@param p10 integer
---@return any ...
function game._0x17B3E5EBDB922FB6(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10) end

---@param p0 malice.Thing
---@return boolean
function game._0x17BBFE4ACBF7D4FB(p0) end

---@param p0 boolean
function game._0x17C0A88F751A05B8(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@param p4 malice.Thing
function game._0x17CA47EA4F65C03E(p0, p1, p2, p3, p4) end

---@param p0 any
---@return boolean
---@return any ...
function game._0x17DD3CABB194332B(p0) end

---@param p0 integer
---@param p1 malice.Thing
---@return boolean
function game._0x17E941E849DD4541(p0, p1) end

---@param p0 boolean
function game._0x17F3890A33BB0E1C(p0) end

---@param p0 integer
---@return integer
function game._0x17FA81CF6B917402(p0) end

function game._0x1801667A89FC9FD1() end

---@return integer
function game._0x181FBBDEB92ED425() end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0x184592ADA7D46AFB(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0x185C7A594EA92E29(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@param p3 integer
---@return boolean
---@return any ...
function game._0x1883A66F05E02502(p0, p1, p2, p3) end

---@param p0 integer
function game._0x188CF7D85F250922(p0) end

---@return boolean
function game._0x189AD3A2FDAB671C() end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 any
---@return integer
---@return any ...
function game._0x18BF4B8DCC2DA693(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0x18C604751D80CE34(p0, p1, p2) end

---@param p0 integer
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 malice.Thing
function game._0x18CF65CAE4C1D544(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
function game._0x18DF83E9A16B15F6(p0) end

---@param p0 any
---@return integer
---@return any ...
function game._0x18E48FD30685E9FA(p0) end

---@param p0 integer
function game._0x18E5C2204FFA7A1F(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 number
function game._0x18F2B7D8F3B285A6(p0, p1, p2) end

---@param p0 integer|string
---@param p1 boolean
---@return integer
function game._0x191BF9A5317725A0(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x192B8E7233431AB2(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x19438C0E76A3F5C0(p0, p1) end

---@param p0 integer|string
---@param p1 integer
---@param p2 integer
---@return boolean
function game._0x1970F7D08DCC69EC(p0, p1, p2) end

---@return integer
function game._0x199A58B6202B1C44() end

---@param p0 malice.Vec
---@param p1 number
---@param p2 integer
---@return integer
function game._0x19AE747E17A5C889(p0, p1, p2) end

---@param p0 integer
---@return integer
function game._0x19C74A0B460288D6(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0x19D25903B1E4B747(p0, p1) end

---@param p0 integer
function game._0x19DE3EEC8CAE3A6A(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0x1A15286F2D390FFA(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x1A222320871FDED3(p0) end

---@param p0 any
---@return number
---@return any ...
function game._0x1A2EA62463046E17(p0) end

---@param p0 any
---@param p1 malice.Thing
---@param p2 malice.Vec
---@param p3 number
---@param p4 integer
---@param p5 boolean
---@param p6 boolean
---@param p7 any
---@return boolean
---@return any ...
function game._0x1A48DC6DBBEB4543(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x1A527EDDB4568D2F(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0x1A5345CF00FBC741(p0, p1) end

---@param p0 boolean
function game._0x1AA4540B8F029320(p0) end

function game._0x1AA6FC204BED798C() end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0x1AAAD5644BD46B02(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0x1AAE56AB524CF015(p0, p1) end

---@param p0 integer
---@param p1 boolean
function game._0x1ACBD22F4F52F0C1(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
function game._0x1AD3930C68CFA872(p0, p1, p2) end

---@param p0 any
---@param p1 malice.Thing
---@param p2 malice.Thing
---@return integer
---@return any ...
function game._0x1AF16A33F5E8CA9A(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 malice.Thing
---@param p3 any
---@return integer
---@return any ...
function game._0x1B177E3B8759EB29(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 boolean
---@return integer
function game._0x1B308158B82E9C5D(p0, p1) end

---@param p0 integer
---@param p1 boolean
function game._0x1B6671E00CA94D27(p0, p1) end

---@param p0 integer
---@return number
function game._0x1B7E4CAC5E23FB0F(p0) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 number
---@param p3 number
function game._0x1B9C1D158B720C17(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x1BA1123A4512B84D(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return number
function game._0x1BBAD5B14554E7F0(p0, p1) end

---@param p0 integer
---@return boolean
function game._0x1BBEF7CF5A536B85(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x1C176B256983924E(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return boolean
function game._0x1C1C58030AAA1665(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
function game._0x1C20467F01ED5D89(p0, p1, p2) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 integer|string
---@param p3 any
---@param p4 any
---@param p5 boolean
---@param p6 malice.Vec
---@param p7 malice.Thing
---@param p8 integer
---@param p9 number
---@param p10 malice.Vec
---@return any ...
function game._0x1C4C804DE367770C(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10) end

---@param p0 malice.Vec
function game._0x1C8DAE92414C774E(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 boolean
---@return integer
function game._0x1C97BB4B57671734(p0, p1, p2, p3) end

function game._0x1CBAF3CD83359F0E() end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x1CBF7518D855D957(p0, p1, p2) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 integer
---@param p3 integer
---@param p4 integer
---@param p5 integer
---@param p6 any
---@return boolean
---@return any ...
function game._0x1D08D64CD52A2376(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0x1D4245553D40C914(p0, p1) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 integer
---@param p3 malice.Vec
---@param p4 malice.Thing
---@param p5 integer
function game._0x1D5E427E8092F3F2(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
---@return boolean
function game._0x1D6795A831C2BBC8(p0, p1, p2) end

---@param p0 integer
---@return integer
function game._0x1D700EA3D8997483(p0) end

---@param p0 integer
---@param p1 number
---@param p2 number
---@param p3 number
---@return number
function game._0x1D77FD96640D7676(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@return boolean
function game._0x1D786AA96BCE2FAF(p0) end

---@param p0 integer
---@param p1 integer
function game._0x1D82BA756DD3D2ED(p0, p1) end

---@param p0 integer
---@return integer
function game._0x1D8CEC47A52B0F48(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x1D91856CFCC36D71(p0) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 any
---@param p3 any
---@return any ...
function game._0x1D9249664F42B3DC(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0x1DAF9AF03C1C9880(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
function game._0x1DB5772CAD83C547(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x1DBE99FD7A931702(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return integer
function game._0x1DC671CA5DD91A31(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@param p4 integer
---@param p5 integer
---@param p6 number
---@param p7 boolean
---@param p8 number
---@param p9 boolean
---@param p10 integer
---@param p11 number
---@param p12 number
---@param p13 malice.Thing
---@param p14 any
---@param p15 number
---@param p16 number
---@param p17 boolean
---@param p18 number
---@param p19 number
---@param p20 integer
---@return any ...
function game._0x1DDE51CFFBE2E856(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x1DE2344762D1AE35(p0, p1) end

---@param p0 any
---@param p1 integer
---@return any ...
function game._0x1DE879FD25AF2169(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return integer
function game._0x1E2C169EA3892D5A(p0, p1) end

---@param p0 boolean
function game._0x1E41D470FA1C2965(p0) end

---@param p0 integer
---@param p1 malice.Thing
function game._0x1E4CF9F600CCF782(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 integer
---@param p3 integer
---@return integer
function game._0x1E5C6769E414BD3C(p0, p1, p2, p3) end

---@param p0 integer|string
---@param p1 malice.Thing
function game._0x1E5CB67576A79F57(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x1EACA8EBBB21066A(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0x1EBA27D032078FA0(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer|string
function game._0x1EEE791FC7DFAD5E(p0, p1, p2) end

---@param p0 malice.Thing
function game._0x1EF22F2F686C14C4(p0) end

---@param p0 malice.Thing
function game._0x1F0EAFD4F24BE2A6(p0) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x1F246A04BDDA99AE(p0, p1) end

---@param p0 integer
function game._0x1F33DC2C833FD48B(p0) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 integer|string
---@param p3 any
---@param p4 any
---@param p5 malice.Vec
---@param p6 malice.Thing
---@param p7 integer
---@param p8 number
---@return any ...
function game._0x1F402CF6851761F3(p0, p1, p2, p3, p4, p5, p6, p7, p8) end

---@return boolean
function game._0x1F6B8D1CC1523151() end

---@param p0 integer
---@return boolean
function game._0x1F7F71FFDCAB856A(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x1FC35DBBC3E4B1EF(p0) end

---@param p0 integer|string
---@param p1 integer
---@param p2 integer
---@param p3 malice.Thing
---@param p4 integer|string
function game._0x1FC70F329BB6F5B9(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 number
function game._0x20040CD6E8318D64(p0, p1) end

---@param p0 any
---@return any ...
function game._0x201C89D2F95C87FB(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x2028E822EB5D2B44(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x203C27638DCA7EED(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 any
---@return boolean
---@return any ...
function game._0x2041CB14F92D92CD(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
---@return malice.Thing
function game._0x204BCBA2DC0FB235(p0, p1) end

---@param p0 integer
---@return malice.Thing
function game._0x205E220513E8BBD1(p0) end

---@param p0 integer
function game._0x20C9AE54C0C7B553(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x20FE5344A5BD5052(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 any
---@param p3 boolean
---@return boolean
---@return any ...
function game._0x210599E39B0BDC4B(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 boolean
---@return integer
function game._0x21066F23131802B8(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x211100CAE409CC8F(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x21198AC5880B28AC(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
function game._0x214712413F4F66B0(p0, p1, p2) end

---@param p0 malice.Thing
---@return integer
function game._0x2169896E21509C68(p0) end

---@param p0 malice.Thing
function game._0x21705E64B07E152E(p0) end

---@param p0 any
---@return integer
---@return any ...
function game._0x217B4D9EE3A7E6BB(p0) end

---@param p0 integer
function game._0x21A883569B05C95E(p0) end

---@param p0 malice.Thing
---@return integer
function game._0x21C0E8FEBFE08354(p0) end

---@param p0 integer
function game._0x21E712425D4C26DC(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
---@param p3 integer
---@return boolean
function game._0x220A0FCDC8825C4C(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@return boolean
function game._0x22214561CB1D710E(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return integer
function game._0x223487AAD381956F(p0, p1, p2) end

---@param p0 malice.Thing
---@return integer
function game._0x2242CB248FB41555(p0) end

---@param p0 number
---@param p1 number
---@param p2 boolean
function game._0x224E1DBA852E7778(p0, p1, p2) end

---@param p0 integer
function game._0x22659BE4BEDD26A1(p0) end

---@param p0 any
---@return any ...
function game._0x22844464E328C28F(p0) end

---@param p0 boolean
function game._0x22844F89B113115E(p0) end

---@param p0 integer
---@return boolean
function game._0x22AC0B6AFDE085CC(p0) end

---@param p0 integer|string
function game._0x22C463A247D0F0B6(p0) end

---@param p0 integer
---@param p1 integer
function game._0x22D9B7EEC3D13712(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return malice.Thing
---@return any ...
function game._0x22EEEF23623D1351(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0x22F74E670A7452D6(p0) end

---@param p0 integer
function game._0x22F9E65651D3EEE8(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 boolean
function game._0x230E8BDB5C8E9588(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 number
function game._0x23484B47EED61BC4(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
function game._0x2353393EF86BDFC2(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return integer
---@return any ...
function game._0x2383CE86E9D52467(p0, p1, p2) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 integer
function game._0x2387008DF9672C78(p0, p1, p2) end

---@param p0 number
function game._0x2393355D4F340732(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
function game._0x239E7047ECACEBD3(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x23A7A4429A41EACE(p0, p1) end

---@param p0 any
---@param p1 any
---@param p2 any
---@return any ...
function game._0x23C6CA4EAF1F38F6(p0, p1, p2) end

---@param p0 integer
function game._0x23F90D5DC9C26249(p0) end

---@param p0 integer
---@return boolean
function game._0x24043B60EEECCDDF(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x2406FA358778EF86(p0) end

---@param p0 integer
---@return boolean
function game._0x24275406D0F56DF7(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._0x242E33FEE038FB77(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0x244BE52884A66C63(p0, p1) end

---@param p0 integer|string
---@param p1 integer|string
function game._0x245E17293069B62F(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0x2479A6CCC3FDE36C(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@param p4 number
function game._0x24871E0CADE84849(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x24B7F84B4D189D25(p0, p1) end

---@return boolean
function game._0x24BA3073F323F757() end

---@param p0 integer
function game._0x24CC9013A3AFB4F1(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
---@param p3 integer|string
---@param p4 integer
---@param p5 integer
---@param p6 integer
---@param p7 number
---@param p8 boolean
---@param p9 number
---@param p10 boolean
---@param p11 integer
---@param p12 number
---@param p13 integer
---@param p14 malice.Thing
---@param p15 any
---@param p16 integer
---@param p17 number
---@param p18 boolean
---@param p19 number
---@param p20 number
---@return any ...
function game._0x24E30812CEDC0559(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20) end

---@return boolean
function game._0x2500C6A2BC6DF401() end

---@return integer
function game._0x2538D1A96F333EA8() end

---@param p0 integer
function game._0x25568505BB137518(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x255D8C0D2A8AA6A7(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0x25CD72995F2B7D30(p0) end

---@param p0 integer
function game._0x25FB18B92A6F2FE1(p0) end

---@param p0 integer
---@return boolean
function game._0x26235DCA888C4321(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
---@return boolean
function game._0x262848AD7AC0EF83(p0, p1) end

---@param p0 integer
---@return malice.Thing
function game._0x263380AB316081AC(p0) end

---@param p0 number
function game._0x263FB676CF507EBB(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@param p3 any
---@return boolean
---@return any ...
function game._0x264BF4E193553E32(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x26641DC33E7A3E2C(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0x2698153DBC2B0B9A(p0) end

---@param p0 malice.Thing
function game._0x26C0FED09E467C98(p0) end

---@param p0 integer
---@param p1 integer
function game._0x26FA619ECE2C18F9(p0, p1) end

---@param p0 any
---@return boolean
---@return any ...
function game._0x2721C52BC1154ECB(p0) end

---@param p0 any
---@return any ...
function game._0x272F4B91CAB1B055(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@param p3 any
---@return boolean
---@return any ...
function game._0x27562CE5E8973564(p0, p1, p2, p3) end

function game._0x27700F1680C9B2A3() end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 any
---@return boolean
---@return any ...
function game._0x2775E4827D907A69(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@return malice.Thing
function game._0x277BE279758C4C86(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return malice.Thing
function game._0x2785B3FB4295D0FA(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0x27977681D72C2E0B(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
---@param p3 integer
---@param p4 integer
---@param p5 integer
function game._0x27AE1A7DF77AC763(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 number
function game._0x27AF2B2CB362AC7B(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return integer
---@return any ...
function game._0x27BFC989DE9F7B5B(p0, p1, p2) end

---@param p0 any
---@return boolean
---@return any ...
function game._0x27CA06ED6F004954(p0) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x27D6B757C9F687D8(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer|string
---@param p3 boolean
---@param p4 boolean
function game._0x27E79D1ED3E8D4CB(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@return boolean
function game._0x27E7B33B0CC9215F(p0) end

---@param p0 any
---@return any ...
function game._0x281B084452BF53D8(p0) end

---@param p0 integer
function game._0x282F8C103DA27291(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x282FA1C2890CEA5F(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x28615A54F6695440(p0, p1) end

---@param p0 malice.Vec
---@param p1 number
function game._0x288922A148E0F895(p0, p1) end

---@param p0 integer
function game._0x289C5B70BC28D030(p0) end

---@param p0 integer
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 boolean
---@param p5 any
---@param p6 integer
---@return integer
---@return any ...
function game._0x28C06A9D385C0DAE(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
function game._0x28C3B21AA7D91029(p0) end

---@param p0 integer
function game._0x28DE783E70651B27(p0) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x28E82D6395957260(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x28F0B909D4C23165(p0) end

function game._0x2901BF954B911492() end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0x2942C9D941FA1070(p0, p1) end

---@param p0 integer
---@return boolean
function game._0x29517EB3D1233D86(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x295DD86469A6A4C9(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x2976017DD7C00020(p0, p1) end

---@param p0 any
---@return any ...
function game._0x2979BE146454AA8E(p0) end

---@param p0 integer|string
---@return malice.Thing
function game._0x29BD103B42C45009(p0) end

---@return boolean
function game._0x29C54BAFD6B2D9CC() end

---@param p0 any
---@return any ...
function game._0x29CCF77C6C3D946A(p0) end

---@param p0 integer
---@param p1 boolean
function game._0x29D7CBBB791D763F(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0x29EE980A60D27C04(p0, p1) end

---@return boolean
function game._0x29F5E41241BF2B67() end

---@param p0 integer
---@param p1 number
function game._0x2A136AFB59D3DF0C(p0, p1) end

---@param p0 malice.Thing
function game._0x2A165B97AEDD7CE4(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._0x2A22DD533106013E(p0, p1) end

---@param p0 integer
---@return malice.Thing
function game._0x2A34841C4E7BC6BE(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x2A3EF9B7C56C783A(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x2A4BE507A09EF9BE(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x2A61DAEA1893CA35(p0, p1, p2) end

---@param p0 any
---@param p1 any
---@return integer
---@return any ...
function game._0x2A6CF278FD7300BD(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x2A7A3A72438480BB(p0) end

---@param p0 integer
function game._0x2A7CF556B27DD496(p0) end

---@param p0 number
function game._0x2AD2076436266599(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x2AD891B27C2BC0F0(p0, p1) end

---@return boolean
function game._0x2AF962D0FF6A627F() end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0x2B2BAEAC460E8369(p0, p1) end

function game._0x2B3D885A120B181C() end

---@param p0 integer
function game._0x2B63C47A5A5303F0(p0) end

---@param p0 integer
---@param p1 boolean
function game._0x2BA2D5BE6349EA8C(p0, p1) end

---@param p0 malice.Thing
function game._0x2BAF357063FBEB02(p0) end

---@param p0 integer
function game._0x2BD60A8B614B9930(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x2BDC2796D016ECAD(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return malice.Thing
function game._0x2BFC148BF0492F25(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game._0x2BFDD4D201674F42(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x2C0DA863D96CBF7C(p0) end

---@return integer
function game._0x2C36CA707D7F4C8F() end

function game._0x2C3F3E766539A5C9() end

---@param p0 malice.Thing
function game._0x2C6092785D4E7007(p0) end

---@param p0 integer
---@return boolean
function game._0x2C61FA994B5D7377(p0) end

---@param p0 integer
---@param p1 boolean
---@return boolean
function game._0x2C7BE5A3FA68CDEF(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x2C947385734B6018(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return malice.Thing
function game._0x2C9486A292777E21(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
function game._0x2CC5F65D18384C09(p0, p1, p2) end

---@param p0 integer
function game._0x2CF00221E03938D8(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@return boolean
function game._0x2D38D84FA78DE555(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game._0x2D6C7D8A73506B74(p0, p1) end

---@param p0 integer
---@param p1 integer|string
function game._0x2D863BDBD9D067A5(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x2DA75B0B6ABD5FFE(p0, p1) end

---@param p0 malice.Thing
---@return malice.Thing
function game._0x2DAFA3BA20273F5A(p0) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 boolean
---@param p3 boolean
function game._0x2DD645A598C57886(p0, p1, p2, p3) end

---@return boolean
function game._0x2DDE16B244EC816F() end

---@param p0 any
---@return any ...
function game._0x2E0E737BE23808C2(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return number
function game._0x2E1C42EE7BB4BCA2(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0x2E5604C482904422(p0, p1) end

---@param p0 integer
---@return integer
function game._0x2E5B68EBD9A750A6(p0) end

---@param p0 integer|string
---@param p1 boolean
function game._0x2E5EA8FE0EB8929E(p0, p1) end

---@param p0 integer
function game._0x2E7A623E6370BD5A(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x2EC787B5B6839B3A(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 integer
---@param p3 number
---@param p4 boolean
---@param p5 any
---@param p6 boolean
---@return any ...
function game._0x2EFDEBB5CEDC5AA1(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x2F2C2DDB1F188FC5(p0, p1) end

---@param p0 boolean
function game._0x2F40D851A5AE175E(p0) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x2F4A88ADBC88B9E7(p0, p1) end

---@param p0 boolean
---@return integer
function game._0x2F6158CF3B9BB53C(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0x2F6D5909FD4B7B21(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x2F6EB4591092CCC0(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 any
---@return integer
---@return any ...
function game._0x2F989D7004B07C3F(p0, p1, p2, p3) end

---@param p0 any
---@return any ...
function game._0x2FAD4E388F044CC2(p0) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 any
---@return boolean
---@return any ...
function game._0x2FB102F52A8CC950(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game._0x2FB2FA06BE5442A1(p0) end

---@param p0 any
---@return any ...
function game._0x2FF1727E1E30FCCF(p0) end

---@param p0 integer
function game._0x2FF1B85A20BAE9E1(p0) end

---@param p0 integer
function game._0x3018DD44F15019DC(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x302FF9A2AA99315B(p0, p1) end

---@return integer
function game._0x30362AF8D0FB8956() end

---@param p0 any
---@return malice.Thing
---@return any ...
function game._0x30732038B243CD3B(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@return integer
function game._0x30781299D6C7DCAA(p0, p1) end

function game._0x307EF1D689D879F5() end

---@param p0 malice.Thing
---@param p1 malice.Thing
function game._0x308436E3C5EA8917(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x3090BE32D0316550(p0) end

---@param p0 integer
---@param p1 boolean
---@param p2 boolean
function game._0x30A139CBBDC97C89(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x30B2B1F2CA2DFA11(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return malice.Thing
function game._0x30C707A4C482EF90(p0, p1) end

---@param p0 integer
---@return number
function game._0x313893F4A8CE6F55(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
function game._0x315D07B534D88A3C(p0, p1) end

---@param p0 any
---@param p1 integer
---@return any ...
function game._0x316D9E331851B805(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0x31786E57AA97969D(p0, p1, p2) end

---@param p0 integer|string
---@param p1 any
---@return boolean
---@return any ...
function game._0x31A680B23ADA811A(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game._0x31B01D2DA84EFE7B(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer|string
---@return integer
function game._0x31CF9DDB420738AB(p0, p1, p2) end

---@param p0 integer
function game._0x31D7A1B3F5B2A613(p0) end

---@param p0 malice.Thing
function game._0x31FE5F2E6D38E5A1(p0) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x320756966C76D04C(p0, p1) end

function game._0x3210EACB106ACAB4() end

---@param p0 any
---@param p1 integer
---@return any ...
function game._0x323021395B59566A(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x32616B30FE2E8248(p0, p1) end

---@param p0 boolean
function game._0x32745BC262D684F9(p0) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x329EE9EE5730DA8C(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
---@param p3 boolean
---@return malice.Thing
function game._0x32E3EBB80583BA39(p0, p1, p2, p3) end

---@param p0 any
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 any
---@param p6 any
---@param p7 any
---@return any ...
function game._0x32EE013EC1515AEE(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 any
---@param p1 any
---@return boolean
---@return any ...
function game._0x32F9620FEFF5CD24(p0, p1) end

---@param p0 integer|string
function game._0x3329A2F9532FE6AC(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game._0x33332A5EA41F82F3(p0, p1) end

---@param p0 boolean
function game._0x33451AC70E83BC37(p0) end

---@param p0 integer
---@param p1 integer
function game._0x3354F168955D6D0C(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x338BA50A44ED0EE7(p0) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0x33A0BCDC3D828DE9(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._0x33CEBBB25F6FBF3B(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0x33D8038EC5429B60(p0) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 integer
---@param p3 boolean
---@return boolean
---@return any ...
function game._0x33E80177B03DA5B6(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
function game._0x33F3AD9A608AC56E(p0, p1) end

---@param p0 malice.Vec
---@param p1 boolean
function game._0x340CF0692023033A(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 malice.Thing
---@param p4 integer
function game._0x3416604EA3AAF407(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0x3478D513180FEE2F(p0, p1) end

---@param p0 integer|string
---@param p1 integer|string
---@param p2 any
---@return boolean
---@return any ...
function game._0x347FA2EDFFEA438B(p0, p1, p2) end

---@param p0 any
---@return any ...
function game._0x34A1259D3B92244B(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x34C0078901D1C621(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Thing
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
---@return any ...
function game._0x34E64E76400AF82E(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13) end

---@param p0 integer
---@return boolean
function game._0x34F5EF7DD059B814(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x350ECDB6FA14F4AE(p0) end

---@param p0 integer
---@return integer
function game._0x352E720374F7BCBC(p0) end

---@return number
function game._0x3531BD2E5850AD1F() end

---@param p0 number
function game._0x353680C7EFF988BE(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x35495A6A573B5D01(p0) end

---@param p0 integer
function game._0x3588A5F8928F688C(p0) end

---@param p0 integer
function game._0x35CE4BC91654C7BA(p0) end

---@param p0 malice.Thing
function game._0x35D23FD0882C75F8(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x3662484A019EC053(p0, p1) end

---@param p0 integer|string
---@param p1 integer
---@return malice.Thing
function game._0x3669B73C80DCFA53(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@return integer
function game._0x3675FB4DB9B0380F(p0, p1, p2) end

---@param p0 boolean
function game._0x36A2FD5E51462329(p0) end

---@param p0 integer
---@param p1 integer
function game._0x36A8BA7B778D681D(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@return boolean
function game._0x36BEC24606253710(p0, p1, p2) end

---@param p0 malice.Thing
---@return integer
function game._0x36D5CFBB96879B6A(p0) end

---@param p0 integer
function game._0x36D9BB332F527F59(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x37092468DD860B52(p0) end

---@param p0 integer|string
function game._0x373CB2F4F4390173(p0) end

---@param p0 integer
---@return integer
function game._0x375442F85CEAD890(p0) end

---@param p0 boolean
function game._0x3762FC4AB11922A4(p0) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x376812AF05A97A81(p0, p1) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0x3785B81DE362C478(p0, p1) end

---@param p0 boolean
function game._0x37A6A63FE57FA549(p0) end

---@param p0 integer
---@param p1 boolean
---@param p2 boolean
function game._0x37B74C570D5DE885(p0, p1, p2) end

---@param p0 integer
---@return malice.Thing
function game._0x37BAD22ED3EDE178(p0) end

function game._0x37C2A57BF1776B43() end

---@param p0 integer
---@param p1 boolean
function game._0x37C62CA51CFFFBFF(p0, p1) end

---@param p0 any
---@return any ...
function game._0x37CE04C68AA1A8A0(p0) end

---@param p0 number
---@param p1 any
---@return boolean
---@return any ...
function game._0x37E7EAF72A7ECC79(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 any
---@return boolean
---@return any ...
function game._0x3804B0766C7C3C45(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x3810B937A8A573E0(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x3811EA41E678F3BF(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x3812C7965DE32F7B(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x382121B2748F00E4(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
---@return boolean
function game._0x3822B391DCEA772F(p0, p1, p2) end

---@param p0 integer|string
function game._0x382F441F14BAC41F(p0) end

---@param p0 malice.Thing
---@return integer
function game._0x383462BD52AD0E50(p0) end

---@return integer
function game._0x38BD81969E74099C() end

---@param p0 malice.Thing
---@param p1 integer
function game._0x38C4A028FEB899A0(p0, p1) end

---@param p0 integer
---@param p1 boolean
---@return boolean
function game._0x38CDAD58BEC805F2(p0, p1) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 malice.Vec
---@param p3 boolean
---@param p4 any
---@param p5 integer
---@return integer
---@return any ...
function game._0x38DF8677F06E106C(p0, p1, p2, p3, p4, p5) end

---@param p0 integer|string
---@return malice.Thing
function game._0x38FC5EA0A8D3624D(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@param p3 integer
---@return boolean
---@return any ...
function game._0x393274A71CE3067D(p0, p1, p2, p3) end

---@param p0 any
---@return any ...
function game._0x393BEE86D6E94CF2(p0) end

function game._0x39409F8B32EAC52D() end

---@param p0 malice.Thing
---@return boolean
function game._0x39740738427EBD93(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x399E0CA5841E1407(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x39BF898F1305D8F6(p0, p1) end

---@param p0 integer
function game._0x39D4C7A1A4BE6172(p0) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x39E90BE336D26161(p0, p1) end

---@param p0 integer
---@param p1 boolean
function game._0x3A047146DD236909(p0, p1) end

---@param p0 integer
---@return integer
function game._0x3A0AF4C29C855645(p0) end

---@param p0 any
---@param p1 number
---@param p2 boolean
---@param p3 malice.Vec
---@param p4 integer
---@return any ...
function game._0x3A20BEF482A4EB87(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer|string
---@return integer
function game._0x3A3276E85EA2736E(p0, p1, p2) end

function game._0x3A3FE635D3778266() end

---@param p0 integer
---@param p1 boolean
---@return integer
function game._0x3A44BF3B9E8247F2(p0, p1) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x3A4F8A203A40DC55(p0, p1) end

function game._0x3A56D3FE817FF82F() end

---@param p0 malice.Thing
function game._0x3A60943E38F056FC(p0) end

---@param p0 malice.Thing
function game._0x3A650F2D87854D7D(p0) end

---@param p0 integer
---@return boolean
function game._0x3A69476C51AFF0C9(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x3A8E5347150E48E1(p0) end

---@param p0 malice.Thing
function game._0x3AC3AA15CAAC2F42(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return any ...
function game._0x3AC50C3C66808414(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@return boolean
---@return any ...
function game._0x3ACEE1955E2D7A53(p0, p1, p2) end

---@param p0 integer
---@return integer
function game._0x3AD0964A4EA29E71(p0) end

---@param p0 any
---@return boolean
---@return any ...
function game._0x3ADEA79DDF95AD81(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return number
function game._0x3AF90116C7183177(p0, p1) end

---@param p0 any
---@return integer
---@return any ...
function game._0x3B2296A3689A826F(p0) end

---@param p0 integer
---@return integer
function game._0x3B398BDA3DAECA3B(p0) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 any
---@param p3 integer
---@return boolean
---@return any ...
function game._0x3B4847F6025E2FB2(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 any
---@param p2 any
---@return integer
---@return any ...
function game._0x3B648C6FCA9BB8DD(p0, p1, p2) end

---@param p0 integer
---@return integer
function game._0x3B68CCEB6494CEB8(p0) end

---@param p0 boolean
---@param p1 malice.Thing
function game._0x3B9D8736CB06CE45(p0, p1) end

---@param p0 integer
---@return malice.Thing
function game._0x3B9F6C4A576A5640(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x3BA6786D32DAC86E(p0) end

---@param p0 integer|string
---@param p1 integer|string
---@return integer
function game._0x3BDA92CAF145DB56(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x3C5C1656AED113D2(p0, p1) end

---@param p0 any
---@return any ...
function game._0x3C7EE4BEEE8AD7EC(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._0x3CA1D725E547A8A6(p0, p1) end

---@param p0 integer
function game._0x3CC4845128E435CF(p0) end

---@return boolean
function game._0x3CFB9100DA269303() end

---@param p0 integer
function game._0x3CFD57A79D6877CE(p0) end

---@param p0 boolean
function game._0x3D071693B6654C41(p0) end

---@param p0 any
---@param p1 boolean
---@param p2 boolean
---@param p3 boolean
---@param p4 integer
---@return any ...
function game._0x3D12B03B73A11760(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 number
function game._0x3D3EFDBC5EF45AE0(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@param p3 integer
---@return boolean
---@return any ...
function game._0x3D4A679EFA8D90BC(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x3D56226E656A4724(p0, p1) end

---@param p0 malice.Thing
function game._0x3D5E3D9C92683648(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 integer|string
---@param p3 boolean
---@param p4 malice.Thing
---@param p5 integer
function game._0x3D6794180DCB4191(p0, p1, p2, p3, p4, p5) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x3D6802361C5BBB26(p0, p1) end

---@param p0 boolean
function game._0x3D9517BF6567B0CD(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 any
---@return any ...
function game._0x3DB3E6ECD04CD1B6(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x3DB4761858FD0535(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game._0x3DC6DBB87789B026(p0, p1) end

---@param p0 any
---@param p1 any
---@return integer
---@return any ...
function game._0x3DF2532E5ACD9A72(p0, p1) end

function game._0x3DFFFD21CFF3EA1E() end

---@return boolean
function game._0x3E044C412BDF60C5() end

---@param p0 integer
---@return integer
function game._0x3E6850828449100F(p0) end

---@param p0 integer|string
---@return malice.Thing
function game._0x3E87DBFD88373C07(p0) end

---@param p0 integer
---@param p1 integer
function game._0x3E8F3BB39AFBBFDF(p0, p1) end

---@param p0 any
---@return any ...
function game._0x3E9C0A165D5D2381(p0) end

---@param p0 any
---@return integer
---@return any ...
function game._0x3EE3A8EDB00C611A(p0) end

---@param p0 integer
---@return integer
function game._0x3F096D50335764C0(p0) end

---@param p0 integer
function game._0x3F23BABC5DC9BDD9(p0) end

---@return integer
function game._0x3F3ACBCC0677FAF4() end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 malice.Vec
---@return boolean
function game._0x3F58ACB10483A19D(p0, p1, p2) end

---@param p0 integer
---@return boolean
function game._0x3F61A01D97F4E87F(p0) end

---@return boolean
function game._0x3F6D1CC3BE72B720() end

---@param p0 boolean
function game._0x3F7352F891FCAF8B(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
function game._0x3F742D3AE00F6D4C(p0, p1, p2) end

---@param p0 any
---@param p1 integer
---@return boolean
---@return any ...
function game._0x3F78690E9BF05522(p0, p1) end

---@return integer
function game._0x3F87DCBC45A6BB22() end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0x3FAFC54A40461B2E(p0, p1) end

---@param p0 any
---@return any ...
function game._0x3FB8B0D662E10230(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
---@param p3 boolean
---@return boolean
function game._0x3FC6097E26843D85(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@return number
function game._0x3FCAEFF921DFB6A6(p0) end

---@param p0 malice.Thing
---@return integer
function game._0x3FFEBA819F9FD60A(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 number
function game._0x4049F64BD9922282(p0, p1, p2) end

---@param p0 any
---@return any ...
function game._0x4099BB3CF947ADCE(p0) end

---@param p0 boolean
function game._0x40AAB1CCD2216464(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0x40E8B892FB88FC97(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x40EFC0472B82B810(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
function game._0x412701E11D67D939(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 integer
---@param p3 any
---@return any ...
function game._0x41281B362479E5A8(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 number
function game._0x412FBFBBAD843E28(p0, p1) end

function game._0x415CCE4D7FD22084() end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x415DC3BF59158479(p0, p1) end

---@param p0 integer
---@param p1 any
---@param p2 any
---@return boolean
---@return any ...
function game._0x417DA746507A12C5(p0, p1, p2) end

---@param p0 malice.Thing
function game._0x418F643703392472(p0) end

---@param p0 any
---@return integer
---@return any ...
function game._0x4194D89441A3EFEF(p0) end

---@param p0 boolean
function game._0x41E264A6206A2CCB(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x4206462198644846(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x4209689154932E5E(p0) end

---@param p0 integer
---@return boolean
function game._0x42123B112A826BCC(p0) end

---@param p0 integer|string
---@param p1 integer
---@return boolean
function game._0x421665A2B8669A5F(p0, p1) end

---@param p0 any
---@param p1 integer
---@return any ...
function game._0x42233A4468AF2D55(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x424322D68CD4480D(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@param p3 any
---@return boolean
---@return any ...
function game._0x425D8DB2F85D0FDD(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@return integer
---@return any ...
function game._0x42687BA33EC86A16(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 any
---@return boolean
---@return any ...
function game._0x42BCC36F0815FE67(p0, p1, p2) end

---@param p0 integer|string
function game._0x42C4796C12979D28(p0) end

---@param p0 any
---@return any ...
function game._0x42E150EA5A2EFDD7(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
---@return integer
function game._0x4382DFD9B5266CA6(p0, p1, p2) end

function game._0x438462BABCECC757() end

---@param p0 integer
---@param p1 integer
function game._0x4390F967CB756C77(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return integer
function game._0x439346CDFF90167A(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0x43B461B03BE025BF(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x43C713462465671F(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x43E850F1523BAFEF(p0, p1) end

---@param p0 integer
function game._0x43F6C662AC4B7271(p0) end

---@return integer
function game._0x44231ADF1D912AB4() end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
function game._0x44237F5568BF8AB6(p0, p1, p2) end

---@param p0 integer
---@return integer
function game._0x446DD3A2601305CF(p0) end

---@param p0 malice.Thing
---@param p1 number
function game._0x448FEFF7E78952C7(p0, p1) end

---@param p0 integer
---@param p1 number
function game._0x449EEE1BC16C2223(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0x44A2FA4AF7437839(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x44A83F2D92D708CB(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0x44A9F41AFDE31DED(p0, p1) end

---@param p0 malice.Thing
function game._0x44AA727631184CF8(p0) end

---@param p0 malice.Thing
---@param p1 number
---@return boolean
function game._0x44BEF7812CAA1D0E(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0x4507AB24F1A1BD0E(p0, p1) end

---@param p0 integer
function game._0x450A1E803F60E50E(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
---@return boolean
function game._0x4526E32722845699(p0, p1, p2) end

---@return boolean
function game._0x453AE3B23F2C6BF2() end

---@param p0 malice.Thing
---@return number
function game._0x454346F206AFD13A(p0) end

---@param p0 integer
---@param p1 number
---@param p2 integer
function game._0x4544C83986B3008B(p0, p1, p2) end

---@param p0 integer
---@param p1 malice.Vec
---@return malice.Vec
function game._0x454974AD8F840A43(p0, p1) end

---@param p0 integer
---@param p1 boolean
---@return boolean
function game._0x455AEFACDC8EA909(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0x4561E0BA4D1CE9CA(p0) end

---@param p0 malice.Thing
---@return integer
function game._0x4566140E698983A5(p0) end

---@param p0 integer
---@return integer
function game._0x4566E7F729CA9638(p0) end

---@param p0 integer|string
---@param p1 malice.Thing
function game._0x458EBEB961382E0A(p0, p1) end

---@param p0 malice.Thing
---@return malice.Thing
function game._0x45C31B9F8782A497(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
function game._0x45CA593B91381B6F(p0, p1, p2) end

---@param p0 integer
---@return boolean
function game._0x45D0C48719C61BB6(p0) end

---@param p0 integer
function game._0x45E4187C92A06196(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0x45E5B9B501DFA9A8(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x45EDAF98C943DDED(p0, p1) end

---@param p0 integer
function game._0x45F06CF45EEF51DA(p0) end

---@param p0 integer
---@param p1 integer
function game._0x46272AFABF3599A5(p0, p1) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0x462AB879AFF3BBB1(p0, p1) end

---@param p0 any
---@return number
---@return any ...
function game._0x464CBA94B8F82BF2(p0) end

function game._0x4660FB5C51610A71() end

---@param p0 integer
---@return malice.Vec
function game._0x46672075B8E14E2E(p0) end

function game._0x4670BDA1B8A2937B() end

---@param p0 integer
---@param p1 integer
function game._0x468C4356AD8674E6(p0, p1) end

---@param p0 malice.Vec
---@return boolean
function game._0x4697374685BC247D(p0) end

function game._0x46BF42C6424CC83D() end

---@param p0 malice.Thing
---@param p1 integer
---@return malice.Thing
function game._0x46BF6C6691559A1D(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x46C772BF4E1AA13F(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0x46CAAF7F04EBA75E(p0, p1) end

---@param p0 integer
---@param p1 malice.Thing
function game._0x46D70CF796A253D2(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x46E0930180CA6E6F(p0, p1) end

---@param p0 malice.Thing
---@return number
function game._0x46E82A5954F3ADAE(p0) end

---@return boolean
function game._0x46FD9602CCD0A14E() end

---@param p0 integer|string
function game._0x4709248C3D8E6098(p0) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 number
---@param p3 boolean
---@return integer
function game._0x4717A06054BEA8CB(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 any
---@param p2 any
---@return any ...
function game._0x471E04DBEAF88D46(p0, p1, p2) end

---@param p0 integer|string
---@param p1 integer
function game._0x47843B2F01E68D8C(p0, p1) end

---@param p0 integer|string
---@return malice.Thing
function game._0x478CCB452B238A2B(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0x47923DFE602C8727(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 any
---@return malice.Thing
---@return any ...
function game._0x47AD80BB81FD40B6(p0, p1, p2) end

---@param p0 integer
---@return boolean
function game._0x47B44F3D493AC37E(p0) end

---@param p0 integer
---@param p1 integer
---@return malice.Thing
function game._0x47BC079321F54746(p0, p1) end

---@param p0 integer
function game._0x47BE20CE2B844077(p0) end

---@param p0 integer
function game._0x47BEEDF1889C9B01(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x47C77FC1BD0B5A74(p0, p1) end

---@param p0 integer
---@param p1 boolean
function game._0x480014E54CD33903(p0, p1) end

---@return integer
function game._0x4801FE7000EA8EFD() end

---@param p0 malice.Thing
---@return integer
function game._0x480901571F47CE59(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x480A9699F266E31D(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x480B3D4C08C4EA8E(p0, p1) end

---@param p0 integer
---@return boolean
function game._0x48218A70BA2B8590(p0) end

---@param p0 integer
---@param p1 integer|string
function game._0x48226A6B6C29437C(p0, p1) end

---@param p0 any
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@param p4 integer
---@param p5 integer
---@param p6 integer
---@return any ...
function game._0x484E801B01B4B2DF(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x485DD97F8E207DDE(p0, p1) end

---@param p0 integer
function game._0x485EF7B40D5F9D9C(p0) end

---@param p0 integer
function game._0x488C21F73A69C576(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._0x489EE2373C24DB9B(p0, p1) end

---@param p0 boolean
function game._0x48AD9944E854D3CD(p0) end

---@param p0 malice.Vec
---@return integer
function game._0x48E254F24539F00A(p0) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@return any ...
function game._0x48F7582B86E94FA9(p0, p1, p2) end

---@param p0 integer
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@return number
function game._0x4957A61D1C70F2DF(p0, p1, p2, p3, p4, p5) end

---@param p0 integer
function game._0x496DE455D1CA1F5A(p0) end

---@param p0 integer
---@param p1 malice.Thing
function game._0x4A08B8D89855593D(p0, p1) end

---@param p0 boolean
function game._0x4A35BECC7F043BEC(p0) end

---@param p0 any
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 any
---@param p6 any
---@return any ...
function game._0x4A38EC146ADCB8B0(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 any
---@param p1 any
---@return number
---@return any ...
function game._0x4A471F8B5A8B1353(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 integer
function game._0x4A65139BDC9381C0(p0, p1, p2) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 malice.Vec
---@param p3 boolean
---@param p4 boolean
---@param p5 integer
---@return boolean
function game._0x4A67294CC5D220DF(p0, p1, p2, p3, p4, p5) end

---@param p0 boolean
function game._0x4A6B5CCCEFA7811A(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@return integer
function game._0x4A9663B789EF56CA(p0, p1, p2) end

---@param p0 integer
---@return malice.Thing
function game._0x4AA9A66CA9376574(p0) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 number
---@param p3 integer
---@return any ...
function game._0x4ADD532BD741B248(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@return integer
function game._0x4B0F7F64F0F68A14(p0) end

---@param p0 integer|string
---@param p1 boolean
---@return integer
function game._0x4B199C58F61C802A(p0, p1) end

---@param p0 integer
---@param p1 boolean
function game._0x4B5929AFD4A6BC22(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x4B82B05DFBDE3A99(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x4B847FD75D0C01AA(p0, p1) end

---@param p0 malice.Thing
---@return malice.Thing
function game._0x4B9A8E71926063E3(p0) end

---@param p0 integer
---@return integer
function game._0x4BB3B03E90B90753(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x4BC5A54C77EE34E7(p0, p1) end

---@param p0 integer
---@return integer
function game._0x4BDD7280D3CBCA51(p0) end

---@param p0 integer|string
---@param p1 integer
function game._0x4BE4B4294A8DD724(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x4C1B2FDA9FA72AB4(p0, p1) end

---@param p0 integer
---@return boolean
function game._0x4C1CEDAD1A068D83(p0) end

---@param p0 integer
function game._0x4C47CBFF01301B5A(p0) end

---@param p0 any
---@param p1 integer
---@return boolean
---@return any ...
function game._0x4C4D76F1366EEE3A(p0, p1) end

---@param p0 any
---@return any ...
function game._0x4C62EA295794F116(p0) end

---@param p0 malice.Thing
---@return integer
function game._0x4CE7928F8528FBC5(p0) end

---@param p0 integer
function game._0x4CEC6D72819958AA(p0) end

---@param p0 any
---@return integer
---@return any ...
function game._0x4D217EB6E757EA26(p0) end

---@param p0 integer
---@return boolean
function game._0x4D28C916FF0C513B(p0) end

function game._0x4D57816AC4DF0CF7() end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x4D649D5A69C1BD17(p0, p1) end

---@param p0 any
---@return any ...
function game._0x4D96E0CBD540401B(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x4DE55F6043573D55(p0, p1) end

---@param p0 integer
function game._0x4DF095208267EDC3(p0) end

---@return integer
function game._0x4E5018D56E5FBB01() end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@return integer
function game._0x4E6568CC610F8304(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game._0x4E8B8FB65B80AA74(p0) end

---@param p0 any
---@param p1 any
---@param p2 integer
---@param p3 any
---@return any ...
function game._0x4EA87858C27B335A(p0, p1, p2, p3) end

---@param p0 integer
---@return boolean
function game._0x4EB19B40E527C81E(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x4ED9D3B85094E07B(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game._0x4EDCD7C29AFBD6F0(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x4EE5B0CDE747CC22(p0, p1) end

---@param p0 any
---@return any ...
function game._0x4EEB383E9AF1CFD9(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x4EF42D5028285F5F(p0) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x4EFAAA8B00E43911(p0, p1) end

---@param p0 integer
function game._0x4F4A39ADD16BF546(p0) end

---@param p0 any
---@param p1 any
---@return boolean
---@return any ...
function game._0x4F7A7C3A9D5F296E(p0, p1) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 integer
---@param p3 malice.Vec
---@param p4 malice.Vec
---@param p5 number
---@param p6 boolean
---@param p7 boolean
---@param p8 boolean
---@param p9 boolean
---@param p10 integer
---@return integer
function game._0x4F8D9BFB6F7973B3(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10) end

---@param p0 any
---@param p1 any
---@return any ...
function game._0x4FB74118B6329EAD(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
function game._0x4FC294013F87E677(p0, p1, p2) end

---@param p0 integer
---@param p1 boolean
function game._0x4FE6BB85FEA33ED6(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@param p3 number
function game._0x5014CBD0304182E2(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@return integer
function game._0x5026F2526045E63E(p0) end

---@param p0 integer|string
---@param p1 integer|string
---@param p2 integer
---@return boolean
function game._0x50309267421BFAA2(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 integer
function game._0x503859E25F493741(p0, p1, p2) end

function game._0x503AFB4257B7612A() end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0x505C1435D0F8B556(p0, p1) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x505F442D9B201ACE(p0, p1) end

---@param p0 any
---@return any ...
function game._0x507C851CDE6B95C6(p0) end

---@param p0 integer
---@return boolean
function game._0x50A8836310CB8585(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@param p3 boolean
---@return boolean
function game._0x50B18F26E9C848CF(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x50C39669FE3B360B(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game._0x50D6F38557EDF141(p0) end

---@param p0 any
---@return any ...
function game._0x50F5DDF10038C824(p0) end

---@param p0 integer
---@return malice.Thing
function game._0x5113626BDE76A7FC(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@return boolean
function game._0x51410BD04F41FE3C(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 any
---@return boolean
---@return any ...
function game._0x516AB3462C14431D(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@return malice.Thing
function game._0x516CCA3A3FB37DC3(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 any
---@return malice.Thing
---@return any ...
function game._0x51ABEE187023A594(p0, p1, p2) end

---@param p0 integer
---@return integer
function game._0x51CEE2CDCBA34CD2(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer|string
---@param p3 boolean
---@param p4 malice.Thing
---@param p5 integer
function game._0x51DC189B5D8AEC27(p0, p1, p2, p3, p4, p5) end

---@param p0 integer
---@param p1 number
function game._0x51F5238905C9A639(p0, p1) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 boolean
---@return integer
function game._0x521CC3260FDCB250(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Thing
function game._0x52217E13FD005437(p0, p1) end

---@param p0 malice.Thing
function game._0x522F748218065DE1(p0) end

---@param p0 integer
---@return boolean
function game._0x5244C93E0454924A(p0) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x525936EE924FE9ED(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0x526663DE0590F705(p0, p1) end

---@param p0 integer|string
---@param p1 any
---@return any ...
function game._0x526951D18539A63F(p0, p1) end

---@param p0 integer
function game._0x527947B6825C609A(p0) end

---@param p0 integer
function game._0x52A5345C81531C7F(p0) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0x52A875784069DC29(p0, p1) end

---@param p0 integer
---@param p1 integer|string
---@param p2 any
---@return boolean
---@return any ...
function game._0x52E4BD2C3639D638(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x5301BE5AE8740118(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@param p3 any
---@return boolean
---@return any ...
function game._0x530F84B8F3334ACC(p0, p1, p2, p3) end

---@param p0 integer
---@return number
function game._0x53367505DC197C72(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Thing
function game._0x5360C148C87FE2BC(p0, p1, p2) end

---@return boolean
function game._0x538F38AD956F1774() end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 integer|string
---@param p3 any
---@param p4 any
---@param p5 boolean
---@param p6 malice.Vec
---@param p7 malice.Thing
---@param p8 integer
---@param p9 number
---@param p10 malice.Vec
---@return any ...
function game._0x53B7109E57A7520A(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10) end

---@param p0 integer
---@return integer
function game._0x53D9A003883D029E(p0) end

---@param p0 integer|string
---@param p1 integer
---@return boolean
function game._0x53DA7F430ADB8710(p0, p1) end

---@param p0 any
---@param p1 number
---@return boolean
---@return any ...
function game._0x53E6C6D4AD58F0D5(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game._0x53FA6326711A0183(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0x540105F37D54FE21(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x5410392A22E7E34D(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 malice.Thing
function game._0x54476B887203F3CE(p0, p1, p2) end

---@return integer
function game._0x5448A7292CE1DA13() end

---@param p0 malice.Thing
---@return integer
function game._0x5480F51BCA4DD119(p0) end

---@param p0 integer|string
---@param p1 any
---@return any ...
function game._0x54A63D96614B0E50(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0x54A9D57ABE784094(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x54AFC416209EDBEC(p0) end

---@param p0 integer
function game._0x54BBBDF3456E23C5(p0) end

---@param p0 number
---@param p1 integer
function game._0x54BD042C5F2699A4(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x54C380911DBA2857(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0x54F7DAE69D416CF8(p0) end

---@param p0 integer
---@param p1 integer
function game._0x54F8BB06CCFEB1E8(p0, p1) end

---@param p0 integer
---@return integer
function game._0x54FBFE5B2B6420E1(p0) end

---@param p0 number
---@param p1 any
---@param p2 any
---@param p3 any
---@return any ...
function game._0x55043C6DE50EE2DD(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@param p4 malice.Thing
function game._0x55339FB1850FFF68(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x553C103F196025BF(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 any
---@return integer
---@return any ...
function game._0x55413AD8FBD994C2(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@return boolean
function game._0x55884961C95B8932(p0) end

---@param p0 integer
---@param p1 integer
function game._0x558F3B7015323155(p0, p1) end

---@param p0 integer
---@param p1 malice.Thing
---@return boolean
function game._0x5592CCAF054A92DA(p0, p1) end

---@param p0 integer
---@param p1 integer|string
---@param p2 number
function game._0x5599F0AA2537F0C7(p0, p1, p2) end

---@param p0 malice.Thing
function game._0x559F02CA6A239557(p0) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 any
---@return any ...
function game._0x55B7A478431ADA8F(p0, p1, p2) end

---@return integer
function game._0x55BA386B4D608246() end

---@param p0 malice.Thing
---@param p1 integer
---@return malice.Vec
function game._0x55F1D23C9ED49CB5(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x560614D4B5362510(p0, p1) end

---@param p0 integer
function game._0x5620AB87BC663474(p0) end

---@param p0 integer|string
---@param p1 integer
---@param p2 boolean
---@return boolean
function game._0x562C7EF61621054C(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 malice.Thing
---@param p3 any
---@return integer
---@return any ...
function game._0x5637C66490F80792(p0, p1, p2, p3) end

---@param p0 any
---@return number
---@return any ...
function game._0x568293CB26F4DBBC(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x568CC7DB2DA2B00B(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game._0x5697258FFD8CB9AF(p0, p1) end

---@param p0 integer
function game._0x56A85F0636EC3719(p0) end

---@param p0 integer
---@param p1 integer
function game._0x56AAA4BB12ED791B(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x56E97964CDFBF2A6(p0, p1) end

---@param p0 integer
---@return boolean
function game._0x56FE0B2B53CD3EE7(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x5701BA0F71F4A5FB(p0, p1, p2) end

---@param p0 integer|string
---@param p1 integer|string
---@return boolean
function game._0x5716968D2FBDBE38(p0, p1) end

---@param p0 any
---@return boolean
---@return any ...
function game._0x573D03D9781CE434(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x573F8825B35ADF1C(p0, p1) end

---@param p0 malice.Vec
---@param p1 integer|string
---@param p2 any
---@return any ...
function game._0x5741C9BD35C97D02(p0, p1, p2) end

---@param p0 integer
function game._0x5759F88045FD963B(p0) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0x57630A15EAAA0AC4(p0, p1) end

---@param p0 boolean
function game._0x576D3C5F2CD8CAE0(p0) end

function game._0x5778DF968A72F823() end

---@param p0 integer|string
---@param p1 integer
---@return integer
function game._0x57C08508BA6108A5(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@return boolean
function game._0x57C323B6CFB9608F(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return integer
---@return any ...
function game._0x57CD9BE02CC675FC(p0, p1, p2) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 integer
---@param p3 malice.Vec
---@param p4 malice.Vec
---@param p5 number
---@param p6 boolean
---@param p7 boolean
---@param p8 boolean
---@param p9 boolean
---@param p10 integer
---@return integer
function game._0x57CE79C1E5D77DA6(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10) end

---@param p0 any
---@param p1 any
---@return boolean
---@return any ...
function game._0x582304C39FD40485(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0x583F7E82D7AEF40D(p0, p1) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 malice.Vec
---@param p3 malice.Vec
---@param p4 number
---@param p5 boolean
---@param p6 boolean
---@param p7 boolean
---@param p8 boolean
---@param p9 integer
---@return integer
function game._0x5841BD5608DDAE5F(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9) end

---@param p0 any
---@param p1 boolean
---@param p2 integer
---@return integer
---@return any ...
function game._0x584E70EE794A16F5(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x586E9365017189CF(p0, p1) end

---@param p0 any
---@param p1 integer
---@return boolean
---@return any ...
function game._0x5884F8A080EB112A(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x5885467E66E0494D(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x588B18CEA936D6EB(p0) end

---@param p0 malice.Thing
---@param p1 number
function game._0x58A5FA329C21404B(p0, p1) end

---@param p0 integer
---@param p1 any
---@param p2 boolean
---@param p3 any
---@return any ...
function game._0x58BECE7D02A750A7(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x5908565E92A7BEBF(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
function game._0x59133F0C1378BF4F(p0, p1, p2) end

---@param p0 integer|string
---@param p1 any
---@return any ...
function game._0x591D551A3AEFC4CC(p0, p1) end

---@param p0 integer
---@param p1 boolean
---@return number
function game._0x59394921903842F9(p0, p1) end

---@param p0 malice.Vec
---@return integer
function game._0x59419E5A4F5129FB(p0) end

---@param p0 integer
---@return boolean
function game._0x59AA21A0E6CDE74E(p0) end

---@param p0 malice.Vec
---@param p1 any
---@return boolean
---@return any ...
function game._0x59B3347D71B7FBF2(p0, p1) end

---@param p0 boolean
function game._0x59C0A44CFA888289(p0) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x59C5FD2519E6ADD4(p0, p1) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x59D18972BBE09530(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x59E344EF18B41429(p0) end

---@param p0 any
---@param p1 any
---@return boolean
---@return any ...
function game._0x59FFCC19B9968A8C(p0, p1) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 number
---@return integer
function game._0x5A1D052797B8F304(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 boolean
function game._0x5A3D1D7221172CF5(p0, p1, p2) end

---@param p0 any
---@return any ...
function game._0x5A5DB0DB968C7379(p0) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x5A61BC091BDB0458(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game._0x5A75DDC1186C4668(p0, p1) end

---@param p0 number
function game._0x5A8659E2BE07757A(p0) end

function game._0x5A927AB28C7653A7() end

---@param p0 integer|string
---@return malice.Thing
function game._0x5A9ADD7EA74AAD19(p0) end

---@param p0 integer
---@return integer
function game._0x5A9D873E78161EBA(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
---@param p3 number
---@param p4 integer
function game._0x5AA9D48EB12EA410(p0, p1, p2, p3, p4) end

---@param p0 any
---@return boolean
---@return any ...
function game._0x5ABD65B978E27958(p0) end

---@param p0 any
---@return boolean
---@return any ...
function game._0x5AF1636DA00F3260(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x5AF525F1D06C8F78(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0x5B04A4E43A3A5641(p0, p1) end

---@return boolean
function game._0x5B3F2FC4B516FABC() end

---@param p0 malice.Thing
---@return boolean
function game._0x5B532239C068DB3A(p0) end

---@param p0 integer|string
function game._0x5B5F6F49EEC1A08B(p0) end

---@param p0 integer|string
function game._0x5B6ECB8753541626(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x5BC35F59B5296BF2(p0) end

---@param p0 integer|string
---@param p1 integer
---@return integer
function game._0x5BEA2E0B99571F5A(p0, p1) end

---@return integer
function game._0x5C24185C34EB3087() end

---@param p0 integer
---@param p1 any
---@param p2 malice.Thing
---@return boolean
---@return any ...
function game._0x5C5835CC943D0D9B(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
---@param p3 number
---@param p4 integer
function game._0x5C92280F8C31EFBB(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x5C9CF2457D368D8B(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x5CA5CEF4405ADB37(p0, p1) end

---@param p0 integer
function game._0x5CA901F4BD03036E(p0) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0x5CC58B425D05D95C(p0, p1) end

---@param p0 integer|string
---@return integer
function game._0x5CC9FBE1A2B8EE20(p0) end

---@param p0 integer|string
---@param p1 integer
---@param p2 boolean
function game._0x5CCA85C227C32007(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return any ...
function game._0x5CD6498ACC3ED36E(p0, p1, p2) end

---@param p0 boolean
function game._0x5CDF5DE5F3CFF660(p0) end

---@param p0 integer
---@return integer
function game._0x5CF9E36084F43F80(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return number
function game._0x5D3957FD8E8CFC2D(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@return integer
function game._0x5D521227FB0FD2B6(p0, p1, p2, p3) end

---@return boolean
function game._0x5D62B2105F6B4819() end

---@param p0 malice.Thing
function game._0x5D6B73FD4A1FFE7F(p0) end

---@param p0 integer
function game._0x5D7C108BC74F3DF9(p0) end

---@param p0 any
---@return any ...
function game._0x5D7F2C20F8505C79(p0) end

---@param p0 integer
function game._0x5DC1B8E8C7FA6938(p0) end

---@param p0 integer|string
---@param p1 integer
function game._0x5DC95A285DF53D4D(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
function game._0x5DCA159AAD62EEAB(p0, p1, p2) end

function game._0x5DE8427DFFAFF878() end

---@param p0 integer|string
---@param p1 integer|string
function game._0x5E0E983A5EDC26DE(p0, p1) end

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
---@param p15 integer
---@return integer
---@return any ...
function game._0x5E25DF8A99A4AFA9(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0x5E40D52A15D002D1(p0, p1) end

---@param p0 any
---@param p1 boolean
---@return boolean
---@return any ...
function game._0x5E4F8A54789BD137(p0, p1) end

---@param p0 any
---@return integer
---@return any ...
function game._0x5E66DD02E54CC35C(p0) end

---@param p0 integer
---@param p1 any
---@param p2 any
---@return any ...
function game._0x5E7295BC62A9C0D7(p0, p1, p2) end

---@param p0 integer
---@param p1 malice.Vec
---@return boolean
function game._0x5E846A0948D8F87E(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0x5EACBDEB0F91A9D4(p0, p1, p2) end

---@return number
function game._0x5EB85DCA9490F214() end

---@param p0 integer
---@param p1 integer
function game._0x5EB9148687FC9B77(p0, p1) end

---@return integer
function game._0x5EC56300AD7D1084() end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 integer
function game._0x5EE48C3A7C3DDCE6(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x5EFC49F088F38578(p0, p1) end

---@param p0 malice.Thing
---@return number
function game._0x5F025CB9FDEB6D7D(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x5F1BAD05D88F4B02(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x5F3B5E8B3A87F93A(p0, p1) end

---@param p0 integer
---@param p1 integer|string
---@return integer
function game._0x5F456E2725862BDD(p0, p1) end

function game._0x5F6457FA0A39DB7F() end

---@param p0 boolean
---@return boolean
function game._0x5F757FE3CEA9DC72(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return integer
function game._0x5F92584040AFFA8B(p0, p1) end

---@param p0 any
---@param p1 number
---@param p2 boolean
---@param p3 malice.Vec
---@param p4 integer
---@return any ...
function game._0x5FADB2F0AE3EEE7D(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@return boolean
function game._0x6033F30EB6812EBD(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x6048892F1BEB51B4(p0) end

---@param p0 malice.Thing
function game._0x604D19A4CFF22B27(p0) end

---@return boolean
function game._0x606094A750936A9A() end

---@param p0 malice.Thing
---@return boolean
function game._0x607BEC74A4846816(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 any
---@param p3 integer
---@return integer
---@return any ...
function game._0x60C8B2411C930723(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 integer|string
---@param p3 any
---@return boolean
---@return any ...
function game._0x610E49FFC0081A6C(p0, p1, p2, p3) end

---@param p0 any
---@return boolean
---@return any ...
function game._0x616CFD8D8EC964A1(p0) end

---@param p0 integer
---@return integer
function game._0x61728345F34C2E6E(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@param p3 integer
---@return integer
---@return any ...
function game._0x61AFCD525911DC6C(p0, p1, p2, p3) end

---@param p0 integer|string
---@param p1 integer|string
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 any
---@return integer
---@return any ...
function game._0x61DE3301D84733A6(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x61DEA2C9752A9062(p0, p1) end

---@param p0 integer|string
---@param p1 integer|string
---@param p2 integer
function game._0x61E8027667A9FFC6(p0, p1, p2) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 number
---@param p3 boolean
---@return integer
function game._0x620D66EB6419777A(p0, p1, p2, p3) end

---@param p0 integer|string
---@return boolean
function game._0x622C67FF3C2BDB16(p0) end

---@param p0 malice.Thing
function game._0x624ADDE2767A798D(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x6261B91049114534(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0x627AE424B521075B(p0, p1) end

---@param p0 malice.Thing
function game._0x627BE048D91DF1C7(p0) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 integer
---@param p3 integer
---@param p4 boolean
---@return integer
function game._0x62918CED7CBC0752(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 boolean
function game._0x629D2BBBEED19861(p0, p1) end

---@param p0 integer
---@return integer
function game._0x62AEE2205EAFFC15(p0) end

---@param p0 integer
---@param p1 integer
function game._0x62CFE87AB90C8339(p0, p1) end

---@param p0 any
---@param p1 malice.Vec
---@param p2 boolean
---@param p3 boolean
---@param p4 any
---@param p5 boolean
---@param p6 integer
---@param p7 any
---@param p8 integer
---@return integer
---@return any ...
function game._0x62D7F2A8EC299D67(p0, p1, p2, p3, p4, p5, p6, p7, p8) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@param p4 integer
function game._0x62DA3479F92C2A34(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game._0x62F1DE37E51C3AF3(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@param p3 integer
---@return integer
---@return any ...
function game._0x6321D48241F15CF0(p0, p1, p2, p3) end

function game._0x6333D8C15BF7E81A() end

---@param p0 integer
---@param p1 integer
function game._0x634D7D8354291CC0(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0x635344FA7BEFA8BF(p0) end

---@param p0 any
---@return any ...
function game._0x635B9DBEC306DF1D(p0) end

---@param p0 any
---@param p1 number
---@param p2 boolean
---@param p3 integer
---@return any ...
function game._0x63A4C87D28A78ABD(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@return integer
function game._0x63A9D53D4780C66D(p0) end

---@param p0 integer
---@param p1 any
---@param p2 any
---@return boolean
---@return any ...
function game._0x63D7BB8E3FF9C42E(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return integer
function game._0x63DA4F4BDF9233AA(p0, p1, p2) end

---@param p0 boolean
function game._0x63DCA37ACEEB4F2E(p0) end

function game._0x63EE61069DF5807A() end

---@param p0 malice.Thing
function game._0x6432F9AB2B49EBE8(p0) end

---@param p0 integer
function game._0x643DD00429F52E8E(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x6442E99B24BDFAB4(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 number
---@param p3 number
---@param p4 number
function game._0x6445CE99F491AAEC(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 any
---@param p3 integer
---@return any ...
function game._0x64582A4F8B3D4155(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@param p3 integer
function game._0x6476C36EF626339C(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0x648EE3CB2A7716DB(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 number
---@param p3 boolean
---@param p4 integer
function game._0x6491AA8BD4A69DB8(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
function game._0x64F3F1110638A77E(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x6508903FCB3FEE66(p0, p1) end

---@param p0 integer
---@return boolean
function game._0x65093F2D88251388(p0) end

---@param p0 boolean
---@param p1 integer
---@param p2 integer
function game._0x652BC3636B839F7A(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x653CCE72EB25BF95(p0, p1) end

---@param p0 integer
---@param p1 any
---@param p2 integer|string
---@param p3 boolean
---@param p4 boolean
---@param p5 boolean
---@param p6 boolean
---@return any ...
function game._0x654F5B4D56EE660C(p0, p1, p2, p3, p4, p5, p6) end

---@return integer
function game._0x655434928AD8173A() end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x655B8E304F96F85F(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x65813967860DE210(p0, p1) end

---@param p0 malice.Thing
function game._0x658EC017F69F28BD(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0x6598E15722018E76(p0, p1) end

---@param p0 integer
---@return boolean
function game._0x65A35CABEDA0A9B5(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x65E43BCA5614451F(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game._0x65EB595747E04F8D(p0, p1) end

---@param p0 any
---@param p1 malice.Thing
---@return any ...
function game._0x65F45909812A5248(p0, p1) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@return integer
---@return any ...
function game._0x6616897E9C93C20C(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x6619251BCEC81237(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x6641A3E95C5A9BCF(p0, p1) end

---@param p0 any
---@param p1 integer
---@return integer
---@return any ...
function game._0x667EB624B4425D48(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x668E1BDBC2DA5019(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0x6701043B76F92249(p0, p1) end

---@return integer
function game._0x677D547AB69E8E97() end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0x6794003CE830F2E7(p0, p1, p2) end

---@param p0 integer|string
---@param p1 any
---@return any ...
function game._0x6798EC4CB000A1CB(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x67AB7A0838693A63(p0, p1) end

---@param p0 integer
---@return number
function game._0x67EC1C807B7699DB(p0) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 number
---@param p3 integer
---@return any ...
function game._0x67ECBD982B3D09A5(p0, p1, p2, p3) end

---@param p0 integer
function game._0x67F1BF9C5E9C0AA1(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x67F550CEA2069617(p0) end

---@param p0 any
---@param p1 any
---@return boolean
---@return any ...
function game._0x6831EE4F62630BBA(p0, p1) end

---@param p0 integer|string
---@param p1 integer
function game._0x684AEED2590D8249(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x684CDB00D4E6FA8F(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0x68679A54F36E038F(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
---@param p3 boolean
---@return integer
function game._0x6879640220779097(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x68DE53D66EC185BE(p0, p1) end

---@param p0 any
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 any
---@param p6 any
---@param p7 integer
---@return any ...
function game._0x68F80E1C8592CDC2(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 integer
---@return boolean
function game._0x6926DC255AACE5BE(p0) end

---@param p0 integer
---@param p1 malice.Thing
---@return boolean
function game._0x692C9A9B3B0DACE6(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 integer
---@return integer
---@return any ...
function game._0x6938061DC7C7076C(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 boolean
function game._0x6943D1B100141A55(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x69669A8B7D0EE1ED(p0, p1) end

---@param p0 any
---@return any ...
function game._0x696CF6284BD35199(p0) end

---@param p0 malice.Thing
---@return malice.Thing
function game._0x697685707DB9A009(p0) end

---@param p0 any
---@param p1 any
---@return boolean
---@return any ...
function game._0x69BA2F8A74D8585D(p0, p1) end

---@param p0 integer
---@param p1 number
---@return number
function game._0x69C5F4C25BE3A6C6(p0, p1) end

---@param p0 integer
---@return integer
function game._0x69E55D6C3357A17E(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x6A0BD979BF17687F(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game._0x6A3A984C13B3B0E7(p0) end

---@param p0 malice.Thing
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
---@return any ...
function game._0x6A3EE91456A88ADE(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14) end

---@param p0 integer|string
function game._0x6A74796B707524B6(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return integer
---@return any ...
function game._0x6A8A4B809BEC56D9(p0, p1, p2) end

---@param p0 number
function game._0x6A9F030D8D984D25(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x6ACBD6952CABDC9E(p0) end

---@param p0 integer
function game._0x6AF9F7BD3763C8DE(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x6B0928717A6B6325(p0) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0x6B17F62D4AAF7658(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x6B3565F08B6C6D72(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x6B50ABCAE5A23505(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
---@return integer
function game._0x6B577B79D6CBA4DA(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x6B68A1623F0CEE1E(p0, p1, p2) end

function game._0x6BB683296837DCDB() end

---@param p0 malice.Thing
---@return number
function game._0x6BC62C6CCDC75E99(p0) end

---@param p0 malice.Vec
---@param p1 number
function game._0x6BD9D020BE9E9B7C(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0x6BE8C71E50E68923(p0, p1) end

---@param p0 integer
---@param p1 any
---@param p2 any
---@return boolean
---@return any ...
function game._0x6C016EBB332ED942(p0, p1, p2) end

---@param p0 malice.Thing
function game._0x6C3A3CC588007F74(p0) end

---@param p0 any
---@param p1 boolean
---@return any ...
function game._0x6C70E4773327B89A(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x6C780BC5BBF8C1C0(p0, p1) end

---@param p0 integer
function game._0x6C8431D01F4F5EDA(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x6C87037D8038A882(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0x6CAB093019D8AB2F(p0) end

---@param p0 integer
---@return malice.Thing
function game._0x6CE28DBD0B767812(p0) end

---@param p0 malice.Thing
function game._0x6CEAB8DEDA79634D(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x6D1F986F8011C5A2(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 boolean
---@param p4 any
---@param p5 boolean
---@param p6 boolean
---@return integer
---@return any ...
function game._0x6D33F1CC8C1FB6A6(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 integer|string
---@param p1 integer|string
---@param p2 any
---@return boolean
---@return any ...
function game._0x6D35B9EE98B2FDA3(p0, p1, p2) end

---@param p0 integer|string
---@param p1 boolean
---@return boolean
function game._0x6D433D5A67282592(p0, p1) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x6D506409F43F5177(p0, p1) end

---@param p0 malice.Thing
function game._0x6D7347397E589D74(p0) end

---@param p0 integer
---@return integer
function game._0x6D7D3C8D8C395577(p0) end

---@param p0 integer
---@param p1 boolean
function game._0x6DA2FD9E44C7B556(p0, p1) end

---@return integer
function game._0x6DB0EED6AECC307E() end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0x6DDF1206165E7BFC(p0, p1) end

---@param p0 integer
function game._0x6DE2136BE44ECB8C(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 any
---@return boolean
---@return any ...
function game._0x6E0B2C1768B0DA7B(p0, p1, p2) end

---@param p0 any
---@param p1 any
---@return boolean
---@return any ...
function game._0x6E175F50E7EE34E6(p0, p1) end

---@param p0 any
---@return any ...
function game._0x6E17E8E6D54EB2D2(p0) end

function game._0x6E1B592683AFCE7D() end

---@param p0 malice.Thing
---@param p1 integer
function game._0x6E20D1C36CF323AE(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0x6E28700287481862(p0, p1) end

---@param p0 integer|string
---@param p1 integer
---@param p2 boolean
---@return boolean
function game._0x6E372E2F4153D4BB(p0, p1, p2) end

function game._0x6E60F4ABE40C58FF() end

---@param p0 malice.Thing
---@return integer
function game._0x6EEF8131DFB05192(p0) end

---@param p0 integer
---@param p1 integer
function game._0x6F04859F3376A6E7(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return integer
function game._0x6F0BCBDE39C5E783(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@return boolean
function game._0x6F1311684178A291(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
function game._0x6F6F1BF6D2B4DF2C(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 boolean
---@param p3 boolean
---@return boolean
function game._0x6F76FDF36D014BBC(p0, p1, p2, p3) end

---@param p0 integer|string
---@return malice.Thing
function game._0x6F91CCCA2BDFBA5F(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 malice.Vec
function game._0x6F9534D741E19A55(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0x6F96CA1470CDD36D(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 malice.Thing
---@param p3 any
---@return integer
---@return any ...
function game._0x6FA1A1E83DD2C8BE(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0x6FB8352B1760566E(p0, p1) end

---@param p0 integer
---@return malice.Thing
function game._0x6FBAC3921B05138F(p0) end

---@param p0 integer
---@param p1 boolean
---@return boolean
function game._0x6FD10A05F266475D(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 any
---@param p3 any
---@param p4 boolean
---@return boolean
---@return any ...
function game._0x700BCB9543335057(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@param p4 any
---@return boolean
---@return any ...
function game._0x700BF7CCD29D042B(p0, p1, p2, p3, p4) end

---@param p0 integer
function game._0x701688175A848643(p0) end

---@param p0 integer
---@param p1 number
function game._0x7020758A01022391(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 integer
function game._0x7021A23EF6E8E590(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game._0x7030AF245D52AA90(p0) end

---@param p0 integer
---@return integer
function game._0x70389ECAE656117C(p0) end

---@param p0 integer
---@return malice.Thing
function game._0x7054A6E64AD67658(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x705DA09365327E60(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 malice.Thing
function game._0x708516B9C4A33070(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x709FD3E754324D2A(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer|string
---@return integer
function game._0x70B3CB8CB7AB82B1(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 number
function game._0x70B8F3167CBC667E(p0, p1, p2) end

---@param p0 integer
function game._0x70D3D70B236C0F6B(p0) end

---@param p0 malice.Thing
---@return integer
function game._0x70F28D9770A7C5A7(p0) end

---@param p0 integer
function game._0x70FC2BB90F213B00(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@return boolean
function game._0x71047516D733B7C2(p0, p1, p2) end

---@param p0 boolean
function game._0x71172154609F503F(p0) end

---@param p0 number
---@param p1 number
function game._0x712B37120B6C799B(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0x71442C4A7E303719(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 integer
---@param p6 any
---@return boolean
---@return any ...
function game._0x7145869C1D7EF209(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x7147E84E70E04AF7(p0, p1) end

---@param p0 any
---@param p1 integer
---@param p2 boolean
---@return integer
---@return any ...
function game._0x7147EE9826BD19E9(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x71510E0E24F643D8(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return boolean
function game._0x7191C011FD1040FD(p0, p1, p2) end

---@param p0 boolean
---@param p1 boolean
---@param p2 malice.Vec
---@param p3 malice.Vec
---@param p4 malice.Vec
---@param p5 number
function game._0x719237E0C685CB26(p0, p1, p2, p3, p4, p5) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x71A21D7AE3FF7F6C(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
---@param p3 integer
function game._0x71AFD7922C6D05A4(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return boolean
function game._0x71F7D7BC499601A7(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x71F899B60AD82152(p0, p1, p2) end

---@param p0 integer
function game._0x7242767019B55A14(p0) end

---@return integer
function game._0x726FFB7950D1EB82() end

---@param p0 malice.Thing
function game._0x727BF12A5A3630B2(p0) end

---@param p0 integer
---@return integer
function game._0x729BF23DF0F35D0D(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0x72E02A6409A77DFF(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x73018455AC002583(p0, p1) end

---@param p0 integer|string
function game._0x732F3E594FEF9A13(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game._0x735F65F2E91F7748(p0, p1) end

---@param p0 any
---@return integer
---@return any ...
function game._0x739CE144D3B98AE5(p0) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 number
---@param p3 integer
---@param p4 number
---@param p5 number
---@param p6 number
function game._0x73AF5F856B551240(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 integer
function game._0x73B63EE760593425(p0) end

---@param p0 malice.Thing
function game._0x73BC36E97F8814A2(p0) end

---@param p0 any
---@param p1 integer
---@return any ...
function game._0x73D9CF64D8561193(p0, p1) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x73E57080F44AEB90(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x73ECAFC5B85FCEBB(p0) end

---@param p0 integer
---@return malice.Thing
function game._0x73F8039A431D57CB(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x744F16C49CD74411(p0) end

---@param p0 any
---@param p1 number
---@param p2 boolean
---@param p3 integer
---@return any ...
function game._0x74747C1F19CCFE39(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x74D8C81302912328(p0, p1, p2) end

---@param p0 any
---@return any ...
function game._0x74EC2C525D399F5C(p0) end

---@param p0 integer
---@return integer
function game._0x750584A25925483D(p0) end

---@param p0 malice.Thing
function game._0x75136DAA2702537E(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 malice.Thing
function game._0x75302E20B47E958F(p0, p1, p2) end

function game._0x753BCCE42C0D4080() end

---@param p0 malice.Thing
function game._0x754907DB6142CB6A(p0) end

---@param p0 integer
---@param p1 integer
function game._0x75549F1970AC6ACD(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 boolean
function game._0x75799611F6C92911(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x7582F73F5741F1F4(p0, p1) end

---@param p0 integer|string
---@param p1 integer
---@return boolean
function game._0x75E00FA63758A428(p0, p1) end

---@param p0 malice.Thing
function game._0x75EDE2B7C4BC2672(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0x7615D0A185F4B2AC(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x763A381E2860FF6B(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x76570C38C86DF1F3(p0, p1) end

---@param p0 malice.Thing
function game._0x765B9BD2CFF1E0E3(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 malice.Thing
function game._0x765EEACC6CBCDD50(p0, p1, p2) end

---@param p0 malice.Thing
function game._0x769471CF0B53E802(p0) end

---@param p0 integer|string
---@param p1 any
---@return any ...
function game._0x76964E85722C83E5(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
---@param p3 integer
---@param p4 integer
function game._0x76FB2BE168F4C794(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 malice.Vec
function game._0x77105413AE30A73F(p0, p1, p2, p3) end

---@param p0 any
---@return any ...
function game._0x7719EC1FF42C12B8(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x772D41C89A888352(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer|string
---@param p3 integer
---@param p4 boolean
function game._0x7732FA1794976637(p0, p1, p2, p3, p4) end

---@param p0 integer|string
---@param p1 integer
---@return integer
function game._0x77594609CC7DA58C(p0, p1) end

---@param p0 malice.Thing
function game._0x77C9FD563BA89632(p0) end

---@param p0 integer|string
function game._0x77ED75D81388E968(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x7880016D630AF556(p0, p1) end

---@param p0 integer
---@param p1 boolean
---@return boolean
function game._0x7889750644D82A6E(p0, p1) end

---@param p0 integer
---@return number
function game._0x78981250A8645F75(p0) end

---@param p0 integer
---@return integer
function game._0x78C1E91A6EC215A7(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._0x78E49D9AE5D899D9(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 any
---@return boolean
---@return any ...
function game._0x78E8893BD9BFBF72(p0, p1, p2) end

---@return integer
function game._0x78F783259F24AAFF() end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0x790A5E6474E3089F(p0, p1) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x790B3ACEB11C5D0E(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0x7924F9AB59D03AFB(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x79532B92071E7FE2(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 number
function game._0x796B354617DD1CEB(p0, p1, p2) end

---@param p0 any
---@param p1 any
---@return any ...
function game._0x7974A009B6EC32E0(p0, p1) end

---@return boolean
function game._0x7989721DEFD1FBB7() end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x79A0E2D3F1CB9FAA(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x79CE36F6A8616FA2(p0, p1) end

---@param p0 integer|string
---@param p1 integer
---@return boolean
function game._0x79E95F6C9DC103FC(p0, p1) end

---@param p0 integer
---@param p1 boolean
---@param p2 boolean
---@return boolean
function game._0x7A04DDFF3F92707F(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x7A09D1B9D71BABC0(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0x7A3440DE25F038B4(p0, p1) end

---@param p0 integer
---@param p1 any
---@param p2 any
---@return boolean
---@return any ...
function game._0x7A514E53A338357C(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
---@return boolean
function game._0x7A6B9C85D0AEC247(p0, p1, p2) end

---@param p0 integer|string
---@param p1 integer
---@return malice.Thing
function game._0x7A7272897F7E8A4B(p0, p1) end

---@param p0 integer
function game._0x7AB3709D6F72B48D(p0) end

---@return integer
function game._0x7ADC4412C0653115() end

---@param p0 malice.Thing
---@return boolean
function game._0x7AE4A5CBB10B55CC(p0) end

---@param p0 integer
function game._0x7AF79158288C46A1(p0) end

---@return integer
function game._0x7B0EB0FC814EBD45() end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
function game._0x7B2271320C996713(p0, p1, p2) end

---@param p0 malice.Thing
---@return integer
function game._0x7B4F18B61EF608EC(p0) end

---@param p0 any
---@return any ...
function game._0x7B6347106A32EFAD(p0) end

---@param p0 any
---@return any ...
function game._0x7B825B109C4BF96D(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x7B8DBF7F6AEE79ED(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x7B979FB614C5499E(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0x7BAA80094083D246(p0, p1) end

---@param p0 integer
---@param p1 malice.Thing
function game._0x7BC0BE6506CAE7AA(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@return boolean
function game._0x7BC29BDDF6231CC4(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 boolean
function game._0x7BD652D27F35005D(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@param p2 any
---@param p3 boolean
---@return integer
---@return any ...
function game._0x7BF16C28C4E2235D(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
---@param p2 integer|string
---@return integer
function game._0x7BF294AA422DDE1A(p0, p1, p2) end

---@param p0 any
---@return integer
---@return any ...
function game._0x7C18D4585F0BA630(p0) end

---@param p0 integer
function game._0x7C2BA845220BDA2D(p0) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 integer
function game._0x7C3F6121E0BB481D(p0, p1, p2) end

---@param p0 malice.Thing
---@return integer
function game._0x7C4A420DE0927E91(p0) end

---@param p0 integer|string
---@param p1 integer
---@param p2 boolean
---@return boolean
function game._0x7C576EEA9CAD3220(p0, p1, p2) end

---@param p0 any
---@param p1 integer
---@return any ...
function game._0x7C6034E238A3B554(p0, p1) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@return integer
---@return any ...
function game._0x7C6958A17E7DE0FA(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game._0x7CB0E71ADB135764(p0) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@return integer
---@return any ...
function game._0x7CB2C44217AD78A0(p0, p1, p2) end

---@param p0 integer|string
---@param p1 boolean
function game._0x7CCAEC052B6D8675(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
function game._0x7CD027BC15860A21(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game._0x7CF9727F0F8AE43A(p0, p1) end

---@param p0 any
---@return any ...
function game._0x7D23A5EF4A67E1DF(p0) end

---@param p0 integer|string
---@param p1 any
---@return any ...
function game._0x7D3B78487CB9A23B(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
---@param p3 boolean
---@param p4 boolean
---@param p5 malice.Thing
---@param p6 integer
function game._0x7D6D6C67FD875D32(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
function game._0x7D8E439A8AB6C83D(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x7D90D2B4E5F7B682(p0, p1) end

---@param p0 integer
---@return boolean
function game._0x7DA0B9A687078D28(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 integer
function game._0x7DA10FE89C13A666(p0, p1, p2, p3) end

---@param p0 integer|string
---@param p1 any
---@return any ...
function game._0x7DD4B79896E5E480(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x7E4128590A47CC92(p0) end

---@param p0 integer
---@param p1 integer
function game._0x7E522A2A9192BA71(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._0x7E61DEB7D20A1709(p0, p1) end

---@return boolean
function game._0x7E8A1661E70C1641() end

---@param p0 integer
function game._0x7E91805A03AEDDFF(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
function game._0x7E9A4699512D1E93(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0x7EB4D8252084C7E1(p0, p1) end

---@param p0 integer
---@return integer
function game._0x7ED12AA35AEFA0C9(p0) end

---@param p0 integer
---@param p1 integer
---@return malice.Thing
function game._0x7EE9354ECFC00A3E(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 any
---@return boolean
---@return any ...
function game._0x7F0389929C8724FE(p0, p1, p2) end

---@return integer
function game._0x7F5ACEFFA35F1771() end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@param p3 integer
---@return integer
---@return any ...
function game._0x7F60561B4C0BEB25(p0, p1, p2, p3) end

---@param p0 malice.Vec
---@param p1 integer|string
---@return boolean
function game._0x7F9AA9034D23A7FB(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
---@param p3 any
---@param p4 boolean
---@param p5 any
---@param p6 integer
---@return integer
---@return any ...
function game._0x8028290CFD9E5C58(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
---@param p3 boolean
---@return integer
function game._0x8028CA454FC6BBFA(p0, p1, p2, p3) end

---@param p0 boolean
function game._0x803612909A30AB6B(p0) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0x805257DB900F3DE4(p0, p1) end

---@param p0 malice.Thing
function game._0x807374B2B1D90EDE(p0) end

---@param p0 integer
---@param p1 integer
function game._0x8077C1877E7F2923(p0, p1) end

---@param p0 any
---@return integer
---@return any ...
function game._0x8087DCA1216118D5(p0) end

---@param p0 any
---@return integer
---@return any ...
function game._0x808D0C83BECE7ACE(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
---@return boolean
function game._0x80B98DC511564F4E(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x80EDDF9E68B3948F(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x80FBAA671CCD5F19(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0x8110F5FB7875F2D7(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return malice.Thing
function game._0x81117D3AD6C08F2B(p0, p1) end

---@param p0 integer
function game._0x813BB26FB97959B2(p0) end

---@param p0 integer
---@param p1 any
---@param p2 boolean
---@return integer
---@return any ...
function game._0x816B3FF0E9A2B799(p0, p1, p2) end

---@param p0 integer
function game._0x81713D36EB4F689D(p0) end

---@param p0 integer
---@return boolean
function game._0x81AEDAEBE1CCA948(p0) end

---@param p0 integer
---@param p1 boolean
function game._0x81B7D300CAD6E34D(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0x81BB2A5FADF18311(p0) end

---@param p0 any
---@return any ...
function game._0x81C0D8996594720F(p0) end

---@param p0 integer
---@return boolean
function game._0x81CFD7C096D67A69(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 malice.Vec
function game._0x81DAE8386FD92B07(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x81EB895A8F9063D0(p0, p1, p2) end

---@param p0 integer|string
---@param p1 malice.Vec
---@param p2 malice.Vec
---@param p3 integer|string
---@param p4 integer
---@param p5 integer
---@param p6 boolean
---@param p7 any
---@param p8 integer
---@param p9 number
---@param p10 malice.Thing
---@param p11 integer
---@return malice.Thing
---@return any ...
function game._0x81F5674876E7FB8D(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11) end

---@param p0 malice.Vec
---@param p1 integer
---@return boolean
function game._0x81FC72D73621E286(p0, p1) end

function game._0x8220BB95272A44A8() end

---@param p0 integer
function game._0x823DB679CC044A99(p0) end

---@param p0 integer|string
function game._0x82858323ADB3CCB8(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0x828B505A3C543043(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0x8292BC7DDD7DFB5C(p0, p1) end

---@param p0 integer
---@param p1 boolean
function game._0x82A28379F1D6C35F(p0, p1) end

---@param p0 integer
---@return integer
function game._0x82C12348BE8EF532(p0) end

---@param p0 integer|string
---@param p1 integer|string
---@param p2 integer
---@return boolean
function game._0x82C436D9CF2D9600(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 malice.Thing
function game._0x82DF070BC4BF6B97(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@return integer
function game._0x8322B5196D98C143(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x83425A3D6CC38D18(p0, p1) end

---@param p0 any
---@param p1 integer
---@param p2 integer
---@return boolean
---@return any ...
function game._0x8355B9036B837360(p0, p1, p2) end

---@param p0 any
---@return integer
---@return any ...
function game._0x8358A8449AB90357(p0) end

---@param p0 integer
function game._0x8362737567DEB4D1(p0) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0x83680C18D6BD6BBF(p0, p1) end

---@param p0 any
---@return any ...
function game._0x839E2CE34F6E837D(p0) end

---@param p0 integer
---@param p1 integer
function game._0x83B0DF0FFCBE9C28(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x83EC5DAEB55542D8(p0, p1) end

---@param p0 integer
---@return integer
function game._0x842F0FB46148CDC9(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
function game._0x8453F121B238CB53(p0, p1) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x8459F1A210ACB326(p0, p1) end

---@return boolean
function game._0x84760FFBBA83E5AF() end

---@param p0 boolean
function game._0x848A876352892F16(p0) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0x8494376A48A2BF5C(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x84A34B66F4F04D1E(p0, p1) end

---@return boolean
function game._0x84CF02E7B3799D9D() end

---@param p0 integer
---@return integer
function game._0x84DF289BC5755C43(p0) end

---@param p0 any
---@return any ...
function game._0x8508E2CB3193B91F(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x850F4949D168964B(p0) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0x85225889AB617288(p0, p1) end

---@param p0 integer|string
---@param p1 malice.Thing
---@param p2 malice.Thing
---@param p3 integer|string
---@param p4 number
---@param p5 boolean
function game._0x8540D7475BA32A23(p0, p1, p2, p3, p4, p5) end

---@param p0 integer
function game._0x85681B14BD101642(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
function game._0x85733301156C236F(p0, p1, p2) end

---@param p0 boolean
function game._0x857775369522F3A0(p0) end

function game._0x85A10BF3EBDBDE7A() end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return malice.Thing
function game._0x85AE99BD03132B2C(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@param p4 any
---@return boolean
---@return any ...
function game._0x85D9F0FEF9001AA5(p0, p1, p2, p3, p4) end

---@param p0 boolean
---@param p1 number
---@param p2 number
function game._0x85DD325BCE8D9E28(p0, p1, p2) end

---@param p0 integer
---@return integer
function game._0x85F32F00ECA27047(p0) end

---@param p0 any
---@return any ...
function game._0x85F3D981AA4FEC6E(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x8618285D86AEC909(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0x8637ED34701B9A10(p0, p1) end

---@param p0 integer
---@param p1 malice.Thing
function game._0x86627FEF930149FE(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
function game._0x8667064CC3AD657D(p0, p1, p2) end

function game._0x868B9264EC2C9BAA() end

---@param p0 malice.Thing
---@return integer
function game._0x869C1F4818C690F1(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 malice.Thing
function game._0x86C2F731EA528E4D(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x86D46EAE7127A875(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return malice.Vec
function game._0x86E980AF00D63A34(p0, p1, p2) end

---@param p0 integer
---@param p1 boolean
function game._0x86F40BC640AB7F07(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x86F7B27E53A30C34(p0, p1) end

---@param p0 integer
---@return integer
function game._0x873F10C9063A3585(p0) end

---@param p0 integer
---@param p1 boolean
function game._0x87417DE2610632F0(p0, p1) end

---@param p0 integer
---@return number
function game._0x874FA571DF2E3C4B(p0) end

---@param p0 integer
function game._0x878D83ABCF43CA9F(p0) end

---@param p0 integer
---@param p1 integer
function game._0x8790E747CED66069(p0, p1) end

---@param p0 malice.Thing
function game._0x879D40B162C2AFA6(p0) end

---@param p0 any
---@param p1 any
---@return integer
---@return any ...
function game._0x87B39BF60F47B847(p0, p1) end

---@param p0 any
---@return any ...
function game._0x8800EF23D36DDD49(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return integer
function game._0x8822848B713C385E(p0, p1) end

---@param p0 integer
---@return number
function game._0x8831E3130CC3E2F3(p0) end

---@param p0 any
---@return malice.Thing
---@return any ...
function game._0x884A4CF4F8B77332(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0x8852786E0E699005(p0, p1) end

---@param p0 integer
---@return integer
function game._0x8869149D210074DD(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x88C196C67D49FB05(p0, p1) end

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
---@return any ...
function game._0x88DEDACFB3A4908C(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13) end

---@param p0 integer
function game._0x88FE6F8BBBDA6E46(p0) end

---@return integer
function game._0x890F22D957C86D4B() end

---@param p0 malice.Vec
---@param p1 integer
function game._0x8935AEE02C9B7EE4(p0, p1) end

---@return boolean
function game._0x895D8AE7D61C50ED() end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x895DCFB4698674C9(p0, p1) end

---@param p0 integer
---@return boolean
function game._0x898283EB3310D61C(p0) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0x89A26B655BE4EE2C(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x89BDC75BE9528797(p0, p1) end

---@param p0 malice.Thing
function game._0x89D1EBF498A64119(p0) end

---@param p0 malice.Vec
---@param p1 malice.Vec
---@param p2 boolean
---@param p3 boolean
---@param p4 boolean
---@param p5 boolean
---@param p6 boolean
---@param p7 malice.Thing
---@param p8 boolean
---@return boolean
function game._0x89DB83537C66BE27(p0, p1, p2, p3, p4, p5, p6, p7, p8) end

---@param p0 integer
---@param p1 boolean
---@return integer
function game._0x89DBDF4C7826D5EE(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0x89E617DC04FBE9CF(p0, p1) end

---@param p0 integer
---@return integer
function game._0x89ED4E3CEB6ADDBD(p0) end

---@param p0 malice.Thing
function game._0x8A0947B3918CD635(p0) end

function game._0x8A1A5522F534D835() end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 boolean
---@param p3 boolean
---@param p4 boolean
---@param p5 number
function game._0x8A3BB2FCB3507760(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0x8A6F13E7CB1538E6(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x8A9EF83DB9739893(p0, p1) end

---@param p0 integer|string
---@param p1 integer
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 any
---@return any ...
function game._0x8AA8F2901B2AADEC(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x8AC5E6383DD0BCAC(p0, p1) end

---@param p0 integer
function game._0x8AD855D3DD3A1589(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x8AE0D845F1506E70(p0) end

---@param p0 integer
---@return integer
function game._0x8AF34C79C135154E(p0) end

---@param p0 malice.Thing
function game._0x8AFBFE47C719B4D7(p0) end

---@param p0 any
---@param p1 any
---@param p2 any
---@param p3 integer
---@param p4 integer
---@param p5 malice.Thing
---@param p6 boolean
---@return boolean
---@return any ...
function game._0x8B0CFD21E25B51C4(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 any
---@param p1 integer
---@return any ...
function game._0x8B6E7A69382F1CE0(p0, p1) end

---@param p0 integer
function game._0x8B892584415E06FD(p0) end

---@param p0 integer
---@return integer
function game._0x8B8AE2175CD2651A(p0) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 integer
function game._0x8B9AAE89F3C6D24C(p0, p1, p2) end

---@param p0 integer
---@return boolean
function game._0x8BA6C1B45C849525(p0) end

---@param p0 integer|string
---@param p1 integer|string
---@param p2 integer
---@param p3 any
---@param p4 integer
---@return integer
---@return any ...
function game._0x8BA8C1C246006184(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x8BAF5C1B28EA8D8D(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 integer
function game._0x8BB3AB79D08FB71F(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 boolean
---@param p2 integer
function game._0x8BC6A2173E689D38(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0x8BEF648E427E71EE(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x8C17104C8C667C32(p0, p1, p2) end

---@param p0 integer
function game._0x8C2CE1A84EECE381(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@return integer
function game._0x8C2E59018695AB61(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x8C34ACCDBCC0A7F5(p0, p1) end

---@param p0 integer
function game._0x8C39ACC2F779164D(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x8C3B1C2AAB1A95DF(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Thing
---@param p3 integer
---@param p4 integer|string
---@param p5 integer
function game._0x8C75F7D783AEE16E(p0, p1, p2, p3, p4, p5) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 number
---@param p3 integer
---@param p4 integer
---@param p5 integer
---@param p6 boolean
---@return integer
function game._0x8C811EE775562FF5(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 integer
---@param p1 integer
function game._0x8CABC09D884F1D98(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 integer
---@return boolean
---@return any ...
function game._0x8CB2BC12796D1755(p0, p1, p2) end

---@param p0 malice.Thing
function game._0x8CE5AE8F25EDCFF7(p0) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x8D0258883745CB4F(p0, p1) end

---@param p0 integer
---@return integer
function game._0x8D0C84EEE94B8C82(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x8D195A833E7B9681(p0) end

---@param p0 malice.Vec
---@param p1 integer
---@param p2 any
---@param p3 integer
---@return integer
---@return any ...
function game._0x8D383C0A47FA2ECC(p0, p1, p2, p3) end

---@param p0 any
---@param p1 any
---@param p2 integer
---@return integer
---@return any ...
function game._0x8D3BF9249A7145EE(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x8D4C9CA7B13B15D0(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@param p3 integer
---@return integer
---@return any ...
function game._0x8D57FCA15522B1C4(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._0x8D7996B61B2A921B(p0, p1) end

---@param p0 any
---@return integer
---@return any ...
function game._0x8D79ED3867FA90AD(p0) end

---@param p0 integer
function game._0x8D7FC24751107432(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@param p3 integer
---@return boolean
---@return any ...
function game._0x8D855A807AA0B5BB(p0, p1, p2, p3) end

---@param p0 integer
---@return integer
function game._0x8D85DF810E9C5634(p0) end

---@param p0 number
function game._0x8D8F3FA93F9BF140(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
---@return boolean
function game._0x8DB981B67C2A6B29(p0, p1, p2) end

---@param p0 integer
---@return integer
function game._0x8DF6C5F2C685DE34(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0x8E362010C40045F2(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game._0x8E6BEA54E2E4BB72(p0) end

---@param p0 integer
function game._0x8E7C399BC0AADA18(p0) end

---@param p0 any
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 any
---@param p6 integer
---@param p7 boolean
---@return any ...
function game._0x8E837F46F857E020(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x8E92571EF628502C(p0, p1) end

---@param p0 integer
---@return boolean
function game._0x8EB367D7044B2F79(p0) end

---@param p0 integer
---@return integer
function game._0x8EF2A9CC2B86553B(p0) end

---@param p0 integer
---@return number
function game._0x8F093A0F13461EC2(p0) end

---@param p0 malice.Thing
---@return integer
function game._0x8F48D5374B35B565(p0) end

---@param p0 integer
---@param p1 number
function game._0x8F569CB89CA9B778(p0, p1) end

---@param p0 any
---@return any ...
function game._0x8F6C949BE6E14A40(p0) end

---@param p0 any
---@param p1 any
---@param p2 any
---@return boolean
---@return any ...
function game._0x8FA3EB75D0CF4B5B(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@param p3 integer
---@return boolean
---@return any ...
function game._0x8FB1D17D678986D9(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@param p3 integer
---@return boolean
---@return any ...
function game._0x8FC37BBA67E67836(p0, p1, p2, p3) end

---@param p0 integer|string
---@param p1 integer|string
---@return boolean
function game._0x8FDF54E53E8E7186(p0, p1) end

---@param p0 integer
function game._0x8FED2AE3D1F94C3E(p0) end

---@param p0 integer
---@return integer
function game._0x8FEF5D9811B475D3(p0) end

---@param p0 malice.Thing
function game._0x9016459C981FF906(p0) end

---@return integer
function game._0x9021C1961FBF4B10() end

---@param p0 number
function game._0x903D65451CCA559A(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x9057E2A16DD88D98(p0, p1) end

---@param p0 any
---@param p1 any
---@return any ...
function game._0x9069370E191C5863(p0, p1) end

---@param p0 integer
---@return boolean
function game._0x908357481A817D45(p0) end

---@return boolean
function game._0x9083BA7FACB63D4C() end

---@param p0 malice.Thing
function game._0x908FD97ABB8ECB62(p0) end

---@param p0 malice.Thing
function game._0x90AC4FB7C2836E4D(p0) end

---@param p0 any
---@return any ...
function game._0x90AF79FF69428A0E(p0) end

---@param p0 integer
---@return integer
function game._0x90B4E77CC07D8C75(p0) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x90D0F9EF97816486(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0x912443527F91A3A9(p0, p1) end

---@param p0 integer
---@param p1 any
---@param p2 any
---@return boolean
---@return any ...
function game._0x9149E478C9BDF1F4(p0, p1, p2) end

---@param p0 integer
function game._0x9153EDBE7629FB58(p0) end

---@param p0 integer
---@param p1 integer|string
function game._0x916477ADD9DAFE41(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@return integer
function game._0x916768C5DC5526AD(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return malice.Thing
function game._0x9170E0AFEAD12E4A(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
function game._0x91753F641F5D1848(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
---@return boolean
function game._0x91C24DBF39E12254(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game._0x91C3DD274DB23C2B(p0) end

---@return boolean
function game._0x91C7DC428878E14F() end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 integer
function game._0x91C88489A4B3C205(p0, p1, p2) end

---@return integer
function game._0x92024E199580110E() end

---@param p0 integer
---@param p1 boolean
---@param p2 boolean
---@param p3 boolean
---@return number
function game._0x920A74A242761CEA(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x920EFDFEADD08B9C(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x921B8B8F86AFFA74(p0, p1) end

---@param p0 integer
function game._0x92401802BD470FED(p0) end

---@param p0 integer
---@param p1 integer
---@return malice.Thing
function game._0x924D50736A78FDA3(p0, p1) end

---@param p0 any
---@return any ...
function game._0x925DAE1ED40BB5A1(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@param p4 malice.Thing
function game._0x926CFE74D7BCB3C4(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x9280FD4026166EFA(p0, p1) end

---@param p0 any
---@return integer
---@return any ...
function game._0x92C37C7C312577E2(p0) end

---@return integer
function game._0x92C93F43E72CA7D7() end

---@param p0 integer|string
---@param p1 integer|string
---@param p2 any
---@return boolean
---@return any ...
function game._0x92CC222DF2B386FC(p0, p1, p2) end

---@param p0 integer
function game._0x92F2DD116F2B61B8(p0) end

---@param p0 any
---@return any ...
function game._0x931FB9A64F52A3C5(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x93245F0797E99747(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0x9329D1192BF3BB2D(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 number
---@param p3 integer
---@param p4 number
---@param p5 number
---@param p6 number
function game._0x9347F6ECD4C10884(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0x9385820775FF5704(p0, p1) end

---@param p0 integer|string
---@param p1 integer|string
---@return boolean
function game._0x93A628ADC1909628(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x93AB182059BE0264(p0, p1) end

---@param p0 integer
function game._0x93ABE68735F453C8(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
---@return number
function game._0x93C629215C54A852(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game._0x93CA7214A2F6FBF2(p0, p1) end

---@param p0 malice.Thing
---@return number
function game._0x93D7D93C96518E53(p0) end

---@return integer
function game._0x93E605BB2CA1AE3F() end

---@param p0 integer
function game._0x93E73E756813D1D1(p0) end

---@param p0 integer
function game._0x9477CE7F7543E254(p0) end

---@param p0 integer
---@return boolean
function game._0x948B09AA2AC2853C(p0) end

---@param p0 integer
---@return integer
function game._0x9490C558468C28BD(p0) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0x94A25E5BB1EDF88E(p0, p1) end

---@param p0 integer
function game._0x94A74E5AE05FE832(p0) end

---@param p0 integer
---@return number
function game._0x94EEF9AB986182A1(p0) end

---@param p0 integer
---@param p1 malice.Vec
---@return integer
function game._0x9504A68AF6E55DAB(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0x9537FF710F2109A1(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0x954E99E9B5AD21EC(p0) end

---@param p0 integer
---@return boolean
function game._0x9552894B7CC68A7F(p0) end

---@param p0 malice.Thing
function game._0x95FBCAB45144FE29(p0) end

---@param p0 integer
---@return integer
function game._0x9608BA7361EBD265(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 malice.Thing
---@param p3 integer
---@param p4 integer|string
function game._0x9610BF2F2B098A0D(p0, p1, p2, p3, p4) end

function game._0x96291E167A78F88C() end

---@param p0 integer
---@return boolean
function game._0x964673CA0A45364F(p0) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 malice.Vec
function game._0x9649072BAF011119(p0, p1, p2) end

---@param p0 integer
function game._0x965193DF5816D9E3(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@param p4 malice.Thing
function game._0x9666E63C9AF239FB(p0, p1, p2, p3, p4) end

---@param p0 integer|string
---@param p1 integer
function game._0x967A55034874451C(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 any
---@param p6 any
---@param p7 any
---@return any ...
function game._0x96963E57B68D659A(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._0x969EC4B3DBF5952A(p0, p1) end

---@return malice.Thing
function game._0x96B4308CDB2AFE46() end

function game._0x96C64CAEA84EF45C() end

---@param p0 integer
---@return boolean
function game._0x96D7EF6B315A0371(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x96E960A6566F49B5(p0, p1) end

---@param p0 integer|string
function game._0x96EBBC979964A1E8(p0) end

function game._0x96ECCB0515355B5A() end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
---@return boolean
function game._0x96F1441FCF093B9A(p0, p1, p2) end

---@param p0 integer
function game._0x970900E5BAE85721(p0) end

---@param p0 integer
function game._0x971B9E922E84EFBD(p0) end

---@return integer
function game._0x973D9118C2C1C3D6() end

---@param p0 integer
---@param p1 integer
function game._0x9742203B2FF3D67C(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game._0x975A19DEEE7F7124(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._0x977B4F1DC245AD87(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0x97A08EC5E58CA267(p0, p1, p2) end

---@param p0 integer
---@return integer
function game._0x97A19F4DC914609B(p0) end

---@return integer
function game._0x97A994169AF43049() end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0x97C581BE878EAE8C(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0x97EAFF1094810C75(p0, p1) end

---@return boolean
function game._0x97EEEEFD6783B02A() end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x97EF00AE2929FDB1(p0, p1) end

---@param p0 any
---@return integer
---@return any ...
function game._0x980649006A81A193(p0) end

---@return integer
function game._0x9816D9FFE7914407() end

---@param p0 integer
---@return integer
function game._0x9818AC1135F0161E(p0) end

---@param p0 integer
---@return boolean
function game._0x985F76BAEAD4B959(p0) end

---@param p0 integer
---@param p1 integer
function game._0x98681D8AAD9781C2(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0x9873BFAF9451F639(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x9887ABBBBA8F8913(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@param p3 integer
---@return boolean
---@return any ...
function game._0x989C88F1B5DBE932(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game._0x98D2B14C164B654D(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0x98D4E85898651331(p0, p1, p2) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 malice.Vec
---@param p3 number
---@param p4 boolean
---@param p5 boolean
---@param p6 boolean
---@param p7 boolean
---@param p8 integer
---@return integer
function game._0x98DF1D7AC33CD18C(p0, p1, p2, p3, p4, p5, p6, p7, p8) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0x9904591EFCC89B2E(p0, p1) end

---@return integer
function game._0x9914C97A3B571487() end

---@param p0 integer
---@param p1 integer
---@param p2 malice.Vec
---@param p3 malice.Vec
---@param p4 malice.Vec
---@param p5 number
---@param p6 number
---@param p7 number
---@param p8 boolean
function game._0x992FCF3F04AF2EBD(p0, p1, p2, p3, p4, p5, p6, p7, p8) end

---@param p0 integer|string
---@param p1 integer
function game._0x994D249873256FCA(p0, p1) end

---@param p0 integer
---@param p1 number
---@param p2 any
---@param p3 any
---@return boolean
---@return any ...
function game._0x996762451A138FFA(p0, p1, p2, p3) end

---@param p0 malice.Thing
function game._0x9969DAA0EF7B46F3(p0) end

---@param p0 integer
---@param p1 integer
function game._0x998A94AA11CD5714(p0, p1) end

---@param p0 integer
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@return integer
---@return any ...
function game._0x99933F39324E25B7(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x99AD1AF85893C271(p0, p1) end

---@param p0 number
function game._0x99B14885FE70BBDB(p0) end

---@param p0 malice.Thing
function game._0x99C31C733F25BFC5(p0) end

---@param p0 integer|string
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@param p4 integer
---@param p5 boolean
function game._0x9A32FF9998EAE7BC(p0, p1, p2, p3, p4, p5) end

---@param p0 integer
---@return boolean
function game._0x9A57564FCCB72942(p0) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0x9A7476CB0B95515E(p0, p1) end

---@param p0 integer
function game._0x9A7EE6A1D6661AD0(p0) end

---@param p0 integer
---@param p1 number
---@return number
function game._0x9A87E367ADB62BA4(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0x9AB9EA8A6F0865EC(p0) end

---@param p0 integer
---@return boolean
function game._0x9AC287AEF48E7994(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x9AC9E12458B86049(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@return boolean
function game._0x9AD9ECF1F2C77EED(p0, p1, p2) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 any
---@return any ...
function game._0x9B10D2F10DC7C11E(p0, p1, p2) end

---@param p0 integer
function game._0x9B1C7A04C6E4296C(p0) end

---@param p0 boolean
function game._0x9B59BE8D75811EA2(p0) end

---@param p0 integer
function game._0x9B600506AF390D26(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._0x9B68CBAF97FBC591(p0, p1) end

---@param p0 any
---@param p1 any
---@param p2 integer
---@return any ...
function game._0x9B712EB409038D31(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 integer|string
---@param p3 boolean
---@return any ...
function game._0x9BAAB367846C7BE1(p0, p1, p2, p3) end

---@return boolean
function game._0x9BBE0965B5E99A20() end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x9BD692EF6B654CDC(p0, p1, p2) end

---@param p0 integer
---@return boolean
function game._0x9BD7612F1564857B(p0) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 any
---@param p3 integer
---@return malice.Thing
---@return any ...
function game._0x9BF5426069120B2A(p0, p1, p2, p3) end

---@param p0 integer
function game._0x9BFDBBCCD9146AD2(p0) end

---@param p0 boolean
function game._0x9C03F8DA7678F4D7(p0) end

---@param p0 integer|string
---@param p1 integer
function game._0x9C0B22273BD19545(p0, p1) end

---@param p0 boolean
function game._0x9C14A58ACAFF1F22(p0) end

---@param p0 integer
---@return boolean
function game._0x9C19A5E2E977D6C3(p0) end

---@param p0 integer
---@param p1 integer
function game._0x9C29E2041DC3644D(p0, p1) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0x9C2D28FB1F9C1F71(p0, p1) end

---@param p0 any
---@param p1 integer
---@return boolean
---@return any ...
function game._0x9C41AE345C272F36(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0x9C96C0E5219EB926(p0, p1) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 boolean
---@param p3 boolean
---@return integer
function game._0x9CC1940246AC4957(p0, p1, p2, p3) end

---@param p0 any
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 any
---@return any ...
function game._0x9CC36EC490BF8052(p0, p1, p2, p3, p4, p5) end

---@return boolean
function game._0x9CF6E8769F46145F() end

---@param p0 malice.Thing
---@return boolean
function game._0x9D116AD25640C507(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0x9D19D207FE70CF28(p0, p1) end

---@param p0 boolean
---@param p1 integer
function game._0x9D63480FCE794239(p0, p1) end

---@param p0 integer
function game._0x9D88EF5E0845B08C(p0) end

function game._0x9D9CD2CF2AE9AF0E() end

---@param p0 integer
---@param p1 malice.Thing
---@return integer
function game._0x9DBD999782D7B7F1(p0, p1) end

---@param p0 integer|string
---@param p1 malice.Thing
function game._0x9DBF793AA7A8D112(p0, p1) end

---@param p0 any
---@return boolean
---@return any ...
function game._0x9DD1D317E14F1501(p0) end

---@param p0 number
---@param p1 number
---@param p2 number
function game._0x9DE5429C2D9AB686(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 any
---@return boolean
---@return any ...
function game._0x9DF3B998E4196A44(p0, p1, p2, p3) end

---@param p0 boolean
function game._0x9E6374B199417259(p0) end

---@param p0 any
---@return integer
---@return any ...
function game._0x9E6D7DBA958A3325(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0x9E7143820E68C2C3(p0, p1, p2) end

---@param p0 integer
---@return boolean
function game._0x9E8EDC53B061C128(p0) end

---@return boolean
function game._0x9E97248D209BAC99() end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return integer
function game._0x9EB040991466AE6B(p0, p1, p2) end

---@param p0 integer|string
---@param p1 integer|string
---@param p2 integer
---@return boolean
function game._0x9ED008F5E359FFF8(p0, p1, p2) end

---@param p0 any
---@param p1 any
---@param p2 integer
---@param p3 malice.Thing
---@param p4 any
---@param p5 any
---@return any ...
function game._0x9ED8C3C3883D9C74(p0, p1, p2, p3, p4, p5) end

function game._0x9EFCFC119E5203FE() end

---@param p0 integer
---@return number
function game._0x9F04FC8DDB7DC4CA(p0) end

---@return boolean
function game._0x9F09554B2B2A8CCD() end

---@param p0 integer
---@param p1 malice.Vec
function game._0x9F0DA767C013CCBF(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
---@return boolean
function game._0x9F0E5AAAC37EC2B4(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0x9F1FFE9FE0A16300(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game._0x9F46BFABE7E1C7B9(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
function game._0x9F697509DF5DBD25(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0x9F82522B74A82A30(p0, p1) end

---@param p0 integer
function game._0x9F92467B100B1FDC(p0) end

---@param p0 any
---@return boolean
---@return any ...
function game._0x9FB305D8317CB29F(p0) end

---@param p0 integer
---@param p1 boolean
function game._0xA029F63007796864(p0, p1) end

---@param p0 integer|string
function game._0xA0384CDFEE91C91E(p0) end

---@param p0 malice.Thing
---@return integer
function game._0xA0567FFC02A30D36(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
function game._0xA07CFB5742F38176(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0xA090BB4E508ADB54(p0, p1) end

---@param p0 integer|string
---@param p1 boolean
---@param p2 boolean
---@param p3 boolean
---@param p4 any
---@param p5 integer
---@return integer
---@return any ...
function game._0xA0A1CFBB9A79C349(p0, p1, p2, p3, p4, p5) end

---@param p0 integer
function game._0xA0AE833CB17398C0(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 integer
---@param p3 number
---@param p4 integer
---@param p5 boolean
---@param p6 boolean
function game._0xA0B7BC9237C2D41B(p0, p1, p2, p3, p4, p5, p6) end

---@return boolean
function game._0xA0CB60782A68AC03() end

---@param p0 malice.Vec
---@param p1 number
---@param p2 boolean
---@param p3 boolean
---@param p4 boolean
---@param p5 any
---@param p6 any
---@return boolean
---@return any ...
function game._0xA0F855F83DB2884B(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 integer
function game._0xA13EF22DF0391F39(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xA1619DB3AB5B9C6B(p0, p1) end

---@param p0 any
---@param p1 boolean
---@param p2 integer
---@return any ...
function game._0xA1F27C0D57E673AA(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xA222228308F4B874(p0, p1) end

---@param p0 integer
function game._0xA23F519231AA0FDD(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xA27BA470752F9564(p0, p1) end

---@return number
function game._0xA2BA141A894AAF2E() end

---@param p0 integer
---@return integer
function game._0xA2BD4F18E965537B(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@return boolean
function game._0xA2DB9D3C520E55C6(p0, p1, p2) end

---@param p0 malice.Vec
---@param p1 integer
---@param p2 integer
---@return integer
function game._0xA329CEFA3BB3FA7B(p0, p1, p2) end

---@param p0 any
---@return any ...
function game._0xA35DCD7409FEFE79(p0) end

---@param p0 any
---@return number
---@return any ...
function game._0xA35FFAE3A19190C1(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xA39D75E25DCB8010(p0) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 integer
---@param p3 integer
---@param p4 integer
---@param p5 boolean
---@param p6 boolean
---@param p7 boolean
function game._0xA3A3D0595FE75ED1(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 malice.Vec
---@param p1 integer
---@return integer
function game._0xA3C873D702F76FFD(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xA3DD97FFE6B3D281(p0, p1) end

---@param p0 boolean
function game._0xA3F41E9C9B19696D(p0) end

---@param p0 integer|string
---@param p1 malice.Thing
function game._0xA3F8F2105652CAD0(p0, p1) end

---@return malice.Thing
function game._0xA411D12C1B516328() end

---@param p0 integer
---@return integer
function game._0xA41BBA6BCF0EC57E(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0xA427E8865CE9C046(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0xA438C806B972B667(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xA4426235FB123C00(p0) end

function game._0xA47B83E466CA7A14() end

---@param p0 integer
---@param p1 integer|string
---@return integer
function game._0xA484B343073ABC02(p0, p1) end

---@param p0 integer
---@param p1 any
---@param p2 any
---@param p3 boolean
---@param p4 any
---@param p5 integer
---@return integer
---@return any ...
function game._0xA490361132B4E30A(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@return boolean
function game._0xA4B340BDB0255DE6(p0) end

---@param p0 integer
function game._0xA5016779EEC949E3(p0) end

---@param p0 integer
function game._0xA515C2FD7B30A88F(p0) end

---@param p0 malice.Thing
---@return integer
function game._0xA536E843692D1ABF(p0) end

---@param p0 boolean
function game._0xA53751F6BC7AAB90(p0) end

---@param p0 number
---@param p1 number
function game._0xA5376627704B4511(p0, p1) end

---@param p0 any
---@return integer
---@return any ...
function game._0xA55825FFCF7E16EF(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 malice.Thing
---@param p3 boolean
---@param p4 boolean
function game._0xA5A37B524A8B714E(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 integer
---@return integer
function game._0xA5B2BE144B19336C(p0, p1) end

---@param p0 integer
---@return boolean
function game._0xA5D62948F380AB65(p0) end

---@param p0 integer
function game._0xA5DA8EB6B033F543(p0) end

---@param p0 any
---@param p1 any
---@return any ...
function game._0xA60E381EC1A27E66(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0xA63AF79C781BB541(p0, p1) end

---@param p0 any
---@param p1 integer
---@param p2 boolean
---@return any ...
function game._0xA63E7E095D355162(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 number
function game._0xA647587907CCC565(p0, p1) end

---@return malice.Thing
function game._0xA6519DD076800888() end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0xA68511918A064CEA(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 number
---@param p3 boolean
function game._0xA69487C411F10BD8(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xA695E3A53E47CFC5(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@param p3 boolean
function game._0xA69A47FF7FACE4E7(p0, p1, p2, p3) end

---@param p0 integer
---@return boolean
function game._0xA6B3CD9B125884DC(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xA6B7FAA17851B238(p0, p1) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0xA6F162820AC173A1(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0xA6F645B457C34993(p0, p1) end

---@param p0 integer
---@return number
function game._0xA738577037841648(p0) end

---@param p0 any
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 any
---@param p6 any
---@return any ...
function game._0xA752236B2DB6B400(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return boolean
function game._0xA76AA64F6CC38FB0(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0xA7C0B864E78AE16B(p0, p1) end

---@return malice.Thing
function game._0xA7C8BB82E66EA20D() end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer|string
---@param p3 integer
---@param p4 integer
---@param p5 malice.Thing
---@param p6 malice.Thing
---@param p7 integer|string
---@param p8 number
---@param p9 boolean
function game._0xA7EBF496566D6210(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0xA7FDE5C56C8ECF4A(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0xA84D8DCE8C50DBB3(p0, p1, p2) end

---@param p0 boolean
function game._0xA863083947C9A379(p0) end

---@param p0 boolean
---@param p1 integer
---@param p2 integer
function game._0xA87140F904F2F433(p0, p1, p2) end

---@param p0 any
---@return any ...
function game._0xA88707D5ED8AB5BA(p0) end

---@param p0 any
---@param p1 boolean
---@return any ...
function game._0xA8A34E5AC8A36D95(p0, p1) end

---@param p0 malice.Thing
function game._0xA8BD90BA1AD47A73(p0) end

---@param p0 integer
---@return boolean
function game._0xA8D6909BDF987ECD(p0) end

---@param p0 any
---@param p1 any
---@param p2 number
---@return any ...
function game._0xA8D808BA0CA20D9C(p0, p1, p2) end

---@return integer
function game._0xA8DEA12430B4DBDA() end

---@return boolean
function game._0xA927CEBDEDC50CFB() end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0xA94B764BC661FD57(p0, p1) end

---@param p0 integer
---@return integer
function game._0xA959FDDA343677C8(p0) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0xA95AF82C238B2A71(p0, p1) end

---@param p0 integer
function game._0xA99153DE76E59E09(p0) end

---@param p0 integer
---@return boolean
function game._0xA998F96C4C70F6A3(p0) end

---@param p0 any
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 any
---@param p6 any
---@param p7 any
---@return integer
---@return any ...
function game._0xA9B6118CA4C44E16(p0, p1, p2, p3, p4, p5, p6, p7) end

function game._0xAA022C2DAAC91D0E() end

---@param p0 any
---@return any ...
function game._0xAA05BD7BCC3E29C1(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xAA47986C76046EAA(p0, p1) end

function game._0xAA84235DDC85AA11() end

---@param p0 any
---@return integer
---@return any ...
function game._0xAA9383B0DA81FB6C(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._0xAAB2F810D2AA2CDC(p0, p1) end

---@param p0 integer
---@return boolean
function game._0xAAC8A97B64B0F9E2(p0) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@return integer
---@return any ...
function game._0xAACEC5D9D51B3526(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@return malice.Thing
function game._0xAAD84E6D43647EEB(p0, p1) end

---@param p0 integer
---@return boolean
function game._0xAAF5D19F69153025(p0) end

---@param p0 integer|string
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@return boolean
function game._0xAAFE785D7DF794DE(p0, p1, p2, p3) end

---@param p0 integer
---@return integer
function game._0xAB054F7E44472D20(p0) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0xAB0C12C0A0139DE5(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xAB22C6F2876507BD(p0) end

---@param p0 integer
function game._0xAB3E6B51C60B5BE5(p0) end

---@return boolean
function game._0xAB5BBB5919FF09E0() end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0xAB6E5C88EE520CAC(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game._0xAB7822DC01A10F2D(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0xABA16E88DDC31078(p0, p1) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0xABADDE9E489FCD2A(p0, p1) end

---@param p0 integer
---@return boolean
function game._0xABB2FEE2751F2952(p0) end

---@param p0 any
---@return integer
---@return any ...
function game._0xABC5EDE96572F653(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return integer
---@return any ...
function game._0xABF64623D443A26C(p0, p1) end

---@return integer
function game._0xAC1459FCF4E74606() end

---@param p0 malice.Thing
---@return boolean
function game._0xAC4B03AA1BBE659C(p0) end

---@param p0 any
---@param p1 any
---@param p2 any
---@param p3 any
---@return boolean
---@return any ...
function game._0xAC4B7EBCA298778F(p0, p1, p2, p3) end

---@param p0 integer|string
function game._0xAC5A626F2003C20A(p0) end

---@param p0 boolean
function game._0xAC69B7B41EFE003A(p0) end

function game._0xAC6DFA7D490B7DAE() end

---@return number
function game._0xAC6FA54338A21472() end

---@param p0 integer
function game._0xAC78197D136FD94B(p0) end

---@param p0 integer
---@return malice.Thing
function game._0xAC82BA573EF4F584(p0) end

---@param p0 integer
function game._0xAC9301077972357B(p0) end

function game._0xACE77ABDA781F87A() end

---@return boolean
function game._0xAD391AC84969651A() end

---@param p0 integer
---@return boolean
function game._0xAD3F87AD7F34AACB(p0) end

---@param p0 integer
---@param p1 integer
function game._0xAD448C4FA59E71C8(p0, p1) end

---@param p0 any
---@return any ...
function game._0xAD59FE9380432403(p0) end

---@param p0 integer
---@return integer
function game._0xAD5DE3C4D6CD6A2C(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0xADABD80B915ED8C2(p0, p1, p2) end

---@param p0 any
---@param p1 boolean
---@return any ...
function game._0xADC134C21B0AB75D(p0, p1) end

---@param p0 integer
---@return number
function game._0xADD262B0CC2E22FE(p0) end

---@param p0 integer
---@return integer
function game._0xADD7AE02C8476ACD(p0) end

---@param p0 integer
---@param p1 malice.Thing
---@return integer
function game._0xAE0CB4A1F40EDF81(p0, p1) end

---@param p0 any
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 any
---@return any ...
function game._0xAE27153E35C785F7(p0, p1, p2, p3, p4, p5) end

---@param p0 integer
---@param p1 integer
function game._0xAE2AA13AB3174218(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game._0xAE3B9966F92561B0(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 number
---@param p3 boolean
---@param p4 boolean
---@param p5 malice.Thing
---@param p6 integer
function game._0xAE3C5DD8D5A27CA5(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0xAE525813EE9C9927(p0, p1) end

---@param p0 number
---@param p1 number
function game._0xAE5F26A1F7F1B0E8(p0, p1) end

---@return integer
function game._0xAE754FE0CAE78C11() end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xAE84EAB9CE6D3355(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xAEAA97FF9C8439D2(p0, p1) end

function game._0xAEB8E37D5C576D96() end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
function game._0xAEE011216AFA9AF6(p0, p1, p2) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 malice.Vec
---@param p3 number
---@param p4 boolean
---@param p5 boolean
---@param p6 boolean
---@param p7 boolean
---@param p8 integer
---@return integer
function game._0xAEF262DAD70A4BA1(p0, p1, p2, p3, p4, p5, p6, p7, p8) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0xAEF2ADBC05DF3388(p0, p1) end

---@param p0 integer
---@return boolean
function game._0xAF10CDDE830690ED(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return boolean
function game._0xAF1936091C11044F(p0, p1, p2) end

---@param p0 integer
---@param p1 malice.Thing
---@return boolean
function game._0xAF373E716D510F6C(p0, p1) end

---@param p0 any
---@param p1 integer
---@return any ...
function game._0xAF864E5A1784B7A6(p0, p1) end

---@param p0 any
---@return boolean
---@return any ...
function game._0xAFA6B4522B4C26F0(p0) end

---@param p0 integer
---@param p1 boolean
function game._0xAFC818779E5946F7(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0xAFE15833077E8610(p0) end

---@param p0 integer
function game._0xAFEF6B9511D9DE3A(p0) end

---@param p0 boolean
function game._0xAFF208DDC8B4C431(p0) end

---@param p0 integer
function game._0xAFF59058E3078CB7(p0) end

---@param p0 any
---@return boolean
---@return any ...
function game._0xB012E921F1238E28(p0) end

---@param p0 integer
function game._0xB01C41F816321FF0(p0) end

---@param p0 integer
---@return integer
function game._0xB01E03C4CC699E96(p0) end

---@param p0 integer|string
---@param p1 boolean
function game._0xB055034BCD00FCF6(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return boolean
function game._0xB0584804833510A0(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
---@return integer
function game._0xB06B500DCD937238(p0, p1) end

---@param p0 any
---@return any ...
function game._0xB072DED4B6622B03(p0) end

---@param p0 integer
function game._0xB07552FE99D2DBBD(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0xB08642659114809D(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 malice.Thing
---@param p5 any
---@return any ...
function game._0xB0C7B08B39252AA9(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@return integer
function game._0xB0FD0B996326BA85(p0) end

---@param p0 integer|string
---@return boolean
function game._0xB10C245BE06C34AA(p0) end

---@param p0 any
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 any
---@return any ...
function game._0xB15D6906AA057EBD(p0, p1, p2, p3, p4, p5) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0xB16211843394CBCF(p0, p1, p2) end

---@param p0 malice.Vec
---@param p1 integer
---@return boolean
function game._0xB1753F84B3925BEB(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xB178F8B7600A064D(p0) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@return any ...
function game._0xB18B4F1089F9F7DD(p0, p1, p2) end

---@param p0 integer
---@return integer
function game._0xB1C45259EB284998(p0) end

---@param p0 boolean
function game._0xB1C4929E3F0CECF8(p0) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0xB1C514F4193141C0(p0, p1) end

---@param p0 any
---@return any ...
function game._0xB1F9F3E4F917063E(p0) end

---@param p0 integer
function game._0xB20705DDFA4B039A(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xB2170824FAB89C21(p0) end

---@param p0 integer
---@param p1 integer
function game._0xB21EAEECFFE1B337(p0, p1) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 integer
---@param p3 malice.Vec
---@param p4 malice.Thing
---@param p5 integer
---@param p6 number
function game._0xB2320252A44A6C95(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xB24186B0315E971B(p0, p1) end

---@param p0 integer
function game._0xB256518B77DAB261(p0) end

---@param p0 integer
---@param p1 boolean
---@return integer
function game._0xB26AD661DC03CFB8(p0, p1) end

---@param p0 any
---@return any ...
function game._0xB2880CF59A968B44(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xB2A7B40FB307E3DD(p0) end

---@param p0 integer
---@param p1 integer
function game._0xB2BE85D00ECEEAB4(p0, p1) end

---@param p0 integer
---@return number
function game._0xB2CAE6886EA68034(p0) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0xB2F58CB4F6B65D3B(p0, p1) end

---@param p0 malice.Thing
function game._0xB3184092721004CE(p0) end

---@param p0 any
---@return any ...
function game._0xB31A695CA55825E5(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
function game._0xB32331A3C746CB20(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xB333AB9E28861EC7(p0, p1) end

---@param p0 malice.Vec
---@param p1 number
function game._0xB3396977EDBC959E(p0, p1) end

---@param p0 integer
function game._0xB34477990F300C57(p0) end

---@param p0 integer
function game._0xB3482A05B38622A2(p0) end

---@param p0 integer
function game._0xB349B42239365CDF(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
---@return malice.Thing
function game._0xB35C06B9018A1F95(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@return boolean
function game._0xB385BE27CFC70B7A(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return boolean
function game._0xB3A33482906E998C(p0, p1, p2) end

---@param p0 integer|string
---@param p1 integer|string
---@param p2 integer
function game._0xB3B3ABAD40F11A62(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game._0xB3B4C0C5D125F2C1(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xB3E191FB51F0E95F(p0) end

function game._0xB3F14DF572966FCA() end

---@param p0 any
---@return any ...
function game._0xB3F48E673F454605(p0) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 integer
---@param p3 integer
---@return any ...
function game._0xB400FB7162A3A5BE(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 any
---@return malice.Thing
---@return any ...
function game._0xB4050785364D865A(p0, p1) end

---@param p0 integer
---@param p1 boolean
---@param p2 any
---@return any ...
function game._0xB42B7EB3D84B4BCD(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@param p3 boolean
---@param p4 boolean
---@param p5 boolean
---@return integer
function game._0xB436A07F7A99227E(p0, p1, p2, p3, p4, p5) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@param p3 integer
---@return integer
---@return any ...
function game._0xB43C52820BB931FC(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
function game._0xB43F5E0F3C2A7E5C(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xB462B7D1CCF5FD3E(p0) end

---@param p0 integer
---@param p1 integer
function game._0xB485741871C710D6(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xB48B18AC6B115480(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0xB48FBC6D23CF4507(p0, p1, p2) end

---@param p0 malice.Thing
---@return integer
function game._0xB4AE3238384F9D22(p0) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 number
---@param p3 boolean
function game._0xB4CE654F54B6E26B(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0xB4FC8C80A0C07ECD(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 any
---@return boolean
---@return any ...
function game._0xB508B6766FBBCC27(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xB50C7619AE6B8700(p0, p1) end

---@param p0 integer
function game._0xB51AA43C1C6F19CA(p0) end

---@param p0 malice.Thing
function game._0xB5420FA979ACD641(p0) end

---@param p0 malice.Thing
function game._0xB556764C21EF8306(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xB565357909C05D62(p0, p1) end

---@param p0 integer
---@return boolean
function game._0xB565F6212F904127(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xB574C7AA735A086D(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@param p4 any
---@return boolean
---@return any ...
function game._0xB5861D31A27F7772(p0, p1, p2, p3, p4) end

---@param p0 integer|string
---@param p1 integer
function game._0xB5B47C81DEFFDD2D(p0, p1) end

---@param p0 malice.Thing
function game._0xB5E624F346D66A30(p0) end

---@param p0 integer
---@param p1 number
---@return boolean
function game._0xB5F36A8274590B89(p0, p1) end

---@param p0 any
---@return any ...
function game._0xB632FA114CF4ED4F(p0) end

---@param p0 integer
---@return integer
function game._0xB649EB465F68C63D(p0) end

---@param p0 integer
---@param p1 any
---@param p2 boolean
---@return boolean
---@return any ...
function game._0xB64F9880642AC1D1(p0, p1, p2) end

---@param p0 integer|string
function game._0xB678156C2721AF31(p0) end

---@param p0 malice.Thing
---@return number
function game._0xB682036E53B403BE(p0) end

---@param p0 any
---@return any ...
function game._0xB69F133EADFB8D13(p0) end

---@param p0 any
---@return boolean
---@return any ...
function game._0xB6A97E8EE814A32A(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xB6B00B5C2A0CCECA(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 any
---@return any ...
function game._0xB6BD7F776A5B4AEC(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
function game._0xB6F2FCB5C3519AD7(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0xB701846E24BBE5E4(p0, p1) end

---@param p0 integer
function game._0xB73045758BE4BD10(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@param p3 integer
---@return integer
---@return any ...
function game._0xB776F68AB1521E6B(p0, p1, p2, p3) end

---@param p0 any
---@param p1 integer
---@return any ...
function game._0xB780F85471953647(p0, p1) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 integer|string
---@param p3 any
---@param p4 any
---@param p5 malice.Vec
---@param p6 malice.Thing
---@param p7 integer
---@param p8 number
---@return any ...
function game._0xB7A6FCE3C95BF442(p0, p1, p2, p3, p4, p5, p6, p7, p8) end

---@param p0 integer
---@return malice.Thing
function game._0xB7C49838D170D6A7(p0) end

---@return boolean
function game._0xB7F7404E9EBEE732() end

---@param p0 boolean
function game._0xB819FB65FCC30E80(p0) end

---@param p0 integer
---@return boolean
function game._0xB82973D8CEC7B558(p0) end

---@param p0 any
---@return any ...
function game._0xB82E05472CF0134E(p0) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0xB845C964C7984C2E(p0, p1) end

function game._0xB893D960C3B34F20() end

---@return integer
function game._0xB89BC0616F45DACC() end

---@param p0 any
---@return any ...
function game._0xB8A42C02BB9A3C2E(p0) end

---@param p0 integer|string
---@param p1 integer|string
---@param p2 boolean
function game._0xB8D9D4CC1D4995AA(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game._0xB8E5B1CB4CD9C024(p0, p1) end

---@param p0 integer|string
---@param p1 integer
---@param p2 integer
---@param p3 any
---@param p4 any
---@param p5 any
---@param p6 any
---@return any ...
function game._0xB8EC41AD9BE24AB8(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 integer
---@return integer
function game._0xB8F41C8FCC445A9F(p0) end

function game._0xB8FF9C2BD602D457() end

---@param p0 integer
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 malice.Thing
---@param p5 any
---@return any ...
function game._0xB900CCD4D815908B(p0, p1, p2, p3, p4, p5) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@param p3 boolean
---@param p4 malice.Thing
---@return any ...
function game._0xB9045DB19E7155F4(p0, p1, p2, p3, p4) end

---@param p0 any
---@return any ...
function game._0xB91544EC9476D61C(p0) end

---@param p0 integer
function game._0xB925DED879B99E58(p0) end

---@param p0 integer
---@return boolean
function game._0xB92BEDE7C6CCDCA1(p0) end

---@param p0 integer
function game._0xB953E92F0DCD3D3A(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xB9548C32BD16DC09(p0, p1) end

---@param p0 any
---@param p1 integer
---@return any ...
function game._0xB973BE8AF0D5B150(p0, p1) end

---@param p0 integer
function game._0xB9A521A73F697B8F(p0) end

---@param p0 malice.Thing
---@param p1 malice.Vec
---@param p2 number
---@param p3 boolean
function game._0xB9B374CC2F030170(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xB9CC3597CC6ED20C(p0, p1) end

---@param p0 integer|string
---@param p1 malice.Thing
---@return boolean
function game._0xB9CEA79AAB8FE916(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xB9F2DF547214DCD0(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xBA00E44BE991C666(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0xBA3C26DCA234FADA(p0, p1, p2) end

---@param p0 any
---@return any ...
function game._0xBA43A917EB3B7F52(p0) end

---@param p0 integer
function game._0xBA589ECC2CCB87A6(p0) end

---@param p0 integer
function game._0xBA72CB3202816A36(p0) end

---@param p0 any
---@return integer
---@return any ...
function game._0xBA7724030088670D(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return any ...
function game._0xBA779A3EF147D6B7(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0xBA84388F35C64927(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xBA8D5AFA8221D032(p0) end

---@param p0 malice.Thing
---@return integer
function game._0xBAA8C2B9A8A70C35(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0xBAC7810A17F0FD26(p0, p1) end

function game._0xBAD6704308D2C74C() end

---@param p0 integer
function game._0xBAE671650F1973DD(p0) end

---@param p0 any
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 any
---@param p6 any
---@param p7 integer
---@return integer
---@return any ...
function game._0xBAE974AEF471004C(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0xBAEC6F3F2E276FB6(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xBAF45734DD937C4E(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xBAFAA7F73ED6833B(p0, p1) end

---@param p0 integer|string
---@return integer
function game._0xBB1B5FAE4489DB07(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 malice.Thing
---@param p3 integer
---@param p4 boolean
---@param p5 boolean
---@param p6 number
---@param p7 boolean
function game._0xBB220F6518A9D70E(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 any
---@return integer
---@return any ...
function game._0xBB2B5BD41887D70D(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
---@return malice.Thing
function game._0xBB2C8FCDBC316DF1(p0, p1, p2) end

---@param p0 integer
function game._0xBB479BFA6AEB504A(p0) end

---@param p0 integer
---@param p1 malice.Vec
function game._0xBB4A9EAB2204A5D7(p0, p1) end

---@param p0 integer
---@param p1 boolean
function game._0xBB645630B481D399(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 malice.Thing
function game._0xBB7010A275BFF591(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0xBB71524C3F619DEF(p0, p1, p2) end

---@param p0 any
---@return any ...
function game._0xBB8C275AF34A2E1E(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xBBBABB267446647A(p0, p1) end

---@param p0 integer
---@return boolean
function game._0xBBCAC00C33D6CC3C(p0) end

---@param p0 integer
---@param p1 integer|string
---@return integer
function game._0xBBCCC7479BF59946(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xBC06F313686F26B2(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@param p3 integer
---@return boolean
---@return any ...
function game._0xBC20BCC96319F611(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
function game._0xBC2126ECAD47C890(p0, p1) end

---@param p0 integer
function game._0xBC671A895B9B396C(p0) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0xBC7A23E46395D471(p0, p1) end

---@param p0 integer
---@return boolean
function game._0xBC8E9CF06B508AA4(p0) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0xBC924BC5DB36A6E2(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xBC956B2BF73179A5(p0) end

---@param p0 malice.Thing
function game._0xBC9EDC58F7E8F587(p0) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0xBCB25652C4E6398B(p0, p1) end

---@param p0 malice.Thing
function game._0xBCB8D01730405DC9(p0) end

---@param p0 integer|string
---@param p1 integer
---@param p2 boolean
---@return integer
function game._0xBCC17A4FCD6A1581(p0, p1, p2) end

---@param p0 any
---@return any ...
function game._0xBCCFDDF43BD542E9(p0) end

---@param p0 integer|string
---@param p1 integer
---@param p2 integer|string
---@return boolean
function game._0xBCDD1890C94DD6E5(p0, p1, p2) end

---@param p0 integer
function game._0xBCE56FD471D1867C(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer|string
function game._0xBCFB5D1318C82A0E(p0, p1, p2) end

function game._0xBD005E57FD17BD69() end

---@param p0 integer
---@return number
function game._0xBD161DCEA2827A85(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@param p7 number
---@param p8 number
---@param p9 number
---@param p10 number
---@param p11 boolean
---@param p12 boolean
---@param p13 boolean
function game._0xBD344EA606A608E5(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13) end

---@param p0 any
---@param p1 any
---@param p2 integer
---@return integer
---@return any ...
function game._0xBD5AB7AE2F0DABE6(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0xBD8101C828AA9FE6(p0, p1) end

---@param p0 any
---@return any ...
function game._0xBDA2D65CB47B15BE(p0) end

---@param p0 integer
function game._0xBDAD82FDFA0F51C5(p0) end

---@param p0 integer
---@param p1 integer
function game._0xBDC33D7F6BA9DD3A(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game._0xBDCF7852670F10D8(p0, p1) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@return integer
---@return any ...
function game._0xBE0CD35CB9D2103D(p0, p1, p2) end

---@return integer
function game._0xBE0F39BFDF49C015() end

---@param p0 malice.Thing
---@param p1 malice.Thing
function game._0xBE5376C2EC43A6CC(p0, p1) end

---@param p0 integer
function game._0xBE8B351153531D78(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xBEC8F63383D6598D(p0) end

---@param p0 integer
---@param p1 boolean
---@return boolean
function game._0xBEDBDBFD91A69E2E(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer|string
---@return boolean
function game._0xBEE0057C21BA7283(p0, p1, p2) end

---@param p0 boolean
---@param p1 integer
function game._0xBEF170AE2373F20A(p0, p1) end

---@param p0 any
---@param p1 any
---@return any ...
function game._0xBF05E2EF908F9B47(p0, p1) end

---@param p0 integer|string
function game._0xBF1073DBCB86FCB9(p0) end

---@param p0 integer
---@return integer
function game._0xBF3452B158BC08F6(p0) end

---@param p0 integer
---@param p1 boolean
function game._0xBF35B4D438C3A2A1(p0, p1) end

---@param p0 integer
---@return number
function game._0xBF38FE57EEE3BFBE(p0) end

---@param p0 malice.Thing
function game._0xBF4D48DAFE1A0EC1(p0) end

---@param p0 integer
function game._0xBF64780B15DB456B(p0) end

---@param p0 any
---@return any ...
function game._0xBF64AD50A15D864B(p0) end

---@param p0 integer
---@return integer
function game._0xBF689561B112C108(p0) end

function game._0xBF720201793E14A2() end

---@param p0 integer
function game._0xBF7F799A6B0EEE29(p0) end

---@param p0 any
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 any
---@return any ...
function game._0xBFA8DF38322848BE(p0, p1, p2, p3, p4, p5) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0xBFA8E3D1FB55A635(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xBFB78EEC4A400596(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xBFF4BED033D87F63(p0, p1) end

---@param p0 integer|string
---@param p1 malice.Thing
---@return boolean
function game._0xBFF72BC0132D011F(p0, p1) end

---@param p0 integer
---@param p1 boolean
---@return boolean
function game._0xC00942940C1601B1(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xC02AB9DC172DC0E7(p0) end

---@param p0 integer
---@return boolean
function game._0xC05AC6E32BFBAC7F(p0) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0xC09B62A1DA9B69FB(p0, p1) end

---@return integer
function game._0xC0D92276715AAD62() end

---@param p0 malice.Thing
---@param p1 integer
function game._0xC0E4642E65478112(p0, p1) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@return boolean
---@return any ...
function game._0xC1250C5A07910E4B(p0, p1, p2) end

---@param p0 boolean
---@param p1 integer
function game._0xC1414CDE12049AED(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0xC148E39994ED217E(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0xC16C62D9131B10A7(p0, p1) end

---@param p0 integer|string
function game._0xC181F49F6446A4A6(p0) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0xC18C6FA3D796192A(p0, p1) end

---@param p0 integer|string
---@param p1 integer
function game._0xC18C8131B14C7EA1(p0, p1) end

---@param p0 integer
---@param p1 number
---@param p2 any
---@param p3 any
---@return any ...
function game._0xC192853F65E4A3DC(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0xC19A80D20BE2AE9D(p0, p1) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@return integer
---@return any ...
function game._0xC1D326E309B1F532(p0, p1, p2) end

---@param p0 any
---@param p1 any
---@return any ...
function game._0xC1E34A625065B4E0(p0, p1) end

---@param p0 integer
---@return boolean
function game._0xC1E644041A135A95(p0) end

---@param p0 integer
---@return boolean
function game._0xC2141194B0CD85A4(p0) end

---@param p0 boolean
function game._0xC23D59A3EE379366(p0) end

---@param p0 boolean
function game._0xC242E7CD0E84F211(p0) end

---@param p0 malice.Thing
---@return number
function game._0xC26C7E69CF94CBB1(p0) end

---@return integer
function game._0xC271766EB1B0A56E() end

---@param p0 integer
---@param p1 integer
function game._0xC29F49177ABF643A(p0, p1) end

---@param p0 malice.Thing
---@return number
function game._0xC2A9EC39C422A806(p0) end

---@param p0 malice.Thing
function game._0xC2AA01AE86445C34(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
---@param p3 number
---@param p4 integer
---@param p5 boolean
function game._0xC2C63EA7453EAD41(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 malice.Vec
---@param p3 boolean
---@return number
function game._0xC2C6F549CEA56D14(p0, p1, p2, p3) end

---@param p0 any
---@param p1 integer
---@return integer
---@return any ...
function game._0xC2CD1FDE5F355294(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xC3085EDD7CED87A3(p0, p1) end

---@param p0 integer
---@return boolean
function game._0xC3485200EFB3AAFE(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@param p3 any
---@return integer
---@return any ...
function game._0xC353F42F8DF7CA46(p0, p1, p2, p3) end

---@param p0 malice.Thing
function game._0xC3552586DCA41B1C(p0) end

---@param p0 integer
---@param p1 number
---@param p2 integer
---@param p3 malice.Vec
---@param p4 any
---@param p5 any
---@param p6 integer
---@return integer
---@return any ...
function game._0xC362C39E29C959CE(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 integer
---@param p1 integer
---@param p2 number
---@return integer
function game._0xC3856A76111FE6C8(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0xC3939178C5E11AA9(p0, p1) end

---@param p0 any
---@param p1 integer
---@return any ...
function game._0xC3A458699A45079D(p0, p1) end

---@param p0 any
---@return integer
---@return any ...
function game._0xC3D88B09FDB62E69(p0) end

---@param p0 boolean
function game._0xC3DA0D0CF636657D(p0) end

---@param p0 integer
function game._0xC402774945653AA1(p0) end

---@param p0 integer
---@param p1 boolean
function game._0xC40C9383829F8F61(p0, p1) end

---@param p0 integer
function game._0xC42B2DC782D405C1(p0) end

---@param p0 any
---@param p1 integer
---@param p2 integer
---@return any ...
function game._0xC42EE9A73E81C1EC(p0, p1, p2) end

---@param p0 integer
---@param p1 boolean
---@param p2 boolean
---@param p3 boolean
---@param p4 boolean
function game._0xC42F5B30F87E8D0F(p0, p1, p2, p3, p4) end

---@param p0 integer
function game._0xC4388B49EE7538BA(p0) end

---@param p0 any
---@return integer
---@return any ...
function game._0xC4502554656C40E2(p0) end

---@param p0 malice.Thing
function game._0xC4988E95A49C8290(p0) end

---@param p0 integer
function game._0xC49EC99CF953A24B(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xC4A66B60B1AB2291(p0, p1) end

function game._0xC4AD19D8F7614287() end

---@param p0 malice.Thing
---@return malice.Thing
function game._0xC4BEC4FE44FB40C6(p0) end

---@param p0 integer|string
---@param p1 integer
---@return boolean
function game._0xC4D52EF90A2440C4(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0xC4D79D4D2E1E1788(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 number
function game._0xC52CF6E8C7F5D1CA(p0, p1, p2) end

---@param p0 integer
---@param p1 boolean
function game._0xC5445812B8BAA3E4(p0, p1) end

---@return boolean
function game._0xC558FB942845F764() end

---@param p0 integer
---@return boolean
function game._0xC5764EFA71F1EF0D(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xC5A271146D698CDF(p0, p1) end

---@param p0 integer
---@return number
function game._0xC5B48E0FBDE625BF(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xC5C952003FAF24C7(p0, p1) end

---@param p0 integer
---@param p1 boolean
function game._0xC602C2023F669712(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@return integer
function game._0xC6083B9EAAA46238(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0xC60B3730990C83E4(p0, p1) end

---@param p0 integer
---@return boolean
function game._0xC64DAA4BCC4151FA(p0) end

---@param p0 integer
---@return boolean
function game._0xC64DB284D4D105EB(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0xC654E46B745EB5EB(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0xC65CB2F2359E5F03(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0xC663AE0D5D968A80(p0, p1) end

---@param p0 integer
---@return boolean
function game._0xC678A20EF67E4205(p0) end

---@param p0 malice.Thing
function game._0xC69645F312B47851(p0) end

---@param p0 malice.Thing
function game._0xC6A930DA49A1808C(p0) end

---@param p0 integer
function game._0xC6C58556C9D87144(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 any
---@return boolean
---@return any ...
function game._0xC6F3CEE762B06AB9(p0, p1, p2, p3) end

---@param p0 malice.Thing
function game._0xC6FD3C19A4EC27C8(p0) end

---@param p0 malice.Thing
function game._0xC6FD67CD328ED51C(p0) end

---@param p0 integer
---@return boolean
function game._0xC7365979F2453563(p0) end

---@param p0 integer
---@return boolean
function game._0xC74F6C5C007FC0BC(p0) end

---@param p0 integer
function game._0xC75AFFF3EE78692B(p0) end

---@param p0 integer|string
---@param p1 integer|string
---@param p2 integer
---@return boolean
function game._0xC7A809F88942CC76(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 any
---@return boolean
---@return any ...
function game._0xC7ABD23857DB9E83(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 number
---@return boolean
function game._0xC7AD452EE867FB7E(p0, p1) end

---@param p0 integer|string
---@param p1 integer
---@param p2 boolean
---@return boolean
function game._0xC7B5F53167C01BB2(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0xC7E1919B2766AE15(p0, p1, p2) end

---@param p0 integer
---@param p1 boolean
function game._0xC7EEFE169F131B1B(p0, p1) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 integer
---@param p3 integer
---@param p4 integer
---@return integer
function game._0xC805F4D4FABB1B87(p0, p1, p2, p3, p4) end

---@param p0 integer
function game._0xC82C0A5EEAC6E363(p0) end

---@param p0 integer
function game._0xC8464BDF931E95A6(p0) end

---@param p0 integer
function game._0xC84DC8F4AF232CC2(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 boolean
---@param p4 boolean
---@param p5 boolean
---@param p6 boolean
---@return number
function game._0xC89881405AB31556(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 integer
function game._0xC8A7A7186CBCDE09(p0) end

---@param p0 integer
function game._0xC8E7BC3D89BC19D4(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xC8F5969A8EA2F52B(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xC8FCA87ACD4A3FA2(p0) end

---@param p0 integer
function game._0xC907A21587638C98(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0xC9441974E6FA0BD7(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xC94FBBCAD4B9A1F2(p0, p1) end

---@param p0 any
---@return any ...
function game._0xC97EB5637561E5B9(p0) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 integer
function game._0xC9C018F36DC45F85(p0, p1, p2) end

---@param p0 malice.Thing
---@return integer
function game._0xC9C4698B309482AE(p0) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@return any ...
function game._0xC9DF3FBD9F04C379(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0xC9EDCC5CD8AED9FD(p0, p1) end

---@param p0 integer
---@return boolean
function game._0xC9FF06A12F33D1D1(p0) end

---@param p0 integer
---@return integer
function game._0xCA2799013784FA60(p0) end

---@param p0 any
---@param p1 integer
---@return any ...
function game._0xCA35EE86ED344EC8(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xCA39FC3F1EE623A8(p0) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0xCA41C9B9C49CCCF3(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 any
---@return any ...
function game._0xCA5E5AA9990D1B5D(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
function game._0xCA84E292EA0B8CD3(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 any
---@param p3 any
---@return any ...
function game._0xCA9809B20288AFF2(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@return boolean
function game._0xCAC43A3DF62352DD(p0) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 integer|string
---@param p3 any
---@param p4 integer
---@return integer
---@return any ...
function game._0xCAC8B3FE410DB19E(p0, p1, p2, p3, p4) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 any
---@param p3 integer
---@param p4 malice.Thing
---@return malice.Thing
---@return any ...
function game._0xCAC92F6C14265773(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
function game._0xCAD100DE1C1D6C98(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xCAE602E79CABC8C5(p0, p1) end

---@return boolean
function game._0xCAF5A18E7A234107() end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0xCAFAF0FE05C5742D(p0, p1) end

---@param p0 malice.Thing
function game._0xCAFC7CEBDD4BECF4(p0) end

---@param p0 integer
---@return number
function game._0xCB05E36A4C6A877F(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xCB20DACD0159ED93(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
function game._0xCB3636BCC4F7AAC1(p0, p1) end

---@param p0 integer
---@return integer
function game._0xCB42F8FF25FC62F2(p0) end

---@param p0 integer
function game._0xCB47A028930DA6E8(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xCB597BC119FC3BCE(p0, p1) end

---@param p0 boolean
function game._0xCB698BE5499AABE9(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xCB6DC38CD04024A4(p0) end

---@param p0 any
---@return boolean
---@return any ...
function game._0xCB82C893E35BE5B0(p0) end

---@param p0 integer
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 malice.Thing
---@return integer
---@return any ...
function game._0xCB8BC0376085ADD5(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@param p4 integer
---@return integer
function game._0xCB8C91AA3CBCB939(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 any
---@param p3 integer
---@return integer
---@return any ...
function game._0xCB938A84ADA7AA53(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
---@param p3 boolean
function game._0xCB94482DD1E29278(p0, p1, p2, p3) end

---@param p0 integer
function game._0xCB97AF87361838B0(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xCBB3608EE82081CE(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@param p3 any
---@param p4 malice.Thing
---@param p5 any
---@return any ...
function game._0xCBC750F428797FB8(p0, p1, p2, p3, p4, p5) end

---@param p0 any
---@return any ...
function game._0xCBD31FB762AAE2C8(p0) end

---@param p0 any
---@return boolean
---@return any ...
function game._0xCBEFB608075B7A5B(p0) end

---@param p0 malice.Thing
---@return integer
function game._0xCBF4A825090C5505(p0) end

---@param p0 integer
---@param p1 boolean
---@param p2 boolean
---@param p3 boolean
---@return number
function game._0xCBFBC5628262AF10(p0, p1, p2, p3) end

---@param p0 boolean
function game._0xCC2F12410497F564(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xCC532654BF7AE433(p0) end

function game._0xCC6B9B7C4603EBF7() end

---@param p0 any
---@return boolean
---@return any ...
function game._0xCC7409CF0061A380(p0) end

---@param p0 integer
---@param p1 boolean
---@return boolean
function game._0xCC7D7FF6B1E2AA87(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
---@return boolean
function game._0xCC83D880123F409D(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 integer
---@param p3 boolean
---@param p4 boolean
function game._0xCC88631CFFBC6758(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 any
---@param p2 any
---@param p3 any
---@return boolean
---@return any ...
function game._0xCC9674C536710C5C(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
function game._0xCCCFF4730001EA4B(p0, p1, p2) end

---@param p0 integer
function game._0xCCD4E15ECC8E3A8D(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xCCDE4ED762A365A5(p0) end

---@param p0 boolean
function game._0xCCF4C8D984F88D22(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0xCCFB5B184D9361EA(p0, p1, p2) end

---@param p0 integer
---@return boolean
function game._0xCD0642905E055F22(p0) end

---@param p0 malice.Thing
---@param p1 number
---@return malice.Thing
function game._0xCD28527820488E8B(p0, p1) end

---@param p0 integer
---@param p1 integer|string
function game._0xCD4EDA6803090AFB(p0, p1) end

---@param p0 number
function game._0xCD53FC8437702511(p0) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0xCD5634ADD7BE2625(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return number
function game._0xCDAED99FBCB2B2F2(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xCDD971810F05C6DB(p0) end

---@param p0 integer
---@param p1 number
function game._0xCE14282DFE4FBBCE(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 boolean
---@param p4 any
---@return boolean
---@return any ...
function game._0xCE1480EC0FB9D9B8(p0, p1, p2, p3, p4) end

---@param p0 integer
---@return boolean
function game._0xCE3B788D5B3C6F40(p0) end

---@return integer
function game._0xCE7040474F13BC24() end

---@param p0 any
---@param p1 integer
---@return any ...
function game._0xCE7502732F028AF2(p0, p1) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0xCE775B6F898FBB90(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0xCE80C3D0540CAD29(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 boolean
---@return any ...
function game._0xCE8D72FFBB04E340(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xCE912BD152B1B563(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xCEB14B6206CCE4C5(p0) end

---@return integer
function game._0xCED1E23992A1AA21() end

---@param p0 malice.Vec
---@param p1 number
---@param p2 integer
---@param p3 boolean
---@param p4 boolean
---@param p5 integer
---@param p6 any
---@return boolean
---@return any ...
function game._0xCEEF9DE3BABB7872(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0xCF43114C7FD28FEB(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0xCF585BE8C3E5AD49(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0xCF5DB566FA7A2231(p0, p1) end

---@param p0 any
---@return any ...
function game._0xCF5F787E2ABF6876(p0) end

---@param p0 any
---@return any ...
function game._0xCF65B110D1B61FD3(p0) end

---@param p0 integer
---@return boolean
function game._0xCF71285B5BAF0D63(p0) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0xCF75935A65004674(p0, p1) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0xCF7B019CE3A92DC9(p0, p1) end

---@param p0 malice.Thing
function game._0xCF82A1E0E40A9013(p0) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@param p7 number
---@param p8 boolean
---@return integer
function game._0xCF8DF71A16CBEA4C(p0, p1, p2, p3, p4, p5, p6, p7, p8) end

---@param p0 integer
---@return integer
function game._0xCF9B81F4F8A39054(p0) end

---@param p0 integer
---@param p1 boolean
---@return boolean
function game._0xCF9EA4775A01F6EF(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0xCFA56EAFB3B46504(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Thing
function game._0xCFAD082CABF447A9(p0, p1) end

---@param p0 integer
---@param p1 malice.Thing
---@return boolean
function game._0xCFC87BA6400A3F2D(p0, p1) end

---@param p0 boolean
function game._0xCFD6BFD1A35A78BB(p0) end

---@param p0 any
---@return boolean
---@return any ...
function game._0xCFE5547D536660B1(p0) end

---@param p0 any
---@param p1 any
---@return any ...
function game._0xCFF9370180BA74AB(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xCFFBC2925714DF35(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game._0xD02B687D871EB9E6(p0, p1) end

---@param p0 malice.Vec
---@param p1 malice.Vec
---@param p2 number
---@param p3 number
---@param p4 boolean
---@param p5 number
---@param p6 number
---@param p7 number
---@param p8 boolean
---@param p9 malice.Thing
---@param p10 number
---@param p11 number
---@param p12 number
---@param p13 number
---@return integer
function game._0xD0487A38CFFAC0C9(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 any
---@return integer
---@return any ...
function game._0xD0524070845C8EA8(p0, p1, p2) end

---@param p0 boolean
function game._0xD061D7EC020433E7(p0) end

---@param p0 integer
function game._0xD06D42772CD2D365(p0) end

---@param p0 integer
---@param p1 any
---@param p2 integer|string
---@param p3 boolean
---@param p4 boolean
---@param p5 boolean
---@param p6 boolean
---@return any ...
function game._0xD0C86B82471DEC2F(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 integer|string
---@return boolean
function game._0xD0D3FDB70A5FEE95(p0) end

---@param p0 integer
---@param p1 integer
function game._0xD0D6F56EB6EA0DB8(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xD0E93B68BF567D00(p0) end

---@param p0 integer
function game._0xD103E595AE436C39(p0) end

---@param p0 malice.Thing
---@return integer
function game._0xD12B57E626BBC4B2(p0) end

---@param p0 integer
---@return integer
function game._0xD14839772D837F40(p0) end

---@param p0 malice.Thing
function game._0xD15286CB50E94803(p0) end

---@param p0 integer
---@param p1 boolean
function game._0xD156EE4F49B5BE78(p0, p1) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0xD164F9540BA81328(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0xD166358DFD9E1589(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0xD1850149DD0BAE01(p0, p1) end

---@param p0 any
---@return boolean
---@return any ...
function game._0xD1ACB47F05307118(p0) end

---@param p0 integer
---@return boolean
function game._0xD1BBE23BA6FE756F(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 integer
function game._0xD1CDEF5332C972AB(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0xD1E3705136AD7FE8(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xD23A06ED14825609(p0, p1) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0xD23AE8BF4D6DF467(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0xD247C0815238CA93(p0, p1, p2) end

function game._0xD249F5808AAA44B2() end

---@param p0 malice.Thing
---@param p1 number
function game._0xD24BF2C8F2E87588(p0, p1) end

---@param p0 malice.Thing
function game._0xD26887942AEDDDC6(p0) end

---@param p0 integer
---@return integer
function game._0xD27A19DCD53DA5DB(p0) end

---@param p0 integer
---@return integer
function game._0xD2C1EBD7A96107A6(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 malice.Thing
function game._0xD2E370F78B14A944(p0, p1, p2) end

---@param p0 any
---@param p1 any
---@return boolean
---@return any ...
function game._0xD2FA4DD15D9B71AD(p0, p1) end

---@param p0 malice.Vec
---@param p1 malice.Vec
---@return integer
function game._0xD301044DAD16B74D(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
function game._0xD317566F3DD50699(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0xD323463F4E179BC7(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 any
---@return boolean
---@return any ...
function game._0xD33450A27D183474(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@return boolean
function game._0xD33613CFE552CF8A(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xD336C4798690C1D2(p0, p1) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 integer
---@param p3 any
---@return any ...
function game._0xD33A36F05720C2D7(p0, p1, p2, p3) end

---@param p0 integer
---@return boolean
function game._0xD37D3779046E96A2(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xD37DE96EBD7E76AF(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 boolean
---@return any ...
function game._0xD3DC4A2C27EBE4E7(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0xD3DDBD29249CD056(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 integer
---@param p3 boolean
function game._0xD4074D363491668F(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 any
---@param p3 any
---@return boolean
---@return any ...
function game._0xD41444646B7800A2(p0, p1, p2, p3) end

---@param p0 boolean
function game._0xD41C3E867A5D4652(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xD439F72934628532(p0) end

---@param p0 any
---@param p1 malice.Vec
---@return boolean
---@return any ...
function game._0xD43C85B2C1B32EA3(p0, p1) end

---@param p0 integer
function game._0xD462AAF772414BFB(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@param p4 malice.Thing
function game._0xD4675837367FB7A5(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 number
---@param p2 number
---@return boolean
function game._0xD46FFD61197283D9(p0, p1, p2) end

---@param p0 malice.Thing
---@return number
function game._0xD47F7ED518D78418(p0) end

---@param p0 number
function game._0xD4A6336CBA38DA2B(p0) end

---@param p0 integer
function game._0xD4B70328274D099E(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xD4CD8999683B8ADE(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0xD4D69ABE605E6C2A(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0xD4FAA52DC6CF1944(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@param p3 boolean
---@param p4 any
---@param p5 integer
---@return integer
---@return any ...
function game._0xD4FDD90280068F62(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Vec
---@return integer
function game._0xD502D51366AA74F3(p0) end

---@param p0 boolean
---@param p1 boolean
function game._0xD505EC79F6B13A40(p0, p1) end

---@param p0 any
---@param p1 any
---@param p2 boolean
---@param p3 boolean
---@param p4 boolean
---@param p5 integer
---@return any ...
function game._0xD508CB8181F36F94(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 integer|string
---@return boolean
function game._0xD525D75318B2353C(p0, p1, p2) end

---@param p0 integer
---@return boolean
function game._0xD5388D88F2465FEB(p0) end

---@param p0 integer
---@param p1 integer
function game._0xD53B89EF900F8F54(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
---@param p2 any
---@return boolean
---@return any ...
function game._0xD53C9847DDA58665(p0, p1, p2) end

---@return integer
function game._0xD55730B001DAFE90() end

---@param p0 malice.Vec
---@param p1 number
---@param p2 integer
---@param p3 boolean
---@return integer
function game._0xD55CEF67E43D72EB(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@param p4 malice.Thing
---@param p5 malice.Thing
function game._0xD582B233A47DC5D1(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 boolean
---@return integer
function game._0xD592797508A108A0(p0, p1) end

---@param p0 integer
function game._0xD5CD19991353BE92(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xD5E67457C2683A11(p0, p1) end

---@param p0 any
---@return integer
---@return any ...
function game._0xD5FD8059A5ADD7F7(p0) end

function game._0xD5FD94BF940D8933() end

---@param p0 integer
---@param p1 any
---@param p2 any
---@return boolean
---@return any ...
function game._0xD60E129B40A3CD50(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return boolean
function game._0xD60FBEFE15804600(p0, p1, p2) end

---@return boolean
function game._0xD63B41849A1396D8() end

---@param p0 malice.Thing
function game._0xD648B8B1C7FFB862(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 number
---@param p3 malice.Vec
---@param p4 integer
---@param p5 integer
---@param p6 integer
---@param p7 integer
---@param p8 integer
---@param p9 integer
function game._0xD66CDDD3B29DCF00(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xD682BA28A7788719(p0, p1) end

---@param p0 integer|string
---@param p1 boolean
function game._0xD6AF14D882D375C4(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return boolean
function game._0xD6D2DC0371BFC197(p0, p1, p2) end

---@param p0 integer
---@return integer
function game._0xD6D72999D007EBF0(p0) end

---@param p0 integer
---@param p1 integer|string
---@param p2 boolean
function game._0xD6F4C201E1AFE58E(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return malice.Thing
function game._0xD708C40729D70744(p0, p1, p2) end

---@param p0 any
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 any
---@param p6 any
---@param p7 integer
---@return integer
---@return any ...
function game._0xD726B338CE1546BF(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0xD7510256C5C1AE15(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 malice.Vec
function game._0xD770CEF9B796C4AF(p0, p1, p2) end

---@param p0 integer
---@param p1 malice.Thing
---@return boolean
function game._0xD77E69A98E3441C5(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@param p4 integer
---@return boolean
function game._0xD790C2F4B1F419C5(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@return boolean
function game._0xD7975CEE62DF45D9(p0) end

---@param p0 malice.Thing
function game._0xD7BA8774BEA96B8F(p0) end

---@param p0 any
---@return boolean
---@return any ...
function game._0xD7CA5AE9D45F5198(p0) end

---@param p0 malice.Thing
function game._0xD7D7C7A6864E6652(p0) end

---@param p0 integer
---@param p1 boolean
function game._0xD7E57470B7F6F964(p0, p1) end

function game._0xD7E9B1D714DD08B9() end

---@param p0 malice.Thing
---@return boolean
function game._0xD7F9C3F341479E19(p0) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@return boolean
---@return any ...
function game._0xD7FA81D97726E299(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 number
function game._0xD7FEAF17C2AFD118(p0, p1, p2) end

---@param p0 malice.Thing
---@return integer
function game._0xD809B4AB263B9F59(p0) end

function game._0xD833AF431F2687E4() end

---@param p0 integer
---@param p1 any
---@param p2 any
---@return integer
---@return any ...
function game._0xD833EE07CA6271BA(p0, p1, p2) end

---@param p0 integer
---@param p1 integer|string
---@return boolean
function game._0xD83ECC83805F6A82(p0, p1) end

---@param p0 any
---@param p1 number
---@param p2 boolean
---@param p3 integer
---@return any ...
function game._0xD86113579EC79365(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0xD86239668556F644(p0, p1) end

---@param p0 integer
---@return malice.Thing
function game._0xD87F2B4C6BC8E907(p0) end

---@param p0 any
---@param p1 malice.Vec
---@return any ...
function game._0xD888AA4834E08439(p0, p1) end

---@param p0 integer
---@return boolean
function game._0xD89EAB9077B010AB(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
function game._0xD8B78D35D4740BA6(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 any
---@return boolean
---@return any ...
function game._0xD8BAC4EDE0891D4C(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
function game._0xD8D86CF6ABAE9BD1(p0, p1) end

---@param p0 integer|string
---@param p1 integer|string
---@param p2 any
---@return boolean
---@return any ...
function game._0xD8EC7AB144E0E2FC(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xD8FF533273B5F9E3(p0, p1) end

---@param p0 integer
function game._0xD918A29DFF970F1C(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xD91AA37E72B91618(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xD92FEE40335611E3(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xD9B76CBFB7A7D4EB(p0) end

---@param p0 integer
---@return boolean
function game._0xD9BCAEDBF52DD574(p0) end

---@param p0 integer
---@return boolean
function game._0xD9CB15D99D119658(p0) end

---@param p0 integer
---@param p1 malice.Thing
function game._0xD9E372B0B61F3C45(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0xDA0E3E5D29E9B856(p0) end

---@param p0 integer
---@param p1 integer
function game._0xDA0EE192961DB6EA(p0, p1) end

---@param p0 any
---@return integer
---@return any ...
function game._0xDA2DD28D9463378A(p0) end

---@param p0 malice.Thing
---@param p1 number
function game._0xDAF07979EB8FCFB3(p0, p1) end

---@param p0 integer
---@param p1 malice.Vec
---@param p2 malice.Thing
---@param p3 malice.Vec
---@param p4 number
---@param p5 number
---@param p6 number
---@param p7 number
---@param p8 number
---@param p9 number
---@param p10 number
---@param p11 number
---@param p12 boolean
---@param p13 boolean
---@param p14 boolean
---@param p15 boolean
---@param p16 boolean
---@return integer
function game._0xDB107A3FA834D989(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
function game._0xDB223C24C0253DD2(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 number
function game._0xDB504285E131FEF9(p0, p1, p2) end

---@param p0 boolean
function game._0xDB556AD884F1EAA1(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xDB6F2B9CDDEE9300(p0) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0xDB7F6CAE1493F80E(p0, p1) end

---@param p0 any
---@return integer
---@return any ...
function game._0xDB9375109C264048(p0) end

---@param p0 integer
---@return boolean
function game._0xDBAB40D05DCF1C47(p0) end

---@param p0 integer|string
---@return malice.Thing
function game._0xDBBC3614D6BAB0FA(p0) end

---@param p0 integer
---@param p1 any
---@param p2 any
---@return boolean
---@return any ...
function game._0xDBE365C142E3A6C4(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0xDBEAF62AAB3C57DD(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0xDC34AEAED0861330(p0, p1) end

---@param p0 integer|string
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@return integer
---@return any ...
function game._0xDC541B712B2C9D03(p0, p1, p2, p3, p4) end

---@param p0 any
---@return any ...
function game._0xDC67136955DC0E13(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 malice.Thing
---@param p3 any
---@return any ...
function game._0xDC6C6D4CFDF3DA2C(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 number
function game._0xDC7C7DA891F2910A(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xDC8C88C37BC1E494(p0, p1) end

---@param p0 integer
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@return any ...
function game._0xDC8F68C62E75DBC2(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 integer
function game._0xDC95BE71AF6F1D75(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xDC987046E61C3B9E(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xDCBB31CE88D92416(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xDCDA5E7A5BF07361(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return integer
---@return any ...
function game._0xDCE05283B904C370(p0, p1) end

---@param p0 any
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 integer
---@return integer
---@return any ...
function game._0xDD0A6164C4CC9BD9(p0, p1, p2, p3, p4) end

---@param p0 integer
---@return boolean
function game._0xDD3CEDB4D0457EDD(p0) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0xDD43AF1BE485C025(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
---@return boolean
function game._0xDD4B49BEFF1901C9(p0, p1) end

---@param p0 integer
---@return integer
function game._0xDD880D8F2B9452E2(p0) end

---@param p0 any
---@param p1 number
---@return any ...
function game._0xDD9AF6E8DA22B212(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xDDA4BF37298E2A5D(p0) end

---@param p0 any
---@param p1 any
---@return boolean
---@return any ...
function game._0xDDB2E05D1FB0A9F4(p0, p1) end

---@param p0 integer
function game._0xDDB8A43E03C55389(p0) end

---@param p0 integer
---@param p1 integer
function game._0xDDBB343E2839E45E(p0, p1) end

function game._0xDDC1721536129101() end

---@param p0 malice.Vec
---@param p1 number
---@param p2 any
---@param p3 any
---@return boolean
---@return any ...
function game._0xDDEDEFC91E014B73(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0xDE33FBD1D032C36C(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xDE48D6CE4243AB4E(p0) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0xDE4A3C656620D1D1(p0, p1) end

---@param p0 any
---@param p1 any
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 any
---@param p6 any
---@param p7 integer
---@return integer
---@return any ...
function game._0xDE519674CF96B70D(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 integer|string
---@param p1 integer
---@param p2 integer
---@param p3 malice.Thing
---@param p4 malice.Thing
---@param p5 integer|string
function game._0xDE5C317E1F242342(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xDE70272384A816A7(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0xDE8970004F3DF5DE(p0) end

---@param p0 any
---@return integer
---@return any ...
function game._0xDEC439A6D9502CAB(p0) end

---@param p0 any
---@return boolean
---@return any ...
function game._0xDEDA33888CCE42E0(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xDEE7A3A2EA5A5AD9(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@param p4 number
function game._0xDF17B6D96DBA3049(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 boolean
---@return boolean
function game._0xDF219CE5868C4DD8(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xDF2317713B018019(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0xDF23DD34C99FFEF8(p0) end

---@return boolean
function game._0xDF426314DCD4B02A() end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 boolean
---@param p3 integer
---@param p4 integer
function game._0xDF5BB823580520A2(p0, p1, p2, p3, p4) end

---@param p0 any
---@return integer
---@return any ...
function game._0xDF64CD687F057374(p0) end

---@param p0 integer
function game._0xDF7A164CC7262AF0(p0) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0xDF7F8024FCA558F1(p0, p1) end

---@param p0 any
---@return integer
---@return any ...
function game._0xDF8574FFC713A109(p0) end

---@param p0 integer
---@param p1 integer
function game._0xDF8AF69AD9259531(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0xDFA4DD96B0DE810E(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xDFBDBA6EC647BCFA(p0, p1) end

---@param p0 integer
---@return boolean
function game._0xDFD713058BEEB473(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0xDFE36C8616E5495D(p0, p1, p2) end

---@param p0 integer|string
---@return boolean
function game._0xDFE5F354C7FB0E05(p0) end

---@return integer
function game._0xE03A741D5FC683BB() end

---@param p0 any
---@return integer
---@return any ...
function game._0xE03ED5F3CF89BE78(p0) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0xE041D5177BD5F2F5(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0xE046A2B252AF148F(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 any
---@return boolean
---@return any ...
function game._0xE05824820DC40D83(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0xE0746C9CC3C338A1(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return number
function game._0xE0770B51E335258D(p0, p1, p2) end

---@param p0 integer
---@return boolean
function game._0xE099B0504524EC04(p0) end

---@param p0 integer|string
---@param p1 integer
---@return boolean
function game._0xE0A3C79332FCC599(p0, p1) end

---@param p0 boolean
function game._0xE0C9334B1869D755(p0) end

function game._0xE0D39E36D16A8557() end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0xE0F77EF5F108143D(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 number
---@param p4 number
---@param p5 boolean
---@return integer
function game._0xE0FCB7D6D18D9593(p0, p1, p2, p3, p4, p5) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0xE147135ADF6A01CF(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@param p4 malice.Thing
function game._0xE16D7CEF323886E4(p0, p1, p2, p3, p4) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 any
---@return boolean
---@return any ...
function game._0xE1799D7D31B0497C(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
---@return malice.Thing
function game._0xE17F9516415B48A3(p0, p1) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 boolean
function game._0xE18B647351886512(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@return boolean
function game._0xE18BBEDBDDCB13CC(p0) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0xE1E167B6AC1CD34E(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
function game._0xE20766938C210BCF(p0, p1, p2) end

---@param p0 any
---@param p1 any
---@param p2 malice.Thing
---@param p3 any
---@return integer
---@return any ...
function game._0xE217F6D11336F48E(p0, p1, p2, p3) end

---@param p0 any
---@param p1 any
---@param p2 any
---@return any ...
function game._0xE220C2324E227F3C(p0, p1, p2) end

---@param p0 integer|string
---@param p1 integer
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 any
---@return integer
---@return any ...
function game._0xE24247AF5B247C26(p0, p1, p2, p3, p4, p5) end

---@param p0 integer
---@param p1 number
function game._0xE2A6E72E9658F6D8(p0, p1) end

---@param p0 integer
---@param p1 malice.Thing
function game._0xE2CCA3D98906D13D(p0, p1) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0xE303B820846F6E53(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xE309996C4B25D9CB(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return boolean
function game._0xE309B60C1D5C5EFE(p0, p1, p2) end

---@param p0 boolean
function game._0xE315A1D13DBC3C79(p0) end

---@param p0 integer|string
---@return integer
function game._0xE31904351FEC1B2A(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
function game._0xE328B8CEB1FC19FA(p0, p1, p2) end

---@param p0 integer
---@param p1 number
function game._0xE333698E8BDBB680(p0, p1) end

function game._0xE349AAF564B186C4() end

---@param p0 malice.Thing
---@return integer
function game._0xE34EDF9C15A49831(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
function game._0xE356E82339B11C92(p0, p1, p2) end

---@param p0 any
---@return any ...
function game._0xE37599FCCF24AC1C(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
---@param p3 number
---@param p4 integer
---@param p5 boolean
function game._0xE383B9CDB834430B(p0, p1, p2, p3, p4, p5) end

---@param p0 integer
---@param p1 integer
function game._0xE387A5FDBE0D5C96(p0, p1) end

---@param p0 integer
function game._0xE395CAB147DE2867(p0) end

---@param p0 integer
---@param p1 any
---@param p2 any
---@return boolean
---@return any ...
function game._0xE39FA1BCB7FD8F66(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 integer
---@return any ...
function game._0xE3BB330878F7692A(p0, p1, p2) end

---@param p0 integer
---@return boolean
function game._0xE3CE3A8A20411C7B(p0) end

---@param p0 integer
---@return integer
function game._0xE3D22B2FE484F784(p0) end

---@param p0 any
---@return boolean
---@return any ...
function game._0xE3E90628DBA65261(p0) end

---@param p0 any
---@return any ...
function game._0xE42A08FE3A4C3E6A(p0) end

---@param p0 number
function game._0xE43A0FAFD2A6321A(p0) end

---@param p0 any
---@return any ...
function game._0xE45695FB6E92CCDA(p0) end

---@param p0 any
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@param p4 integer
---@param p5 integer
---@param p6 integer
---@return any ...
function game._0xE464B64A5E486E31(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@return boolean
function game._0xE46A622DC81984BA(p0) end

---@param p0 boolean
function game._0xE4DF10F9E84EFF56(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0xE50CC3D9642FC865(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 any
---@return boolean
---@return any ...
function game._0xE519187503FADA24(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 any
---@return any ...
function game._0xE51D7285C47A12D1(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 boolean
function game._0xE52EA7D1124F58AF(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game._0xE53F76C4D9FAB147(p0) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0xE56563B97106A934(p0, p1) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 boolean
---@param p3 boolean
---@param p4 boolean
function game._0xE57D5A7C8314EA1C(p0, p1, p2, p3, p4) end

---@param p0 integer|string
---@param p1 integer
---@param p2 integer
---@param p3 boolean
function game._0xE5DA754A18F1D809(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
---@param p2 integer|string
---@return boolean
function game._0xE5E82BF5CFC982B5(p0, p1, p2) end

---@param p0 integer
---@param p1 boolean
function game._0xE5F19E66941F1B31(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0xE5F387B05E55867B(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 number
function game._0xE5F42E6CF2823D3F(p0, p1, p2) end

---@param p0 integer
---@param p1 boolean
function game._0xE5F7625EAC31B93F(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0xE5FF2A5FBF08962C(p0, p1) end

---@param p0 malice.Thing
function game._0xE620810A20AB3B7E(p0) end

---@param p0 any
---@return any ...
function game._0xE62A9E552D9C4407(p0) end

---@param p0 integer|string
---@param p1 integer
---@param p2 boolean
---@param p3 integer
---@param p4 integer
function game._0xE62D59A309DD7787(p0, p1, p2, p3, p4) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xE645C63385285F13(p0, p1) end

---@param p0 boolean
function game._0xE651EE13D1357758(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return integer
---@return any ...
function game._0xE692F121AA0A2CCA(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game._0xE69C8C59E50E965F(p0, p1) end

---@param p0 integer
---@param p1 integer|string
---@return integer
function game._0xE6BEECFBD2FD1986(p0, p1) end

---@param p0 any
---@param p1 boolean
---@return any ...
function game._0xE7140EE413B80B9F(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0xE7175C2A1C48FDFE(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xE72C15645374D90C(p0) end

---@param p0 integer
---@param p1 boolean
function game._0xE72CDC3C0B121FAC(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 malice.Thing
function game._0xE742272164C8B8F5(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xE75D1448FD3B5770(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game._0xE762788D92177600(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0xE7792AAFEEF5A851(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xE78CFDF3E21262AF(p0) end

---@param p0 integer
function game._0xE79FE3E332369F3B(p0) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0xE7A071149A73631C(p0, p1) end

---@param p0 any
---@param p1 any
---@param p2 boolean
---@return any ...
function game._0xE7B4FE10ADC1E3B8(p0, p1, p2) end

---@param p0 boolean
function game._0xE7D98FE45D1F8AA9(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@return boolean
function game._0xE87223F8BC3B8547(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0xE88811CD02DE54CE(p0, p1) end

---@param p0 any
---@return integer
---@return any ...
function game._0xE88BDD93351703EB(p0) end

---@param p0 malice.Vec
---@param p1 boolean
---@return integer
function game._0xE8A7CD184204D724(p0, p1) end

---@param p0 any
---@param p1 integer
---@return boolean
---@return any ...
function game._0xE8AC2129CAFCF569(p0, p1) end

---@param p0 any
---@return integer
---@return any ...
function game._0xE8BF3A800EA89901(p0) end

---@param p0 integer
---@return malice.Vec
function game._0xE8F471CCECC1DDA3(p0) end

---@param p0 any
---@return any ...
function game._0xE8F92156D811AA3F(p0) end

---@param p0 malice.Thing
function game._0xE9017602FFA7F6F6(p0) end

---@param p0 any
---@return integer
---@return any ...
function game._0xE903678CC2989C3D(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0xE90E5163FC1F8EA4(p0, p1, p2) end

---@param p0 boolean
function game._0xE90EF8B5663D5759(p0) end

---@param p0 malice.Vec
---@param p1 number
---@param p2 any
---@return boolean
---@return any ...
function game._0xE9287C410F231E23(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game._0xE92BFD6718D9FDC2(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xE92DAF88603C3425(p0, p1) end

---@param p0 integer
---@return boolean
function game._0xE93AD17DEBD1246F(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 integer
function game._0xE949D65FD9A8E239(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return integer
function game._0xE96C16314B175F9B(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return boolean
function game._0xE9714D059B583460(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 boolean
---@return boolean
function game._0xE990B8F8DBC86F4F(p0, p1) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0xE9DBC6AEE3CA9477(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0xE9E2F6F6EAE70607(p0, p1) end

---@param p0 any
---@return integer
---@return any ...
function game._0xEA1B663679B66ED1(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 any
---@return any ...
function game._0xEA2BB98924C11E6C(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0xEA6BBD45D8A1E164(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xEA900015AEBAFFA7(p0, p1) end

---@param p0 integer|string
---@param p1 any
---@return any ...
function game._0xEA985A67AAF84F7A(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xEA9F883BDDE03F25(p0) end

---@param p0 integer
function game._0xEAB275276BE6456D(p0) end

---@param p0 integer
---@return integer
function game._0xEABE5875CDD97EE6(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0xEAD93914F4F2AE6F(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0xEAF13A1328424614(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0xEAF7737205D063EB(p0, p1, p2) end

---@param p0 malice.Thing
function game._0xEB0E902B3EDC3D5C(p0) end

---@param p0 integer
function game._0xEB1A870A7237E037(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@param p3 integer
---@param p4 boolean
---@param p5 boolean
---@param p6 number
---@param p7 integer
function game._0xEB259A73699446F5(p0, p1, p2, p3, p4, p5, p6, p7) end

---@param p0 integer
---@return integer
function game._0xEB2F15F6F8C0A648(p0) end

---@param p0 integer
function game._0xEB6E2CA502645108(p0) end

---@param p0 integer
function game._0xEB7B262E17C63AED(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xEB91589DF2AD15B8(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@return boolean
function game._0xEB9DFBFC193F747E(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xEBAC5302B9E1929D(p0) end

---@param p0 integer
---@param p1 integer|string
---@param p2 integer
function game._0xEBAF6C9480F85AE3(p0, p1, p2) end

---@param p0 any
---@return any ...
function game._0xEBBF995F42C62BAA(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xEBE966D91E204ECA(p0, p1) end

function game._0xEC0416C84F509BFF() end

---@return boolean
function game._0xEC17F3A2877D9F8F() end

---@param p0 integer
---@return boolean
function game._0xEC53DB2D723600CC(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0xEC73002D7CE1E4F7(p0, p1, p2) end

---@param p0 integer
function game._0xEC7A2C2F79854901(p0) end

---@param p0 number
---@param p1 number
---@param p2 number
function game._0xEC8FD993D6AB21EF(p0, p1, p2) end

---@param p0 malice.Thing
function game._0xECA8AB6AC51AEF1F(p0) end

---@param p0 integer
---@return integer
function game._0xECAB6CD21D966CC2(p0) end

---@param p0 any
---@param p1 any
---@param p2 integer
---@param p3 malice.Thing
---@param p4 any
---@param p5 any
---@return boolean
---@return any ...
function game._0xECBFED88A18A9D7F(p0, p1, p2, p3, p4, p5) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 malice.Vec
---@param p3 malice.Vec
---@param p4 number
---@param p5 boolean
---@param p6 boolean
---@param p7 boolean
---@param p8 boolean
---@param p9 integer
---@return integer
function game._0xECCBF9DEA3198DF7(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xECD17734BC92760C(p0, p1) end

---@param p0 integer
---@return boolean
function game._0xECEBA71714785DB6(p0) end

---@return integer
function game._0xECFE09382F8125E7() end

---@param p0 any
---@return integer
---@return any ...
function game._0xED16F67F17EC96DA(p0) end

---@param p0 integer|string
---@return boolean
function game._0xED2B2554E328B4B2(p0) end

function game._0xED60569A15B2AFAD() end

---@param p0 malice.Thing
---@param p1 integer
function game._0xED60C59FF0F96510(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xED711D804A7D349C(p0, p1) end

---@param p0 integer
function game._0xED7D18ACFB48139F(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@param p3 any
---@return boolean
---@return any ...
function game._0xED88418E78E0E0C3(p0, p1, p2, p3) end

---@param p0 integer
---@param p1 integer
function game._0xED8DCFCD7DCDCE0C(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0xEDAA64445FAD9F75(p0, p1) end

---@param p0 integer
---@param p1 integer|string
---@return number
function game._0xEDC25D1410AB9091(p0, p1) end

function game._0xEDDCDDDD92A5C845() end

---@param p0 integer
---@param p1 integer
function game._0xEDE645B8F66C2A6D(p0, p1) end

---@param p0 integer
function game._0xEDEF53DAB6ED3CC8(p0) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0xEDF4BCCE7422ED10(p0, p1) end

---@param p0 malice.Thing
function game._0xEDF5173E2EC6C616(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 number
function game._0xEDFA1696DFAA29EF(p0, p1, p2) end

---@param p0 malice.Thing
---@return integer
function game._0xEE08AEB317290C94(p0) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
---@param p3 any
---@param p4 malice.Thing
---@param p5 any
---@return boolean
---@return any ...
function game._0xEE2CB9F59BC22092(p0, p1, p2, p3, p4, p5) end

---@param p0 integer
function game._0xEE3CB3E2D33ED8E3(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xEE4205B1CDCE0A87(p0) end

---@param p0 any
---@param p1 integer
---@param p2 any
---@return boolean
---@return any ...
function game._0xEE7226110FF2DCC4(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@param p3 integer
---@return boolean
---@return any ...
function game._0xEE789FBD9C38EDF3(p0, p1, p2, p3) end

---@param p0 any
---@param p1 any
---@return boolean
---@return any ...
function game._0xEE98B7EB81B808CC(p0, p1) end

---@param p0 integer|string
---@param p1 integer|string
---@param p2 any
---@return boolean
---@return any ...
function game._0xEEDDBDF1A91D70A6(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@param p2 boolean
---@param p3 boolean
---@param p4 any
---@param p5 integer
---@return integer
---@return any ...
function game._0xEEE1A7927BDBDDFD(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xEF280E0ED5DFF234(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xEF6490AA6C162BBA(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xEF70C8D858ADD389(p0, p1) end

---@param p0 any
---@param p1 integer|string
---@return boolean
---@return any ...
function game._0xEF7CC25AAD09B971(p0, p1) end

---@param p0 malice.Thing
function game._0xEF80ED90D5803629(p0) end

---@param p0 integer
function game._0xEF835089D65467A5(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xEF99580478F91280(p0) end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 any
---@param p3 malice.Vec
---@return any ...
function game._0xEFC0EC16E9C3227D(p0, p1, p2, p3) end

---@param p0 malice.Thing
function game._0xEFD6DB54B79843AA(p0) end

function game._0xF003D3B9496D287E() end

---@param p0 malice.Thing
---@param p1 number
function game._0xF035151831499B64(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 integer
---@return malice.Thing
function game._0xF0458EDECC7DE566(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xF0A0B942B6F71A39(p0, p1) end

---@param p0 integer
---@param p1 integer|string
---@return boolean
function game._0xF0F51573FDBB2B13(p0, p1) end

---@param p0 malice.Thing
function game._0xF11E7CCD193A47CC(p0) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0xF137BF05682CC249(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0xF14DCB878CEA7BD8(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game._0xF14EF1058EFF53D6(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xF15B520E5BC58EDA(p0) end

---@param p0 integer
---@param p1 boolean
function game._0xF19471FB56B0CACB(p0, p1) end

---@param p0 malice.Vec
---@param p1 integer
function game._0xF1D3C794F879B039(p0, p1) end

function game._0xF1F46645103A3998() end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 malice.Thing
---@param p3 malice.Thing
---@return integer
function game._0xF1FDDA92A0A0FE0D(p0, p1, p2, p3) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xF2068B9D18FB0D3D(p0, p1) end

---@param p0 malice.Thing
---@param p1 number
function game._0xF226BDE7A9A50C8F(p0, p1) end

---@param p0 any
---@return any ...
function game._0xF25ED533A8CC8962(p0) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0xF26BBB12D65832CF(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0xF2B48E17ABB06A33(p0, p1) end

---@param p0 malice.Thing
---@param p1 malice.Thing
function game._0xF2BC1ABE7FE3E12A(p0, p1) end

---@param p0 integer|string
---@param p1 boolean
function game._0xF2E464A4CC623307(p0, p1) end

---@param p0 integer
function game._0xF307B174AC56920D(p0) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0xF328ABEBE20D5E19(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer|string
function game._0xF35BC47A65EE8036(p0, p1) end

---@param p0 malice.Thing
---@return integer
function game._0xF380A6478D1C5B1B(p0) end

---@param p0 boolean
function game._0xF3A4CABAD7CC3D19(p0) end

---@param p0 integer
---@param p1 integer
function game._0xF3DDB629AF1F6698(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xF3EC1BE581569450(p0, p1) end

---@param p0 integer
---@return integer
function game._0xF412902D02181CB9(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 number
function game._0xF43F1E4BF0A2108C(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
---@param p2 malice.Thing
---@param p3 any
---@return boolean
---@return any ...
function game._0xF4500707E601A433(p0, p1, p2, p3) end

---@param p0 integer
function game._0xF485F847455766CC(p0) end

---@param p0 integer
---@return number
function game._0xF4B208C4B724634B(p0) end

---@param p0 integer
---@return boolean
function game._0xF4BD6D25E52E1D3E(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xF4CDF374E3EB9E69(p0, p1) end

---@param p0 any
---@return integer
---@return any ...
function game._0xF4E94F908573B33D(p0) end

---@param p0 integer
---@param p1 malice.Thing
---@param p2 boolean
---@param p3 boolean
function game._0xF4F8302A9720DDC6(p0, p1, p2, p3) end

function game._0xF5035A70634ED585() end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0xF526872B6EA7D86B(p0, p1) end

---@param p0 malice.Thing
function game._0xF5297C699B69D355(p0) end

---@param p0 integer
---@return integer
function game._0xF5680C120E9A5A0A(p0) end

---@param p0 integer
---@return boolean
function game._0xF56CB563EE229030(p0) end

---@param p0 integer|string
---@param p1 malice.Thing
---@return boolean
function game._0xF57E4F527589A7B8(p0, p1) end

---@param p0 integer
---@return integer
function game._0xF57F32D06A5B1F7F(p0) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0xF591D61635435CB3(p0, p1) end

---@return boolean
function game._0xF5B05E48C919637E() end

---@param p0 malice.Thing
---@param p1 any
---@param p2 any
---@return boolean
---@return any ...
function game._0xF5DC24FD0C884394(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@return number
function game._0xF5F81D30CBD8EC18(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0xF617195306751EC8(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game._0xF6534AAD44D4B5D5(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 any
---@param p3 any
---@param p4 any
---@param p5 any
---@return any ...
function game._0xF65641B2394B19A1(p0, p1, p2, p3, p4, p5) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
function game._0xF656890D1D777DA0(p0, p1, p2) end

---@param p0 boolean
---@return boolean
function game._0xF67692D39CA33C5A(p0) end

---@param p0 malice.Thing
function game._0xF686A9B23F1B97C5(p0) end

---@param p0 malice.Thing
---@param p1 number
---@param p2 integer
---@param p3 boolean
---@param p4 boolean
---@param p5 boolean
---@param p6 integer
function game._0xF68C07BB40B1A8E9(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xF695BB46F6B5FD33(p0, p1) end

---@return integer
function game._0xF6A70862450D627C() end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xF6BA60FB7DFB224A(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
---@param p2 boolean
---@param p3 boolean
---@param p4 boolean
---@param p5 any
---@param p6 integer
---@return integer
---@return any ...
function game._0xF6BF758C39719D5A(p0, p1, p2, p3, p4, p5, p6) end

---@param p0 malice.Thing
---@return integer
function game._0xF6C8012824E056C7(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0xF6EC0E721D91F1EA(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@return boolean
function game._0xF700889224CEC3F4(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
function game._0xF7049FB4CE6EA969(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@param p2 integer
---@return malice.Thing
---@return any ...
function game._0xF73E2ACAF9E7A743(p0, p1, p2) end

---@param p0 malice.Thing
---@return boolean
function game._0xF775565A7369F548(p0) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0xF775795FF626DC2A(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0xF79734D90E203BC7(p0, p1) end

---@param p0 integer|string
---@return integer
function game._0xF79AD226796B2023(p0) end

---@param p0 number
---@param p1 number
function game._0xF79B7B595908D70B(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return number
function game._0xF7ADED1969731342(p0, p1) end

---@param p0 integer
---@param p1 any
---@param p2 integer
---@return any ...
function game._0xF7C6A5E3507AB2AC(p0, p1, p2) end

---@param p0 boolean
function game._0xF800DCFF50A3EC2B(p0) end

---@param p0 integer
---@param p1 malice.Vec
function game._0xF851225DB2846A9D(p0, p1) end

---@return boolean
function game._0xF8878CED629208B4() end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xF8AF6C4B3908C2AD(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xF8BC94CEA4A8CD35(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xF8D9720AB9633C40(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0xF8E8A410C61F68B1(p0, p1) end

function game._0xF9059D2F1C83F07A() end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xF912E34CC5C474BD(p0, p1) end

---@param p0 integer
function game._0xF93FE5615A3D1926(p0) end

---@param p0 boolean
---@param p1 boolean
function game._0xF94AB967EDC72EF0(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 boolean
---@return malice.Thing
function game._0xF956E9F9C834CCDA(p0, p1, p2) end

---@param p0 integer
---@param p1 integer
function game._0xF964E54E33F24502(p0, p1) end

---@param p0 integer
---@param p1 integer|string
---@return boolean
function game._0xF99B968CFED35C94(p0, p1) end

---@param p0 integer
function game._0xF9C7B0603C5413B9(p0) end

---@param p0 integer
---@param p1 any
---@return any ...
function game._0xF9E01EE54ADFE622(p0, p1) end

---@param p0 malice.Vec
function game._0xF9E86A6458EF1A4B(p0) end

---@param p0 malice.Thing
---@param p1 number
function game._0xF9F92877E2DC2C08(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0xFA02F38E107861D7(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return integer
function game._0xFA14CE15C4BEBA70(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xFA1DBFBD03C82A74(p0, p1) end

---@param p0 malice.Thing
function game._0xFA503D9259C7B876(p0) end

---@param p0 number
function game._0xFA5A25197421F11B(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xFA8A33A686CE9E58(p0) end

---@param p0 boolean
function game._0xFACDF60F3AFA851B(p0) end

---@param p0 malice.Thing
---@return integer
function game._0xFAEE8DE190FD4A1A(p0) end

---@param p0 integer
---@return boolean
function game._0xFB1B5082EDF64AA7(p0) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xFB20B8A5825E7177(p0, p1) end

---@param p0 malice.Vec
---@param p1 boolean
---@return boolean
function game._0xFB33AC25CE400982(p0, p1) end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xFB52909D66F4178B(p0, p1) end

function game._0xFB5814D79144F589() end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return malice.Thing
function game._0xFB7FCD582A0EF376(p0, p1, p2) end

---@param p0 malice.Thing
function game._0xFB9CDD3093F62E7C(p0) end

---@param p0 integer
---@return integer
function game._0xFBA93D8672D24441(p0) end

function game._0xFBAD8EC050374802() end

---@param p0 malice.Thing
---@param p1 boolean
function game._0xFBAFD3343AD46B39(p0, p1) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0xFBB64A2F78B3A94C(p0, p1) end

---@return integer
function game._0xFBD63755D7BFF6D3() end

---@param p0 integer
---@param p1 number
function game._0xFBEE0B72DA4A38F0(p0, p1) end

---@param p0 integer
---@param p1 boolean
function game._0xFBF3B1BC86379A34(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0xFC0CDB7461436D3E(p0, p1) end

---@return boolean
function game._0xFC1AC7DA6AC6BC36() end

---@return boolean
function game._0xFC24FC11F934CD75() end

---@param p0 malice.Thing
---@param p1 malice.Thing
---@param p2 any
---@return boolean
---@return any ...
function game._0xFC28595CA0088AF6(p0, p1, p2) end

---@param p0 integer
---@param p1 boolean
function game._0xFC2FB742A0E6A6F3(p0, p1) end

---@param p0 any
---@return any ...
function game._0xFC60D4FAC8B8742B(p0) end

---@param p0 integer|string
function game._0xFC813BA1F986431C(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@return boolean
function game._0xFC9D0AD97D30A03C(p0, p1) end

---@param p0 any
---@param p1 integer
---@return boolean
---@return any ...
function game._0xFCB8DFE9665755DB(p0, p1) end

function game._0xFCD4AB663A57F260() end

---@param p0 malice.Thing
---@param p1 number
---@return integer
function game._0xFCE6DF4CC56FA9C8(p0, p1) end

---@param p0 integer|string
---@param p1 integer
---@param p2 integer
---@return integer
function game._0xFCF521ABE199E7EF(p0, p1, p2) end

---@param p0 malice.Vec
---@param p1 any
---@return boolean
---@return any ...
function game._0xFCFD91BD6D03E398(p0, p1) end

---@param p0 integer
function game._0xFD4934121AAD0D2C(p0) end

---@param p0 integer
function game._0xFD65655FBAC675BE(p0) end

---@param p0 integer|string
---@return integer
function game._0xFD77B05549D19534(p0) end

---@param p0 malice.Thing
---@return boolean
function game._0xFDC3FF6D4426BD55(p0) end

---@param p0 integer
function game._0xFDCAF8B7B65A82CA(p0) end

---@param p0 any
---@param p1 boolean
---@return any ...
function game._0xFDD11D31045E5532(p0, p1) end

---@param p0 malice.Thing
function game._0xFDDFBFA4BF97F79E(p0) end

---@param p0 integer
---@param p1 integer
---@param p2 integer
---@return malice.Vec
function game._0xFDE11307F8943145(p0, p1, p2) end

---@return boolean
function game._0xFDF92E7C584EED5A() end

---@param p0 malice.Thing
---@param p1 any
---@return integer
---@return any ...
function game._0xFE05D47DDFE3E5D4(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
---@return malice.Thing
function game._0xFE34BDA9FCF6B6B6(p0, p1) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xFE37866B9CC07C4C(p0, p1) end

---@param p0 integer
---@param p1 integer
---@param p2 integer|string
---@return boolean
function game._0xFE3B247C095DE5E5(p0, p1, p2) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0xFE41ADD8B7FECF66(p0, p1) end

---@param p0 integer
---@param p1 any
---@return integer
---@return any ...
function game._0xFE42D314AE5BFD32(p0, p1) end

---@param p0 integer
function game._0xFE4F0E7CBEA7E1B1(p0) end

---@param p0 malice.Thing
---@param p1 any
---@return boolean
---@return any ...
function game._0xFE7761FB8EF77B8C(p0, p1) end

---@param p0 malice.Thing
---@return boolean
function game._0xFEF0D2BC94A9ADF9(p0) end

---@param p0 integer
---@param p1 any
---@return boolean
---@return any ...
function game._0xFF0AA891B3A969D9(p0, p1) end

---@param p0 integer
---@param p1 integer
---@return boolean
function game._0xFF3177629E5EACA0(p0, p1) end

---@param p0 malice.Thing
---@param p1 any
---@return any ...
function game._0xFF89AC1327885E72(p0, p1) end

---@param p0 integer
---@param p1 integer
function game._0xFF8B3ED722711A96(p0, p1) end

---@param p0 boolean
function game._0xFF8FFA4D56ABFA09(p0) end

---@param p0 malice.Thing
---@param p1 integer
function game._0xFF97598CE5A3A2CA(p0, p1) end

---@param p0 boolean
function game._0xFFA7F63EF8C094CD(p0) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 any
---@return any ...
function game._REMOVE_ALL_PED_WEAPONS_OF_CATEGORY(p0, p1, p2) end

---@param p0 malice.Thing
---@param p1 integer
---@param p2 any
---@return any ...
function game._REMOVE_PED_WEAPONS_OF_TYPE(p0, p1, p2) end
