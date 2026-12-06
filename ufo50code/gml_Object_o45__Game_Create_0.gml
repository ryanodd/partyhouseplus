scrInputClear();
EVENT_DEBUG = 0;
GAMESTATE_GAME_OVER = -99;
GAMESTATE_MAP_SCREEN = 0;
GAMESUBST_PROLOGUE_1 = 0;
GAMESUBST_PROLOGUE_2 = 1;
GAMESUBST_PROLOGUE_3 = 2;
GAMESUBST_RETURN_TO_MAP = 999;
GAMESUBST_MAP_NAV = 1000;
GAMESUBST_GO_TO_RESCUE = 1500;
GAMESUBST_HALFTIME = 2000;
GAMESUBST_WAIT_FOR_TEXTBOX = 10000;
state = GAMESTATE_MAP_SCREEN;
substate = GAMESUBST_PROLOGUE_1;
sel = 0;
currWorld = 0;
currLevel = 0;
buttonDelay = 0;
missionStatus = 
{
    octavio: 
    {
        won: false,
        failed: false,
        captured: false
    },
    engle: 
    {
        won: false,
        failed: false,
        captured: false
    },
    guin: 
    {
        won: false,
        failed: false,
        captured: false
    },
    huxley: 
    {
        won: false,
        failed: false,
        captured: false
    },
    
    get_done: function(arg0)
    {
        return struct_get(self, arg0).won && !struct_get(self, arg0).captured;
    },
    
    get_finished_count: function()
    {
        return get_done("octavio") + get_done("engle") + get_done("guin") + get_done("huxley");
    },
    
    get_lowest_finished: function()
    {
        if (!get_done("octavio"))
            return 0;
        
        if (!get_done("engle"))
            return 1;
        
        if (!get_done("guin"))
            return 2;
        
        if (!get_done("huxley"))
            return 3;
        
        return 4;
    }
};
missionsWon = 0;
miscCount = 0;
yesNoWaiting = true;
yesNo = -1;
modeTransition = 0;
timer = 0;
camTrack = 0;
scrResetSpeedRun();
hpMax = 2;
hp = hpMax;
deaths = 0;
recoveriesExtra = 0;
currArea = 0;
scene = 0;
areaX = 0;
areaXPrev = areaX;
areaY = 0;
areaYPrev = areaY;
screenWidth = 384;
screenHeight = 224;
currAreaPrev = currArea;
areaWidth = screenWidth;
areaHeight = screenHeight;
areaWidthPrev = areaWidth;
areaHeightPrev = areaHeight;
guinScoreMax = 100;
currItem = 0;
nextItem = 1;
tranqs = 3;
bullets = 3;
grenades = 0;
stunNades = 0;
cardRed = 0;
cardGreen = 0;
cardBlue = 0;
spotlightsOn = true;
pathGrid = -1;
sneakList = -1;
spotted = false;
timerBlack = 0;
view_Ymax = room_height;
charSelected = 0;
owlsRescued = 0;

if (global.cheatID == 1)
{
    deaths = -2;
    sel = scrIRandom(3);
}

if (global.cheatID == 3)
    recoveriesExtra = 104;

score_45 = array_create(5);
best_45 = array_create(5);

for (var i = 0; i < 5; i++)
{
    score_45[i] = 0;
    best_45[i] = 0;
}

postGoldScore = 0;
missionDeaths = 0;
missionTime = 0;
lastScoreTotal = scr45_GetScoreTotal();
scrLoadGame();
powerUpCollect = 0;

with (o45_mapWells)
    visible = true;

with (o45_mapAsimoff)
    visible = true;

with (o45_mapEngle)
    visible = true;

with (o45_mapGuin)
    visible = true;

with (o45_mapHuxley)
    visible = true;

