UP = 1;
LEFT = 2;
DOWN = 3;
RIGHT = 4;
DEFAULT_MATCH_LENGTH = 2000;

if (global.cheatID == 3)
    DEFAULT_MATCH_LENGTH = 3200;

LAST_LEVEL = 26;
WARNING_TIME = 310;
INSTANT_WIN_THRESHOLD_1P = 100;
INSTANT_WIN_THRESHOLD_2P = 80;
INSTANT_LOSS_THRESHOLD_1P = 80;
SPAWN_WARNING = 120;
TIMER_WALL_SPEED = 120;
DEFAULT_PAINT_GOAL = 50;
POINTS_FOR_FIRST_LIFE = 120;
POINTS_FOR_SECOND_LIFE = 240;
POINTS_FOR_THIRD_LIFE = 360;
POINTS_FOR_FOURTH_LIFE = 480;
POINTS_FOR_FIFTH_LIFE = 600;
CHERRY_GOAL = 500;
GARDEN_GOAL = 12;
STATE_LEVEL_GEN = 0;
STATE_LEVEL_INTRO = 1;
STATE_GET_READY = 2;
STATE_PLAY = 3;
STATE_MATCH_OVER = 4;
STATE_GAME_OVER = 5;
STATE_GAME_COMPLETE = 6;
STATE_2P_STATS = 7;
STATE_CUTSCENES_INTRO = 8;
STATE_CUTSCENES = 9;
STATE_LEVEL_SELECT = 14;
STATE_CHEAT_MATCH_OVER = 15;
WALL = -3;
SWITCH_WALL = -4;
EMPTY = 0;
BLUE = 1;
RED = 2;
BUMPER = 10;
TRUCK = 1;
BRUSH = 2;
SLUG = 3;
PLANE = 4;
SPIKE = 5;
FOURSPIKE = 6;
SPIKESNAIL = 7;
GRENADE = 8;
BLOB = 9;
TILE_DIM = 24;
BOARD_WIDTH = floor(360 / TILE_DIM);
BOARD_HEIGHT = floor(216 / TILE_DIM);
LEFT_EDGE = TILE_DIM / 2;
RIGHT_EDGE = (TILE_DIM * BOARD_WIDTH) - (TILE_DIM / 2);
TOP_EDGE = TILE_DIM / 2;
BOTTOM_EDGE = (TILE_DIM * BOARD_HEIGHT) - (TILE_DIM / 2);
NUM_2P_LEVELS = 11;
NUM_2P_EXTRA_LEVELS = 1;
levelList = ds_list_create();

for (var i = 1; i <= NUM_2P_LEVELS; i++)
    ds_list_add(levelList, i);

scrShuffle(levelList);
levelIndex = 0;
timer = 0;
flicker8 = false;
totalScore = 0;
totalScorePrev = 0;
numLives = 3;

for (var i = 1; i <= LAST_LEVEL; i++)
    levelScore[i] = 0;

blueWins = 0;
redWins = 0;
blueTotalPercent = 0;
redTotalPercent = 0;
numPlayers = global.numPlayers;

if (numPlayers == 1)
    state = STATE_CUTSCENES_INTRO;
else
    state = STATE_LEVEL_GEN;

futureState = state;
prevState = state;
subState = 0;
stateTimer = 0;
level = 1;
scr49_AttractMode();
prevLevel = 0;
scene = 0;
subScene = 0;
instance_create(-32, -32, o49_Painter);
scrLoadGame();
scrResetSpeedRun();
scrRandomize(3939);
scrInputClear();

if (global.cheatID == 1)
{
    state = STATE_LEVEL_SELECT;
    prevState = state;
    futureState = state;
}

if (global.cheatID == 2)
{
    state = STATE_LEVEL_GEN;
    prevState = state;
    futureState = state;
}

if (global.cheatID == 3)
{
    state = STATE_LEVEL_GEN;
    prevState = state;
    futureState = state;
}

metaCounter = 0;
soundTimer = sfx_polyCountdown00;
soundTimerEnding = sfx_polyWarp00;
soundBrake = sfx_skid00;
soundSwitch = sfx_grind04;
soundCrash = sfx_crash00;
soundBumper = sfx_bonk00;
soundWinMatch = sfx_score03;
soundLoseMatch = sfx_nope02;
soundEnemyDie1 = sfx_die00;
soundEnemyDie2 = sfx_explosion00;
soundPowerUpClaim = sfx_powerup01;
soundSpawn = sfx_warn04;
soundSlip = sfx_slip00;
soundPaintGun = sfx_shot00;
soundAngry = sfx_random00;
soundTimerStopped = sfx_navi01;
soundPaintGrenade = sfx_explosion02;
soundSpikeGun = sfx_shot05;
soundBonusLife = sfx_powerup01;
