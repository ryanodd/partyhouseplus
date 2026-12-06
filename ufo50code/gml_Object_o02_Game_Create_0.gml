scrInitStateMachine();
scrInputClear();
scrInputClearBoth();
scrMessageSet("");
scrRandomize(39);
scrSetFont(global.fontFancyShort);
depth = 5;
STATE_MENU = 0;
STATE_LEVEL_SELECT = 1;
STATE_LEVEL_GEN = 2;
STATE_PLAY = 3;
STATE_MATCH_OVER = 4;
STATE_RANKED = 5;
STATE_CREDITS = 6;
STATE_HOW_TO_PLAY = 7;
STATE_PUZZLE_SETUP = 8;
TIMER_LENGTH = 200;
TIMER_LENGTH_FASTER = 120;
TIMER_LENGTH_EVEN_FASTER = 80;
TURNS_TIL_SPEED_UP = 30;
TURNS_TIL_SECOND_SPEED_UP = 75;
AI_BUFF = 16;
RED_HP = 17;
BLUE_HP = 18;
NAME = 19;
HAS_HERO = 20;
TIP = 21;
MODE_CAMPAIGN = 1;
MODE_RANKED = 2;
MODE_ENDLESS = 3;
ENDLESS_TIER1 = 75;
ENDLESS_TIER2 = 100;
ENDLESS_TIER3 = 125;
ENDLESS_TIER4 = 150;
SINGLE_PLAYER_LEVELS = 24;
CHERRY_GOAL = 100;
GARDEN_GOAL = 12;
scr02_InitSharedConstants();
EARLY_ASSASSIN_ATTACK = true;
players = global.numPlayers;
lvl = 1;
flickerTimer = 0;
flicker10 = false;
flickerCustom[0] = false;
flickerCustom[1] = false;
flickerCustomTimer[0] = 0;
flickerCustomTimer[1] = 0;
menuY = 1;
newHighScore = false;

if (players == 1)
{
    state = STATE_MENU;
    mode = MODE_CAMPAIGN;
}
else
{
    state = STATE_LEVEL_SELECT;
    mode = MODE_CAMPAIGN;
}

statePrev = state;
promotedUnits[RED] = ds_list_create();
promotedUnits[BLUE] = ds_list_create();
unitPool[RED] = ds_list_create();
unitPool[BLUE] = ds_list_create();

for (var i = 0; i < 8; i++)
    custom[RED][i] = RED_GRUNTS;

for (var i = 0; i < 8; i++)
    custom[BLUE][i] = BLUE_GRUNTS;

for (var i = 0; i < 4; i++)
{
    customRandom[RED][2 * i] = scrChoose(0, 1, 2, 3, 4, 5, 7);
    
    if (scrChoose(1, 3) <= 2)
        customRandom[RED][(2 * i) + 1] = customRandom[RED][2 * i];
    else
        customRandom[RED][(2 * i) + 1] = scrChoose(0, 1, 2, 3, 4, 5, 7);
}

for (var i = 0; i < 4; i++)
{
    customRandom[BLUE][2 * i] = scrChoose(8, 9, 10, 11, 12, 13, 15);
    
    if (scrChoose(1, 3) <= 2)
        customRandom[BLUE][(2 * i) + 1] = customRandom[BLUE][2 * i];
    else
        customRandom[BLUE][(2 * i) + 1] = scrChoose(8, 9, 10, 11, 12, 13, 15);
}

castleRedHurt = 0;
castleBlueHurt = 0;

for (var p = 1; p <= 2; p++)
{
    if (p == 1)
        selX[p] = 64;
    else
        selX[p] = 304;
    
    selY[p] = 114;
    selSprite[p] = s02_SelectorOff;
    selImage[p] = 0;
    selRight[p] = false;
    selLeft[p] = false;
    selUp[p] = false;
    selDown[p] = false;
    selGrab[p] = false;
    selSwapFromX[p] = selX[p];
    selSwapFromY[p] = selY[p];
    selSwapper[p] = -4;
    selStartColumn[p] = 0;
    selSwapping[p] = false;
}

PUZZLE_MODE = false;
MOVES_PER_TURN = 2;
movesLeft = MOVES_PER_TURN;

if (global.cheatID == 1)
{
    PUZZLE_MODE = true;
    state = STATE_PUZZLE_SETUP;
    statePrev = state;
    mode = MODE_RANKED;
    lvl = SINGLE_PLAYER_LEVELS + 1;
}

scr02_LevelDesign();
scrLoadGame();

if (!saveStatus)
    scrResetSpeedRun();

if (!watchedTutorial)
    menuY = 0;

scr02_AttractMode();
stateBGM = 0;
timerSoundTrig = false;
soundMenuNavi = sfx_navi01;
soundMenuSelect = sfx_select01;
soundMenuBackout = sfx_deselect01;
soundMenuUnitNavi = sfx_navi03;
soundMenuUnitCycle = sfx_switch03;
soundMenuHPCycle = sfx_select06;
soundMenuRankChange = sfx_step01b;
soundMenuRankLockIn = sfx_switch02;
soundMatchStart = sfx_polyAlert01;
soundUnitGrab = sfx_navi13a;
soundUnitSwap = sfx_navi13b;
soundUnitGenerate = sfx_slash02;
soundUnitPromotion = sfx_powerup03;
soundUnitFormation = sfx_charge05;
soundUnitDamage = sfx_damage11;
soundUnitDie = sfx_build00;
soundFastForward = sfx_boost01a;
soundCastleDamage = sfx_die02;
soundShootArrow = sfx_shot04;
soundThrowDagger = sfx_slash04;
soundExplode = sfx_explosion02;
soundHeroAppears = sfx_special00;
soundWinCampaign = sfx_special01;
