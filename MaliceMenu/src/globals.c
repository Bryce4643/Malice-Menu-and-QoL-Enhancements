#include "globals.h"
#include "runtime.h"

uint64_t g_game_base; /* runtime image base, set by menu_entry from ControlBlock */
TeleportState g_tp;
float g_tpSaved[3];
float g_espOrgXY[2];
int32_t g_wxHold = 1;
char g_tmConsole[48] = "not available";
int32_t g_vsIdx = -1;
int32_t g_vsDist = 6;
int32_t g_vsReplace = 1;
int32_t g_vsInside = 1;
int32_t g_vsPrefetch = 1; /* request the highlighted model early */
int32_t g_vsLongWait;     /* use v0.7's original spawn timeouts */
int32_t g_rgbR = 255;
int32_t g_vcStyle = -1;
int32_t g_espDist = 100;
int32_t g_espLead = 10;
int32_t g_espAnchor = 1;
int32_t g_espOrg = -1;
int32_t g_espVisible = 1;
int32_t g_espLines = 1;
int32_t g_espBox = 1;
int32_t g_espColBox = 1;
int32_t g_espBones = 1;
int32_t g_espHead = 1;
int32_t g_espPx = 2;
int32_t g_iconsOn = 1;
int32_t g_animOn = 1;
int32_t g_font[3] = {22, 30, 30};
int32_t g_soundCount = 68;
int32_t g_pv[7] = {0, 1, 50, 25, 0, 1, 0};
int32_t g_blipCount = 1609;
int32_t g_imgDictCount = 49;
int32_t g_animCount = 36;
int32_t g_dbgX = 3500;
int32_t g_dbgW = 96;
int32_t g_dbgY = 525;
int32_t g_dbgThrW = 480;
int32_t g_dbgThrR = 400;
ControlBlock* g_args;
int32_t g_scriptFrame;
int32_t g_frame;
int32_t g_reqUi;
uint64_t g_reqTxd;
uintptr_t g_acq_orig;
int32_t g_acqFrame;
int32_t g_acqIdx;
uintptr_t g_orig;
uintptr_t g_fnGettimeofday;
uintptr_t g_fnUtcToLocal;
uintptr_t g_vsReq;
uint8_t g_hookLog[64];
int32_t g_hookPos;
int32_t g_dbgOn;
int32_t g_evtPos;
DebugEvent g_evt[256];
uint64_t g_padTsc;
int32_t g_ui_active;
int32_t g_open;
uint32_t g_sndQueue[4];
uint32_t g_sndDue[4];
WarpState g_warp;
int32_t g_noShuffle;
int32_t g_tpReq;
bool g_tpHasSaved;
int32_t g_tpSeat;
int32_t g_tpPlace;
/* Model-change request, 1 = become the other protagonist, 2 = use kModels[g_mdlIdx],
 * 3 = spawn the selected model ahead of the camera. The original keeps it as a plain
 * 4-byte slot because the pad, the loader and the debug probe all write it. volatile
 * keeps LTO from proving the only store is the pad's constant 2, which would delete the
 * 1/3 paths and shrink the slot to a one-byte boolean (the guard then tests bit 0, so a
 * request of 2 written from outside is ignored). */