scrDeactivateOutsideView(0, 0);
depth = -100;
scr45_AttractMode();
bgmTrig = false;
bgmQued = -1;
tBgm = -1;
tBgmMax = 60;
var _soundBossJump = sfx_jump06c;
var _soundDeflect = sfx_glass01;
soundMissionStart = sfx_pcmMission00a;
soundMissionClear = sfx_pcmMission00b;
soundMissionFail = sfx_pcmMission00c;
soundEnemyShotNormal = sfx_pcmShot00;
soundEnemyShotSpread = sfx_pcmShot01;
soundCrateCrush = sfx_pcmCrush00;
soundPyratDie = sfx_pcmGrunt03;
soundCommandoDie = sfx_pcmGrunt00;
soundManiyakDie = sfx_pcmGrunt05;
soundPsycowDie = sfx_pcmGrunt10;
soundHackoonDie = sfx_pcmGrunt07;
soundHawkDie = sfx_pcmGrunt12;
soundRoadtoadDie = sfx_pcmGrunt02;
soundDoctorDie = sfx_pcmGrunt04;
soundOctavioDie = sfx_pcmGrunt01;
soundEngleDie = sfx_pcmGrunt09;
soundGuinDie = sfx_pcmGrunt11;
soundHuxleyDie = sfx_pcmGrunt08;
soundTextGeneric = sfx_text_loop00c;
soundTextOwl = sfx_text_loop16;
soundDialogueStatic = sfx_static00;
soundPlayerDamage = sfx_damage12a;
soundLifeRefill = sfx_special05;
soundExtend = sfx_special12;
soundRevive = sfx_bird00;
soundEnemyShotBurst = sfx_shot15;
soundEnemyDamage = sfx_damage05;
soundEnemyDeflect = sfx_metal02;
soundEnemyDie = sfx_die02;
soundExplosionTiny = sfx_explosion05b;
soundExplosionSmall = sfx_explosion06;
soundExplosionBig = sfx_explosion09;
soundDoorUnlock = sfx_unlock04;
soundMapNavi = sfx_navi08;
soundMapSelect = sfx_switch04;
soundMapYesNo = sfx_navi07;
soundMapConfirm = sfx_select09;
soundOctavioPunch = sfx_punch03;
soundOctavioKick = sfx_slash06;
soundOctavioLowKick = sfx_slash04;
soundOctavioFirePunch = sfx_punch01;
soundOctavioLift = sfx_switch00;
soundOctavioThrow = sfx_toss00;
soundFallIntoPit = sfx_drop01;
soundBarrelHit = sfx_bonk07c;
soundGrenadeDeflect = _soundDeflect;
soundMineWarn = sfx_metal01;
soundCollectKey = sfx_special06;
soundForklift = sfx_engine00;
soundWallExplode = sfx_explosion06;
soundElevatorDoor = sfx_bell00;
soundDoorDamage = sfx_damage13a;
soundDumpsterClose = sfx_crash00;
soundRatDie = sfx_die11e;
soundPyratJump = _soundBossJump;
soundPyratShot = sfx_shot28b;
soundDilloJump = _soundBossJump;
soundDilloSlam = sfx_explosion04a;
soundEngleShot = sfx_shot17;
soundEngleRoll = sfx_roll00;
soundEnglePickUp = sfx_switch00;
soundEngleThrow = sfx_toss05;
soundChopperEntry = sfx_spin04;
soundGuinItemCycle = sfx_switch02;
soundGuinNoAmmo = sfx_nope00;
soundGuinShotDart = sfx_shot25a;
soundGuinShotPistol = sfx_shot06;
soundGuinThrow = sfx_jump03;
soundGuinGetItem = sfx_key00;
soundEnemyCurious = sfx_tap00;
soundEnemyAlerted = sfx_warn04;
soundEnemySleep = sfx_magic04;
soundSpiderAlerted = sfx_metal01;
soundHawkJump = _soundBossJump;
soundHawkSlam = sfx_explosion04a;
soundHawkBlock = _soundDeflect;
soundStunGrenade = sfx_burst00;
soundTerminal = sfx_computer02;
soundHuxleyJump = sfx_jump04;
soundHuxleyShot = sfx_shot17q;
soundHuxleyOverheatWarn = sfx_warn01;
soundHuxleyBigLand = sfx_thud02;
soundCarDamage = sfx_crash00;
soundRoadtoadChain = sfx_chain00;
soundRoadtoadDash = sfx_engine00;
soundNukeBoost = sfx_burn00;
soundNukeShot = sfx_shot19c;
soundTankLaserCharge = sfx_charge07;
soundTankLaserShot = sfx_laser04;
soundRescuerSpawn = sfx_spawn00;
soundRescuerMove[0] = sfx_step04a;
soundRescuerMove[1] = sfx_step04b;
soundRescuerMove[2] = sfx_step04c;
soundRescuerSpecialArm = sfx_switch02;
soundRescuerSpecialDisarm = sfx_deselect02;
soundRescuerSpecialUnavailable = sfx_nope02;
soundHuxleyDash = sfx_dash02;
soundGuinCloak = sfx_elec00;
soundEnemyPunch = sfx_punch00;
soundEnemyJetpack = sfx_burn03b;
