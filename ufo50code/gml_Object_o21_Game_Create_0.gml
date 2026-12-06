scrRandomize(3939);
fontDefault = global.fontDefault;
fontTall = global.fontTall;
scrInputClear();
STATE_LEVEL_GEN = 0;
STATE_JOURNEY_INTRO = 1;
STATE_BATTLE_INTRO = 2;
STATE_PLAY = 3;
STATE_JOURNEY_OVER = 4;
STATE_BATTLE_OVER = 5;
STATE_WAR_SETUP = 6;
STATE_WAR_OVER = 7;
STATE_FINAL_ROOM = 8;
STATE_FINAL_SCENE = 9;
STATE_CREDITS = 10;
WIN = 1;
LOSS = 0;
P1_WIN = 1;
P2_WIN = 2;
CAMERA_RADIUS = 90;
RIGHT = 1;
LEFT = -1;
WIND_RIGHT = 1;
WIND_LEFT = -1;
WIND_DOWN = 0;
WIND_STRENGTH = 0.02;
SUNSET_TIME = 5600;
CHERRY_TARGET = 50;
GARDEN_GOAL = 50;
SUPER_EASY = 0;
EASY = 1;
HARD = 2;
RARE = 3;
STARTING = 4;
ENDING = 5;
NUM_SIGNS = 22;
numPlayers = global.numPlayers;
lvl = 1;
percent = 0;
numRounds = 3;

if (numPlayers == 1)
    state = STATE_LEVEL_GEN;

if (numPlayers == 2)
    state = STATE_WAR_SETUP;

futureState = state;
prevState = state;
subState = 0;
stateTimer = 0;
timer = 0;
flicker8 = false;
flicker16 = false;
instance_create(192, 108, o21_Camera);

with (o21_Camera)
    visible = false;

__view_set(e__VW.HBorder, 0, 170);
__view_set(e__VW.VBorder, 0, 100);
__view_set(e__VW.Object, 0, o21_Camera);
tile_layer_delete(5000);

for (var i = 0; i < room_width; i += 64)
    tile_add(bg21_Waldorf, 0, 0, 64, 608, i, 0, 5000);

bgTileSet = 0;
bgTileSetOld = 0;
bgTransitionTimer = 0;
scrLoadGame();
scrMessageSet("");

for (var n = 0; n < NUM_SIGNS; n++)
    signText[n] = scrStringVal("sign" + string(n + 1), CHERRY_TARGET);

soundChargeUp = sfx_warn04;
soundJump = sfx_jump00;
soundFlap = sfx_stab02;
soundNoFuel = sfx_metal00;
soundBump = sfx_bonk00;
soundItemNavi = sfx_navi07;
soundItemExit = sfx_deselect01;
soundItemEquip = sfx_select01;
soundItemUnequip = sfx_grind03;
soundShopNavi = sfx_navi01;
soundShopBuy = sfx_select05;
soundShopNope = sfx_nope02;
soundEatFish = sfx_munch02;
soundCollectShell = sfx_collect02;
soundCollectKey = sfx_key00;
soundUnlock = sfx_switch02;
soundPigAngry = sfx_slash12;
soundPigDash = sfx_slash03;
soundThrowBall = sfx_jump04;
soundChargeBall = sfx_switch03;
soundHarpoon = sfx_chain00;
soundHarpoonLatch = sfx_jump05b;
soundPropellerStart = sfx_spin02;
soundKeyGen = sfx_powerup03;
soundWeathervaneSpin = sfx_spin00;
soundLighthouseBird = sfx_toss01;
soundCountIn = sfx_glass00;
soundDie = sfx_launch01;
soundWakeUp = sfx_boost00a;
soundWarnOthers = sfx_nope03;
soundWaveArrives = sfx_wave00;
soundWalrusBark = sfx_speak07;
soundTransition = sfx_transition04;
soundText = sfx_text_loop00c;
soundPoof = sfx_explosion04b;
soundDoor = sfx_transition02;
scr21_AttractMode();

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
