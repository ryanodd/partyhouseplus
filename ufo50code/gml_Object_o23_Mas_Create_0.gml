scr23_Constants();
scrInputClear();
scrRandomize(3939);
EVENT_DEBUG = 0;
EVENT_STAGE_INIT = 1;
EVENT_SCORE_SORT = 2;
EVENT_TURN_ORDER = 3;
var n = 0;
STATE_CHARACTER_SELECT = n;
n++;
STATE_STAGE_INTRO = n;
n++;
STATE_GAMEPLAY = n;
n++;
STATE_RESULTS_PRE = n;
n++;
STATE_RESULTS = n;
n++;
STATE_STAGE_POST = n;
n++;
STATE_WIN = n;
n++;
STATE_GAME_OVER = n;
n++;
STATE_CREDITS = n;
n++;
n = 0;
ST_NAME = n;
n++;
ST_SCORE = n;
n++;
ST_CONTESTANT_ID = n;
n++;
ST_SCORE_BUFFER = n;
n++;
holeName[0] = scrString("hole1");
holeBGM[0] = bgm23_gameplay;
holeRoom[0] = rm23_Pingolf00;
holeSub[0] = 0;
holeLength[0] = 2;
holePar[0] = 3;
holeName[1] = scrString("hole2");
holeBGM[1] = bgm23_gameplay;
holeRoom[1] = rm23_Pingolf00;
holeSub[1] = 1;
holeLength[1] = 2;
holePar[1] = 3;
holeName[2] = scrString("hole3");
holeBGM[2] = bgm23_gameplay;
holeRoom[2] = rm23_Pingolf00;
holeSub[2] = 2;
holeLength[2] = 3;
holePar[2] = 4;
holeName[3] = scrString("hole4");
holeBGM[3] = bgm23_gameplay;
holeRoom[3] = rm23_Pingolf00;
holeSub[3] = 3;
holeLength[3] = 3;
holePar[3] = 4;
holeName[4] = scrString("hole5");
holeBGM[4] = bgm23_single;
holeRoom[4] = rm23_Pingolf00;
holeSub[4] = 4;
holeLength[4] = 1;
holePar[4] = 2;
holeName[5] = scrString("hole6");
holeBGM[5] = bgm23_gameplay;
holeRoom[5] = rm23_Pingolf00;
holeSub[5] = 5;
holeLength[5] = 3;
holePar[5] = 4;
holeName[6] = scrString("hole7");
holeBGM[6] = bgm23_gameplay;
holeRoom[6] = rm23_Pingolf01;
holeSub[6] = 0;
holeLength[6] = 2;
holePar[6] = 3;
holeName[7] = scrString("hole8");
holeBGM[7] = bgm23_gameplay;
holeRoom[7] = rm23_Pingolf01;
holeSub[7] = 1;
holeLength[7] = 3;
holePar[7] = 4;
holeName[8] = scrString("hole9");
holeBGM[8] = bgm23_single;
holeRoom[8] = rm23_Pingolf01;
holeSub[8] = 2;
holeLength[8] = 1;
holePar[8] = 1;
holeName[9] = scrString("hole10");
holeBGM[9] = bgm23_gameplay;
holeRoom[9] = rm23_Pingolf01;
holeSub[9] = 3;
holeLength[9] = 2;
holePar[9] = 3;
holeName[10] = scrString("hole11");
holeBGM[10] = bgm23_gameplay;
holeRoom[10] = rm23_Pingolf01;
holeSub[10] = 4;
holeLength[10] = 3;
holePar[10] = 4;
holeName[11] = scrString("hole12");
holeBGM[11] = bgm23_gameplay;
holeRoom[11] = rm23_Pingolf01;
holeSub[11] = 5;
holeLength[11] = 2;
holePar[11] = 3;
holeName[12] = scrString("hole13");
holeBGM[12] = bgm23_single;
holeRoom[12] = rm23_Pingolf02;
holeSub[12] = 0;
holeLength[12] = 1;
holePar[12] = 4;
holeName[13] = scrString("hole14");
holeBGM[13] = bgm23_rain;
holeRoom[13] = rm23_Pingolf02;
holeSub[13] = 1;
holeLength[13] = 2;
holePar[13] = 3;
holeName[14] = scrString("hole15");
holeBGM[14] = bgm23_rain;
holeRoom[14] = rm23_Pingolf02;
holeSub[14] = 2;
holeLength[14] = 4;
holePar[14] = 4;
holeName[15] = scrString("hole16");
holeBGM[15] = bgm23_gameplay;
holeRoom[15] = rm23_Pingolf02;
holeSub[15] = 3;
holeLength[15] = 2;
holePar[15] = 3;
holeName[16] = scrString("hole17");
holeBGM[16] = bgm23_rain;
holeRoom[16] = rm23_Pingolf02;
holeSub[16] = 4;
holeLength[16] = 2;
holePar[16] = 3;
var _holeNameTemp = scrString("hole18");

