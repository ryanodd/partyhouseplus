STATE_LEVEL_SELECT = 0;
STATE_LEVEL_GEN = 1;
STATE_LEVEL_PREVIEW = 2;
STATE_TURN_READY = 3;
STATE_TURN_GO = 4;
STATE_AI_TURN_GO = 5;
STATE_TURN_END = 6;
STATE_MATCH_OVER = 7;
STATE_ENDING = 8;
STATE_2P_RULES = 9;
STATE_INTRO = 10;
STATE_CLIMAX = 14;
STATE_ENDING = 15;
CHERRY_GOAL = 40;
GARDEN_GOAL = 10;
ICON_UP = "%";
ICON_DOWN = "[";
ICON_BUTTON = ";";
CAM_STOP = 0;
CAM_GOTO = 1;
CAM_FOLLOW = 2;
CAM_ACTION = 3;
END_P1_DEAD = 1;
END_P2_DEAD = 2;
END_MONEY_STOLEN = 3;
END_TIME_OUT = 4;
END_KILL_ALL = 5;
END_LOST_MONEY = 6;
END_CASUALTY = 7;
END_KILLED_SHERIFF = 8;
END_DRAW = 9;
END_LEFT_WITHOUT_MONEY = 10;
END_P1_ALL_DEAD = 11;
END_KILL_SWITCH = 12;
END_KILL_AMMO = 13;
END_NOT_ENOUGH_AMMO = 14;
GOAL_MONEY = 10;
GOAL_TIME = 20;
KILL_NONE = 0;
KILL_ANY = 1;
KILL_ALL = 2;
KILL_SHERIFF = 3;
KILL_SWITCH = 4;
KILL_AMMO = 5;
THEME_TRAIN = 1;
THEME_TOWN = 2;
MAT_METAL = 0;
MAT_WOOD = 1;
MAT_METAL_STRONG = 2;
TURN_GO_TIME = 540;
TURN_SECONDS = TURN_GO_TIME / 60;
TURN_EXTRA_TIME = 240;
TURN_AI_TIME = 180;
TURN_PASS_TIME = 180;
TURN_COUNT_2P = 10;
LEVEL_LEFT = 384;
LEVEL_RIGHT = 384;
CAR_WIDTH_TILE = 48;
CAR_HEIGHT_TILE = 18;
MAX_CARS = 10;
TILE_DIM = 16;
HALF_DIM = TILE_DIM / 2;
BG_OBJECT_CHANCE = 80;
BG_STACK_CHANCE = 50;
BG_DEPTH_2 = 190;
BG_DEPTH_1 = 180;
NUM_BG_OBJECTS = 4;
HORSE_LEFT = 272;
HORSE_RIGHT = LEVEL_RIGHT;
HORSE_Y = 236;
TRAIN_SPEED = 9;
TRAIN_FAST_SPEED = 18;
TRAIN_WHEEL_SPEED = 0.6;
TRAIN_WHEEL_FAST_SPEED = 1.2;
CLIMAX_LEVEL = 18;
scr13_InitSharedConstants();
event_user(11);
background = instance_create(0, 0, o13_Background);
camera = instance_create(0, 0, o13_Camera);
instance_create(0, 0, o13_BlackScreenFX);
__view_set(e__VW.HBorder, 0, 192);
__view_set(e__VW.VBorder, 0, 100);
__view_set(e__VW.Object, 0, camera);
scrLoadGame();
numPlayers = global.numPlayers;
player = 1;

if (numPlayers == 1)
{
    if (!seenIntro)
        state = STATE_INTRO;
    else
        state = STATE_LEVEL_SELECT;
}

if (numPlayers == 2)
    state = STATE_2P_RULES;

futureState = state;
prevState = state;
subState = 0;
stateTimer = 0;

if (numPlayers == 1)
    selX = min(highestLevel - 1, NUM_LEVELS - 1);

if (numPlayers == 2)
    selX = 0;

lvl = 1;
activeChar = -4;
timer = 0;
flicker8 = false;
flicker12 = false;
flicker16 = false;
theme = THEME_TRAIN;
screenShake = 0;
freezeFrame = 0;
dontFreeze = -4;
blackScreen = false;
freezeFailSafe = 0;
cameraMode = CAM_STOP;
cameraSpeed = 0;
camTargetObj = -4;
camTargetX = 0;
camTargetY = 0;
cameraX = camera.x;
cameraY = camera.y;
cameraTargetX = 0;
cameraTargetY = 0;
camState = 0;
camTimer = 0;
camDisabledList = false;
camDelay = 0;
oldCameraMode = cameraMode;
oldCamTargetX = camTargetX;
oldCamTargetY = camTargetY;
oldCamTargetObj = camTargetObj;
oldCameraSpeed = cameraSpeed;
camFailSafe = 0;
trainSpeed = 9;
newStar = false;
newRecord = false;
newLevel = false;
beatGame = false;
angelAward = false;
devilAward = false;
savePressUp = false;
saveFire1pressed = false;
saveFire2pressed = false;
wins[1] = 0;
wins[2] = 0;
switchSides = false;