volatile int32_t g_mdlReq;
ModelState g_mdl;
int32_t g_mdlIdx;
ModelResult g_mdlRes;
int32_t g_ofReq;
int32_t g_ncReq, g_ncPad;
int32_t g_visVignette;
int32_t g_visDarkEdges;
int32_t g_visDof;
int32_t g_visLensFlare;
int32_t g_wdReq;
int32_t g_wdVar;
int32_t g_wvScan;
int32_t g_rev;
int32_t g_page;
int32_t g_wvN;
int32_t g_wvVal[24];
int32_t g_wvCur[24];
WardrobeVariantRow g_wv[24];
char g_wvText[3840];
const char* g_wvOpts[192];
char g_wvName[2304];
int32_t g_bsScan;
int32_t g_bsVal[39];
int32_t g_bsCur[39];
int32_t g_bsN[39];
uint32_t g_bsItems[1248];
const char* g_bsName[39];
LabelEntry g_lbl[64];
int32_t g_lblNew;
PreviewState g_pvLocal;
int32_t g_nfReq;
int32_t g_wFlood;
int32_t g_wLook;
int32_t g_wWave;
int32_t g_wxReq;
int32_t g_wxWind;
int32_t g_wxClouds;
int32_t g_fxReq;
int32_t g_tmReq;
int32_t g_tmSync;
int32_t g_tmH;
int32_t g_tmM;
int32_t g_tmFreeze;
int32_t g_vsDelete;
/* Spawn-machine diagnostics, read live by veh_probe.py.  Cheap (a few stores
   per tick) and the only way to see where a failed spawn actually stops. */
int32_t g_vsPhase, g_vsTimer, g_vsStatus, g_vsRet, g_vsFails, g_vsHits;
/* Captured at the moment a spawn gives up, so a later success cannot overwrite
   the evidence.  g_vfReason: 1 = pool/player/ped guard failed before any
   attempt, 2 = creation request never reported "created", 3 = created but the
   vehicle never appeared in the pool. */
int32_t g_vfReason, g_vfPhase, g_vfStatus, g_vfRet, g_vfTimer;
/* Where the spawn was actually placed, and what the game handed back.  The
   position comes from player+0x50/0x54 (a struct offset, which the address
   audit cannot validate) - garbage there would put the vehicle somewhere
   invalid and the game would drop it before it ever reached the pool. */
