debugBoss = false;
scrRandomize(39);
scr05_InitConstants();
ROUND_NUM = 10;
BOSS_HEALTH = 10;
SCORE_GOAL = 30000;
SCORE_BASE_TIME_BONUS = 15000;
SCORE_MINUTE_PENALTY = 250;
SCORE_PIECE_BONUS = 1000;
SCORE_WIN_BONUS = 10000;
GARDEN_GOAL = 5;
DEATH_ANIMATIONS = false;
STARTING_PIECE_COUNT = 15;

if (global.cheatID == 1)
    STARTING_PIECE_COUNT = 25;

STARTING_TOWNIE_COUNT = 2;

if (global.cheatID == 2)
    STARTING_TOWNIE_COUNT = 0;

DEMON_MINOR_ADD[1] = 8;
DEMON_MAJOR_ADD[1] = 0;
DEMON_ELDER_ADD[1] = 0;
HOLE_ADD[1] = 1;
PIECE_GAIN[1] = 0;
DEMON_MINOR_ADD[2] = 9;
DEMON_MAJOR_ADD[2] = 0;
DEMON_ELDER_ADD[2] = 0;
HOLE_ADD[2] = 1;
PIECE_GAIN[2] = 15;
DEMON_MINOR_ADD[3] = 9;
DEMON_MAJOR_ADD[3] = 1;
DEMON_ELDER_ADD[3] = 0;
HOLE_ADD[3] = 1;
PIECE_GAIN[3] = 10;
DEMON_MINOR_ADD[4] = 9;
DEMON_MAJOR_ADD[4] = 2;
DEMON_ELDER_ADD[4] = 0;
HOLE_ADD[4] = 1;
PIECE_GAIN[4] = 20;
DEMON_MINOR_ADD[5] = 9;
DEMON_MAJOR_ADD[5] = 3;
DEMON_ELDER_ADD[5] = 0;
HOLE_ADD[5] = 1;
PIECE_GAIN[5] = 15;
DEMON_MINOR_ADD[6] = 9;
DEMON_MAJOR_ADD[6] = 3;
DEMON_ELDER_ADD[6] = 1;
HOLE_ADD[6] = 1;
PIECE_GAIN[6] = 10;
DEMON_MINOR_ADD[7] = 9;
DEMON_MAJOR_ADD[7] = 3;
DEMON_ELDER_ADD[7] = 2;
HOLE_ADD[7] = 1;
PIECE_GAIN[7] = 20;
DEMON_MINOR_ADD[8] = 9;
DEMON_MAJOR_ADD[8] = 3;
DEMON_ELDER_ADD[8] = 3;
HOLE_ADD[8] = 1;
PIECE_GAIN[8] = 15;
DEMON_MINOR_ADD[9] = 9;
DEMON_MAJOR_ADD[9] = 3;
DEMON_ELDER_ADD[9] = 4;
HOLE_ADD[9] = 1;
PIECE_GAIN[9] = 15;
DEMON_MINOR_ADD[10] = 0;
DEMON_MAJOR_ADD[10] = 0;
DEMON_ELDER_ADD[10] = 0;
HOLE_ADD[10] = 0;
PIECE_GAIN[10] = 13;
INTRO_TEXT[0] = scrStringExt("intro_1", 0, 48, 0);
INTRO_TEXT[1] = scrStringExt("intro_2", 0, 48, 0);
INTRO_TEXT[2] = scrStringExt("intro_3", 0, 48, 0);
INTRO_TEXT[3] = scrStringExt("intro_4", 0, 48, 0);
INTRO_TEXT[4] = scrStringExt("intro_5", 0, 48, 0);
INTRO_TEXT[5] = scrStringExt("intro_6", 0, 48, 0);
INTRO_TEXT[6] = scrStringExt("intro_7", 0, 48, 0);
INTRO_LINE_WIDTH = 128;
pieceBag = ds_list_create();
townieBag = ds_list_create();
scr05_InitVariables();
scrInputClear();
scr05_AttractMode();

if (global.cheatID > 0)
    state = STATE_GENERATE_NEXT_ROUND;

if (global.cheatID == 4)
    instance_create(0, 0, o05_GlobalPreview);

scrLoadGame();

for (var j = 0; j < BOARD_HEIGHT; j += 1)
{
    for (var i = 0; i < BOARD_WIDTH; i += 1)
        instance_create(BOARD_OFF_X + (i * SQUARE_WIDTH), BOARD_OFF_Y + (j * SQUARE_HEIGHT), o05_Tile);
}

while (scr05_GetPieceCount(PIECE_TOWNIE) < STARTING_TOWNIE_COUNT)
    scr05_MakePieceRandom(PIECE_TOWNIE);

soundIntroText = sfx_text01;
soundIntroThunder = sfx_thunder00a;
soundNaviA = sfx_navi09;
soundPieceSelect = sfx_navi08;
soundDetonatorSelect = sfx_charge04;
soundPieceRotate = sfx_magic04;
soundPiecePlace = sfx_switch02;
soundInvalidInteraction = sfx_nope02;
soundQuake = sfx_polyRumble00;
soundRocketLaunch = sfx_slash10;
soundSpawnVillager = sfx_special00;
soundExplosion[0] = sfx_explosion03a;
soundExplosion[1] = sfx_explosion03b;
soundExplosion[2] = sfx_explosion03c;
soundExplosion[3] = sfx_explosion04a;
soundExplosion[4] = sfx_explosion04b;
soundExplosion[5] = sfx_explosion04c;
soundSpawnMinorDemon = sfx_crack01e;
soundSpawnMajorDemon = sfx_buzz00;
soundSpawnElderDemon = sfx_drill00;
soundSpawnHole = sfx_spawn00;
soundHeal = sfx_magic05;
soundBossAppear1 = sfx_explosion02;
soundBossAppear2 = sfx_warn06;
soundBossAppear3 = sfx_chain01;
soundBossDie = sfx_explosion08;
soundDisplayStat = sfx_select13;
soundCountVillager = sfx_collect03;
soundCountDemon = sfx_damage05;
soundCancel = sfx_nope02;
soundPieceCount = sfx_score00;