for (var p = 1; p <= 2; p++)
    teamList[p] = ds_list_create();

scrRandomize(39);
scrInputClear();
scrInputClearBoth();

if (global.cheatID == 1)
{
    seenIntro = true;
    state = STATE_LEVEL_SELECT;
    futureState = state;
    prevState = state;
    highestLevel = 20;
}
else if (global.cheatID == 2)
{
    seenIntro = true;
    state = STATE_LEVEL_SELECT;
    futureState = state;
    prevState = state;
}

scr13_AttractMode();
stateBGM = 0;
playerTurnBGM[0][1] = bgm13_characterALong;
playerTurnBGM[0][2] = bgm13_characterAShort;
playerTurnBGM[1][1] = bgm13_characterBLong;
playerTurnBGM[1][2] = bgm13_characterBShort;
playerTurnBGM[2][1] = bgm13_characterCLong;
playerTurnBGM[2][2] = bgm13_characterCShort;
versusBGM = bgm13_characterCLong;
turnReadySoundTrig = false;
textSoundTrig = false;
currRobberType = 0;
tHorseStinger = 0;
soundText = sfx_text_loop00c;
soundIntroExclamation = sfx_explosion06;
soundNaviA = sfx_toss05;
soundNaviB = sfx_navi10;
soundFadeOut = sfx_transition01;
soundSelect = sfx_navi04;
soundNewRecord = sfx_collect11;
soundNewStar = sfx_special12;
soundNewLevel = sfx_warn04;
soundTurnReady = sfx_warn04;
soundTimeLow = sfx_warn02;
soundCharacterLand = sfx_land01c;
soundCharacterPunch = sfx_slash03;
soundCharacterRoll = sfx_roll00;
soundCharacterDie = sfx_bounce00;
soundCharacterOnTracks = sfx_die01;
soundGunLoadA = sfx_slash01;
soundGunLoadB = sfx_switch04;
soundGunShot = sfx_shot24;
soundNoAmmo = sfx_nope00;
soundGatlingGunArm = sfx_switch04;
soundGatlingGunDisarm = sfx_decrease00;
soundGatlingGunShot = sfx_shot06;
soundExplosionSmall = sfx_explosion04c;
soundExplosionBig = sfx_explosion02;
soundExplosionCutscene = sfx_explosion06;
soundCollectAmmo = sfx_collect08;
soundCollectPowerup = sfx_powerup00;
soundCollectCoin = sfx_coin00;
soundSpecialJump = sfx_jump06c;
soundChickenHover = sfx_flap02;
soundObjectPush = sfx_push00;
soundObjectLift = sfx_crack00;
soundObjectThrow = sfx_stab00;
soundObjectDrop = sfx_drop01;
soundObjectLand = sfx_damage09b;
soundObjectHideIn = sfx_deselect02;
soundObjectBreak[0] = sfx_crush00a;
soundObjectBreak[1] = sfx_crush00b;
soundObjectBreak[2] = sfx_crush00c;
soundWallDamage[0] = sfx_crack01a;
soundWallDamage[1] = sfx_crack01b;
soundWallDamage[2] = sfx_crack01c;
soundWallDamage[3] = sfx_crack01d;
soundWallDamage[4] = sfx_crack01e;
soundWallBreak[0] = sfx_rubble00a;
soundWallBreak[1] = sfx_rubble00b;
soundWallBreak[2] = sfx_rubble00c;
soundWallBreak[3] = sfx_rubble00d;
soundWallBreak[4] = sfx_rubble00e;
soundIndestructibleish = sfx_metal00;
soundShieldBreak = sfx_deflect00;
soundStunCharacter = sfx_die15;
soundLawmanAlert = sfx_warn06;
soundGearTurn = sfx_grind07;
soundCowSpooked = sfx_die11j;
soundGroundShake = sfx_polyRumble00;

enum e__VW
{
    XView,
    YView,
    WView,
    HView,
    Angle,
    HBorder,
    VBorder,
    HSpeed,
    VSpeed,
    Object,
    Visible,
    XPort,
    YPort,
    WPort,
    HPort,
    Camera,
    SurfaceID
}