if (global.language == global.LANG_JAPANESE)
    _holeNameTemp = string_replace(_holeNameTemp, "18", "１８");

holeName[17] = _holeNameTemp;
holeBGM[17] = bgm23_rain;
holeRoom[17] = rm23_Pingolf02;
holeSub[17] = 5;
holeLength[17] = 3;
holePar[17] = 6;
state = STATE_CHARACTER_SELECT;
subState = 0;
step = 0;
t = 0;
tFlash = 0;
tStars = 0;
xSpawn = x;
ySpawn = y;
drawPlayerStats = false;
player[0] = -4;
player[1] = -4;

if (inRecordOrPlayback())
{
    scr23_AttractMode();
}
else if (!global.g23_menu)
{
    event_user(EVENT_STAGE_INIT);
    scr23_SetState(STATE_STAGE_INTRO);
}
else
{
    navi[0] = 0;
    navi[1] = -1;
    selection[0] = false;
    selection[1] = false;
    
    if (global.numPlayers == 2)
        navi[1] = 1;
    
    specialGolfers = false;
    
    if (global.cheatID == 1)
        specialGolfers = true;
    
    set_xview(-500);
    scr23_SetState(STATE_CHARACTER_SELECT, true);
}

shotCount[0] = 0;
shotCount[1] = 0;
endingType = 0;
winnerPlayer = -1;
dsScore = ds_grid_create(4, 8);

for (var i = 0; i < 8; i++)
{
    ds_grid_set(dsScore, ST_CONTESTANT_ID, i, i);
    mugshot[i] = i + 6;
}

ds_grid_set(dsScore, ST_NAME, 0, scrString("player1"));
ds_grid_set(dsScore, ST_NAME, 1, scrString("computer1"));
ds_grid_set(dsScore, ST_NAME, 2, scrString("computer2"));
ds_grid_set(dsScore, ST_NAME, 3, scrString("computer3"));
ds_grid_set(dsScore, ST_NAME, 4, scrString("computer4"));
ds_grid_set(dsScore, ST_NAME, 5, scrString("computer5"));
ds_grid_set(dsScore, ST_NAME, 6, scrString("computer6"));
ds_grid_set(dsScore, ST_NAME, 7, scrString("computer7"));

if (global.numPlayers == 2)
    ds_grid_set(dsScore, ST_NAME, 1, scrString("player2"));

for (var i = 0; i < global.numPlayers; i++)
    mugshot[i] = global.g23_playerGolfer[i];

if (global.g23_menu)
{
    scrResetSpeedRun();
    scrLoadGame();
}

depth = -500;
bgmInit = false;
soundCharacterSelectNavi = sfx_navi08;
soundCharacterSelectSelection = sfx_select09;
soundCharacterSelectJumpIn = sfx_special05;
soundStageInit = sfx_special04d;
soundScoreEntryLoop = sfx_text_loop00a;
soundScoreCalculate = sfx_money_loop00;
soundRankUp = sfx_rank00a;
soundRankDown = sfx_rank00b;
soundCameraActivate = sfx_switch02;
soundCameraRelease = sfx_deselect00;
soundShotCharge = sfx_charge00;
soundOvercharge = sfx_explosion02;
soundShotStrong = sfx_club00a;
soundShotWeak = sfx_club00b;
soundDunk = sfx_dunk00;
soundSlideNormal = sfx_slash07;
soundSlideFire = sfx_slash08;
soundHitStrong[0] = sfx_bonk01a;
soundHitStrong[1] = sfx_bonk01b;
soundHitStrong[2] = sfx_bonk01c;
soundHitWeak[0] = sfx_bonk02a;
soundHitWeak[1] = sfx_bonk02b;
soundHitWeak[2] = sfx_bonk02c;
soundHitFire[0] = sfx_bonk03a;
soundHitFire[1] = sfx_bonk03b;
soundHitFire[2] = sfx_bonk03c;
soundHitSand = sfx_sand00;
soundHitIce = sfx_glass00;
soundTrashBreak[0] = sfx_crush00a;
soundTrashBreak[1] = sfx_crush00b;
soundTrashBreak[2] = sfx_crush00c;
soundTrampolineBounce = sfx_jump01;
soundBumperBig = sfx_bumper00a;
soundBumperSmall = sfx_bumper00a;
soundEnemyDestroy = sfx_sand01;
soundWaterSkip = sfx_skip00;
soundWaterSplash = sfx_splash00;
soundInPit = sfx_drop02;
soundInHole = sfx_hole00;
soundConfetti = sfx_explosion01;
soundDmClose = sfx_select10;