float g_vfPx, g_vfPy, g_vfPz, g_vfDx, g_vfDy, g_vfSx, g_vfSy, g_vfSz;
float g_vfNear = -1.0f; /* closest matching-model vehicle seen in phase 2 */
int32_t g_vfSeen;       /* how many slots matched the model at all */
uint64_t g_vfResult[12];
int32_t g_vfGuard, g_vfP1, g_vfP2;
uint64_t g_vfModel;
uint64_t g_vsModel;
uint64_t g_vsOld[2];
uint64_t g_vsLast[2];
int32_t g_rgbReq;
int32_t g_rgbZone;
int32_t g_rgbG;
int32_t g_rgbB;
int32_t g_vcReq;
int32_t g_vcCat;
int32_t g_vcScan;
int32_t g_vcRowN;
int32_t g_vcN;
uint64_t g_wdItems[2560];
uint8_t g_vcRows[111];
int32_t g_vWash;
int32_t g_vDirt;
int32_t g_vGod;
int32_t g_pGod;
int32_t g_pHealth;
int32_t g_pNoRagdoll;
int32_t g_pStamina;
int32_t g_pInvisible;
int32_t g_pReq;
int32_t g_wdNever;
int32_t g_wdLock;
int32_t g_wdIgnore;
int32_t g_wantedReq;
int32_t g_wpInfAmmo;
int32_t g_wpNoReload;
int32_t g_wpReq;
int32_t g_wpGroup;
int32_t g_wpOk;
int32_t g_wpFail;
int32_t g_wdStars = 3;
char g_obText[96] = "none yet";
int32_t g_obReq;
int32_t g_cfgReq;
int32_t g_cfgAuto;
int32_t g_ptReq;
int32_t g_ptWhere;
int32_t g_ptSize = 100;
int32_t g_ptMade;
int32_t g_ptFail;
int32_t g_ptWait;
int32_t g_ptLast;
int32_t g_stReq;
int32_t g_stAmount = 2;
int32_t g_stLove = 50;
int32_t g_stMuscle = 60;
int32_t g_stWeight = 60;
int32_t g_stOk;
int32_t g_stFail;
int32_t g_picTest;
double g_picSeen[8];
CfgMail g_cfg;
char g_cfgText[64] = "nothing done yet";
char g_stCashText[32], g_stBankText[32], g_stLoveText[32];
int32_t g_obAct;
int32_t g_obHold;
int32_t g_obHeight;
int32_t g_obTurn;
int32_t g_obTilt;
int32_t g_obGroup;
int32_t g_obMade;
int32_t g_obFail;
int32_t g_obTicks;
int32_t g_obSent;
int32_t g_pNoclip;
int32_t g_gmSpeed;
int32_t g_gmGravity;
int32_t g_padStick;
int32_t g_obSel = 1;
int32_t g_obDist = 4;
int32_t g_obFreeze = 1;
int32_t g_pNoclipSpeed = 4;
int32_t g_gdReq;
int32_t g_gdModel;
int32_t g_gdGun;
int32_t g_gdHold;
int32_t g_gdMade;
int32_t g_gdFail;
int32_t g_gdArmed;
int32_t g_anReq;
int32_t g_anWho;
int32_t g_anGroup;
int32_t g_gdHealth = 1;
int32_t g_gdFight = 1;
int32_t g_gdRide = 1;
int32_t g_anIntro = 1;
int32_t g_wdMax = 5;
uint32_t g_wpLast, g_wpResult;
int32_t g_vTyres;
int32_t g_espOn;
int32_t g_espAnimals;
int32_t g_espDead;
int32_t g_espLeft;
int32_t g_espColLine;
int32_t g_espColBone;
float g_espDepth;
int32_t g_valRev;
int32_t g_scrollRev;
int32_t g_sel;
int32_t g_first;
int32_t g_imgDict;
int32_t g_placeCat;
int32_t g_secretCat;
int32_t g_modelCat;
int32_t g_ofCount;
int32_t g_wdN[3];
int32_t g_wdSex;
int32_t g_wdGroupN;
int32_t g_fxList;
int32_t g_vehClass;
int32_t g_vcGroup;
int32_t g_wdGroup;
int32_t g_wdCat;
int32_t g_fontTarget;
bool g_lblQuiet;
int32_t g_lblNext;
void* g_ofItems;
int32_t g_wdGroupFirst;
int32_t g_wdFirst[3];
int32_t g_pvShown;
int32_t g_blipSorted;
uint16_t g_blipOrder[1609];
const char* g_sepLbl[48];
float g_sepW[48];
uint32_t g_dbgSig[2];
int32_t g_handle0;
int32_t g_fakeFrames;
int32_t g_fakePad;
int32_t g_prevBack;
int32_t g_prevOk;
int32_t g_prevCombo;
int32_t g_depth;
int32_t g_stackPage[8];
int32_t g_stackSel[8];
int32_t g_navHeld;
int32_t g_navFrames;
int32_t g_lrHeld;
int32_t g_lrFrames;

/* hook_self.inc */
int32_t g_slRun = 100;
int32_t g_slJump;
int32_t g_slJumpHeight = 10;
int32_t g_slForward;
int32_t g_slBlast;
int32_t g_slFreeze;
int32_t g_slRegen;
int32_t g_slBike;
int32_t g_slFocus;
int32_t g_slIgnore;
int32_t g_slReq;
int32_t g_trCars = 4;
int32_t g_trPeople = 4;
int32_t g_trFlee;
int32_t g_trNoCops;
int32_t g_trFreeze;
int32_t g_trRiot;
int32_t g_trRiotMe;
/* hook_fun.inc */
int32_t g_fnWave;
int32_t g_fnWavePower = 40;
int32_t g_fnField;
int32_t g_fnFieldSize = 6;
int32_t g_fnFloat;
int32_t g_fnGrab;
int32_t g_fnThrow = 60;
int32_t g_fnGravityGun;
int32_t g_fnFreezeGun;
int32_t g_fnTornado;
int32_t g_fnTornadoSize = 1;
int32_t g_fnTornadoWay;
int32_t g_fnHole;
int32_t g_fnMeteor;
int32_t g_fnMeteorRate = 2;
int32_t g_fnQuake;
int32_t g_fnQuakePower = 4;
int32_t g_fnChain;
int32_t g_fnZombies;
int32_t g_fnZombieMe = 1;
int32_t g_fnEject;
int32_t g_fnEjectSpeed = 35;
int32_t g_fnRain;
int32_t g_fnCarGun;
int32_t g_fnCarsClear;
const char* const kTornadoSize[3] = {"Small", "Medium", "Large"};
const char* const kTornadoWay[3] = {"Wanders around me", "Follows me", "Stays there"};
char g_slArmour[32] = "none";

