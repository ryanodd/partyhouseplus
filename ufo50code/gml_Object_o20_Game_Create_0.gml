scr20_InitConstants();
depth = 50;
state = STATE_INTRO;

if (global.cheatID == 1)
    state = STATE_LEVEL_GEN;

if (global.cheatID == 2)
    state = STATE_JOB_SELECTION;

if (global.cheatID == 3)
    state = STATE_SEED_SELECTION;

if (global.cheatID == 4)
    state = STATE_LEVEL_GEN;

if (global.cheatID == 5)
    state = STATE_LEVEL_GEN;

futureState = state;
prevState = state;
subState = 0;
prevSubState = 0;
stateTimer = 0;

for (var p = 0; p < 2; p++)
{
    playerX[p] = -10;
    playerY[p] = -10;
}

moveX = 0;
moveY = 0;
directionX = 0;
directionY = 0;
selectorX[0] = 0;
selectorX[1] = 0;
selectorBlink = 0;
bSelectorX = 0;
bSelectorY = 0;
prevSelectionX = 0;
prevSelectionY = 0;
sSelectorY = 0;
newKills = 0;
newKillTimer = 0;
endCondition = 0;
numPlayers = global.numPlayers;
cp = 0;
card = -4;
configY = 0;
practiceMode = false;
skipStreakMenu = false;
randSeed = 0;
metaCounter = 0;
scrRandomize(3939);
font20 = global.fontDefault;
scrSetFont(font20);
fontTall = global.fontTall;
scrMessageSet("");
msgInputs = false;
scrInputClear();
scrLoadGame();
scr20_AttractMode();
textSoundBuffered = false;
tBlackScreen = 0;
tStinger = 0;
soundNaviA = sfx_polyNavi00;
soundNaviB = sfx_navi00;
soundNaviC = sfx_navi01;
soundSelectA = sfx_select00;
soundSelectB = sfx_polySelect00;
soundSelectC = sfx_select01;
soundText = sfx_text00;
soundChainWarn = sfx_warn00;
soundEvolve = sfx_evolve_loop;
soundUnlock = sfx_polyUnlock00;
soundDrop = sfx_drop00;
soundDeselect = sfx_deselect00;
soundInactive = sfx_nope00;
soundEnergyCollect = sfx_polyScore00;
soundAntiEnergyCollect = sfx_penalty00;
soundPurchase = sfx_upgrade00;
soundFellInHole = sfx_drop00;
soundSquished = sfx_die00;
soundEggAppear = sfx_warn01;
soundExplode = sfx_explosion00;
soundEnergyOverflow = sfx_warn00;
soundEnemyAppear = sfx_polyWarp00;
soundWallRaiseLower = sfx_crumble00;
soundRest = sfx_time00;
soundMove = sfx_move00;
soundPowerUp = sfx_polyPowerUp00;
soundPoisoned = sfx_die20a;
