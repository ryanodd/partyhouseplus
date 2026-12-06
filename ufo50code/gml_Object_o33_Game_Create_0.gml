scr33_InitConstants();
scr33_InitUnitClasses();
state = STATE_MODE_SELECT;
prevState = state;
futureState = state;
subState = 0;
futureSubState = 0;
stateTimer = 0;
numPlayers = global.numPlayers;
player = 1;
mode = MODE_WAR;
metaMode = META_STORY;
campaignWinner = false;
difficulty = DIFF_MEDIUM;
lvl = 1;
midScenario = false;
timer = 0;
flicker10 = false;
flicker8 = false;
flicker12 = false;
flicker8by24 = false;
aiTimer = 0;
debugOn = false;
mostPos = 0;
mostHits = 0;
mostCollect = 0;
scrInputClear();
titleY = 0;
instance_create(0, 0, o33_Camera);
instance_create(-100, -100, o33_TestProjectile);
instance_create(-100, -100, o33_FogDrawer);
cameraX = 0;
cameraY = 0;
scout = false;
unitPool[1] = ds_list_create();
unitPool[2] = ds_list_create();
reservePool[1] = ds_list_create();
reservePool[2] = ds_list_create();
battleList[1] = ds_list_create();
battleList[2] = ds_list_create();
atomPool = ds_list_create();

for (i = 0; i < ATOM_POOL_SIZE; i++)
    ds_list_set(atomPool, i, i);

wallStack = ds_list_create();
ray_bounce_list = array_create(16);
scr33_LoadLevel(0);
fontFancy = global.fontGrimstone;
fontFancyBold = global.fontGrimstone;
fontFancyNoBG = global.fontFancyShort;
fontTall = global.fontTall;
fontDefault = global.fontDefault;
zoom_blackout_w[0] = 9;
zoom_blackout_h[0] = 4;
zoom_blackout_w[1] = 17;
zoom_blackout_h[1] = 12;
zoom_blackout_w[2] = 21;
zoom_blackout_h[2] = 16;
zoom_blackout_w[3] = 23;
zoom_blackout_h[3] = 18;
zoom_blackout_w[4] = 24;
zoom_blackout_h[4] = 19;
scrRandomize(0);
scrMessageSet("");

if (global.attractMode)
{
    state = STATE_LEVEL_GEN;
    prevState = state;
    futureState = state;
    mode = MODE_SKIRMISH;
    metaMode = META_MATCH;
    difficulty = DIFF_MEDIUM;
    scr33_LoadLevel(-1);
    room_goto(rm33_DiscLordsBattle);
    numPlayers = 0;
}

scrLoadGame();

if (!newGameCreated)
    scrResetSpeedRun();

var _BLANK = -1;
bgmTrig = false;
soundGetGold = sfx_coin01;
soundGetCrystal = sfx_collect11;
soundNope = sfx_nope03;
soundBirdMail = sfx_bird00;
soundMenuNavi = sfx_navi09;
soundMenuBack = sfx_deselect01;
soundMenuSelect = sfx_select10;
soundMenuGameStart = sfx_special12;
soundScroll = sfx_transition02;
soundShopNavi = sfx_navi00;
soundShopSubmenu = sfx_switch01;
soundHireDisk = sfx_powerup03;
soundLearnSkill = sfx_powerup05d;
soundClaimMine = sfx_build00;
soundReturnHome = sfx_step02;
soundDiskNavi = sfx_navi13a;
soundDiskSelect = sfx_select14;
soundDiskShoot = sfx_toss06;
soundDiskDamage[0] = sfx_damage13a;
soundDiskDamage[1] = sfx_damage13b;
soundDiskDamage[2] = sfx_damage13c;
soundDiskHeal = sfx_ice00;
soundDiskDrained = sfx_magic07c;
soundDiskPoisoned = sfx_weird00a;
soundDiskStunned = sfx_elec01;
soundDiskBolstered = sfx_magic07b;
soundDiskDie = sfx_explosion06;
soundDiskDieFog = sfx_die10;
soundDiskInSand = sfx_sand00;
soundDiskInWater = sfx_splash00;
soundProjectile[UnknownEnum.Value_1] = sfx_toss04a;
soundProjectile[UnknownEnum.Value_2] = sfx_magic04;
soundProjectile[UnknownEnum.Value_4] = sfx_whistle01;
soundProjectile[UnknownEnum.Value_5] = sfx_slash03;
soundProjectile[UnknownEnum.Value_8] = sfx_magic04;
soundProjectile[UnknownEnum.Value_3] = _BLANK;
soundProjectile[UnknownEnum.Value_6] = _BLANK;
soundProjectile[UnknownEnum.Value_7] = _BLANK;
soundFireBurst = sfx_burn03a;

enum UnknownEnum
{
    Value_1 = 1,
    Value_2,
    Value_3,
    Value_4,
    Value_5,
    Value_6,
    Value_7,
    Value_8
}