/* hook_drive.inc */
int32_t g_dvPower;
int32_t g_dvTop;
int32_t g_dvBrake;
int32_t g_dvGrip;
int32_t g_dvHop = 3;
int32_t g_dvRepair;
int32_t g_dvClean;
int32_t g_dvSolid;
int32_t g_dvFuelOn;
int32_t g_dvNoKey;
int32_t g_dvL2;
int32_t g_dvReq;
int32_t g_dvNitro;
int32_t g_introOn = 1;
int32_t g_skipLogos;
uint64_t g_fnSound[SOUND_FNS];
volatile int32_t g_sndLog[5];
volatile int32_t g_introPlay, g_introOpen;
int32_t g_unroll;
int32_t g_vsLimit = 20;
char g_vsText[32] = "0";
char g_dvFuel[32] = "no vehicle";
bool g_gone;
int32_t g_ldLog[12];

/* hook_auto.inc, speedo.c and the quick buttons */
int32_t g_adReq;
int32_t g_adSpeed = 90;
int32_t g_adStyle;
int32_t g_adPad;
int32_t g_spOn;
int32_t g_spUnit;
int32_t g_spPlace;
int32_t g_spIn;
int32_t g_spNow;
int32_t g_qkBoost;
int32_t g_qkJump;
int32_t g_qkAuto;
int32_t g_qkRepair;
char g_adText[32] = "off";

/* hook_cars.inc */
CarMail g_cars;
WearMail g_wear = {.magic = 0x52414557u, .version = 1}; /* "WEAR" */
WearOwn g_own = {.magic = 0x4c4e574fu, .version = 1}; /* "OWNL" */
int32_t g_lookStay = 1;
volatile int32_t g_wearReq;
int32_t g_wearSlot;
char g_wearText[64] = "Not loaded yet";
uint64_t g_mdlKey;
int32_t g_csReq, g_csSlot;
int32_t g_csLog[8];
char g_csText[64] = "reading the drive...";

/* look.c, visual.c, speedo.c */
int32_t g_lkBloom;
int32_t g_lkBlur;
int32_t g_lkShake;
int32_t g_lkHaze;
int32_t g_lkTint;
int32_t g_fpsOn;
int32_t g_fpOn;
int32_t g_fpCar;
int32_t g_prOn;
int32_t g_gyOn;
int32_t g_gdBodies;
int32_t g_gdChance;
int32_t g_gdBlast;
int32_t g_stSmooth;
int32_t g_ncpOn;
int32_t g_ffOn;
uintptr_t g_ffMe = 1, g_goFriend; /* 1: nobody */
int32_t g_ptBtn, g_ptLog; /* look_pad.py: buttons to hold, log the actions */
uint32_t g_actLog[64][2], g_actN;
int32_t g_fovThird = 100, g_fovFirst = 100, g_gySens = 5;
int32_t g_lkLog[16], g_lkCross; /* the crosshair of first person aiming */
volatile int32_t g_crOn, g_crN; /* notes on the game's crosshair (port-work/scripts/cross_watch.py) */
volatile CrossNote g_crNote[64];
bool g_rdR2, g_rdL3; /* R2, L3 are pressed */
