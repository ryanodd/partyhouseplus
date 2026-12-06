STATE_LEVEL_INTRO = 0;
STATE_LEVEL_GEN = 1;
STATE_LEVEL_PLAY = 2;
STATE_RESPAWN = 3;
STATE_LEVEL_COMPLETE = 4;
STATE_GAME_OVER = 5;
STATE_GAME_INTRO = 6;
STATE_GAME_ENDING = 7;
STATE_CREDITS = 8;
STATE_MIDDLE_SCENE = 9;
STATE_MODE_SELECT = 10;
STATE_LEVEL_SELECT = 11;
AFTER_LEVEL_LIFE_BONUS = 0;
ALLOW_SUPER_CHAINING = true;
CHERRY_GOAL = 75;
OXYGEN_MAX = 128;
NUM_START_LIVES = 20;
MODE_ARCADE = 0;
MODE_SCORE_ATTACK = 1;
scr29_DefineObjectList();
state = STATE_GAME_INTRO;
prevState = state;
futureState = state;
subState = 0;
stateTimer = 0;
numPlayers = global.numPlayers;
currPlayer = -1;
lvl = 1;
myLives = NUM_START_LIVES - 1;
pointCounter = 0;
hp = 1;
flicker8 = false;
timer = 0;
exitTimer = 0;
checkPointScroll = false;
checkPointID = -4;
topY = 0;
botY = room_height;
introPlayed = false;
lvlUnlockTimer = 0;
newLifeRecordTimer = 0;
newLifeRecordLvl = 0;
holdToQuitMessage = 0;
scrRandom(39);
scrMessageSet("");
scrLoadGame();
scrInputClear();
scr29_AttractMode();

if (global.cheatID > 0)
{
    if (global.cheatID == 3)
    {
        lvl = 1;
        highestLevel[global.numPlayers] = 11;
        
        for (var i = 1; i <= 11; i++)
            bestScores[global.numPlayers][i] = NUM_START_LIVES;
        
        futureState = STATE_LEVEL_SELECT;
    }
    else if (global.cheatID == 2)
    {
        state = STATE_LEVEL_INTRO;
        prevState = state;
        futureState = state;
        set_view(0, 0);
        currPlayer = 0;
        NUM_START_LIVES = 150;
        bestScores[global.numPlayers][1] = NUM_START_LIVES;
        myLives = NUM_START_LIVES - 1;
    }
    else if (global.cheatID == 1)
    {
        state = STATE_LEVEL_INTRO;
        prevState = state;
        futureState = state;
        set_view(0, 0);
        currPlayer = 0;
        NUM_START_LIVES = 40;
        bestScores[global.numPlayers][1] = NUM_START_LIVES;
        myLives = NUM_START_LIVES - 1;
    }
    else if (global.cheatID == 4 || global.cheatID == 5)
    {
        state = STATE_LEVEL_GEN;
        prevState = state;
        futureState = state;
        set_view(0, 0);
        currPlayer = 0;
    }
}

textSoundTrig = false;
tBgmStart = -1;
soundNavi = sfx_navi01;
soundSelect = sfx_select00;
soundNope = sfx_nope03;
soundCancel = sfx_deselect02;
soundText = sfx_text_loop01c;
soundNewLifeRecord = sfx_special02;
soundPlayerJump = sfx_jump03;
soundPlayerSpawn = sfx_toss05;
soundPlayerActivate = sfx_land00;
soundPlayerDie = sfx_deselect00;
soundExtendSmall = sfx_special00;
soundExtendBig = sfx_special12;
soundSacrificeTorpedo = sfx_toss00;
soundSacrificeBomb = sfx_explosion02;
soundSacrificeStoneGround = sfx_crumble00;
soundSacrificeStoneAir = sfx_drop00;
soundTorpedoStick = sfx_crack00;
soundStoneLand = sfx_kneel00;
soundEaten = sfx_decrease00;
soundDeathByPlant = sfx_build00;
soundCrush[0] = sfx_crack01a;
soundCrush[1] = sfx_crack01b;
soundCrush[2] = sfx_crack01c;
soundCrush[3] = sfx_crack01d;
soundCrush[4] = sfx_crack01e;
soundDamage = sfx_damage03;
soundSwitchOn = sfx_transition06;
soundSwitchOff = sfx_deselect01;
soundWaterSplash = sfx_plop00;
soundWaterLevelChange = sfx_swim00a;
soundWaterUnblock = sfx_burst00;
soundCatchFire = sfx_burn00;
soundCheckpoint = sfx_powerup02;
soundLaser = sfx_laser02;
soundExplosion = sfx_explosion07e;
soundBossJawOpen = sfx_open01;
soundBossShoot = sfx_shot11;
soundDamageBossBird = sfx_die11f;
soundDamageBossMan = sfx_die11l;
soundBossDie = sfx_explosion08;
