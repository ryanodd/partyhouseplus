scrRandomize(1024);
scrInputClear();
GARDEN_GOAL = 3;
CHERRY_SCORE_TIER = 50000;
currZone = UnknownEnum.Value_0;
state = 20;
step = 0;
t = 0;
timerActive = false;
tTimer = 0;
p1 = -4;
weaponCurr = 0;
sizSpawn = 500;
iSpawn = 0;
tLifeRefill = 0;
tWeaponGet = 0;
tScreenShake = 0;
instance_create(x, y, o24_Dimmer);
scrLoadGame();
camMode = 1;

if (global.g24_warp == 0)
    xCamMin = floor(global.g24_xSpawn / 192) * 192;
else
    xCamMin = floor(global.g24_xSpawn / 384) * 384;

xCamMax = xCamMin + 3840;
xCamPrev = xCamMin;
yCamMin = scrQuantize(global.g24_ySpawn, 224, 1);
yCamMax = yCamMin;
yCamPrev = yCamMin;
set_view(xCamMin, yCamMin);
tCamSnap = 0;
depth = -500;
textCount = 0;
textLine = 0;
cutsImg = 0;
var strBreak = scrStringSplit("intro_01", 42, 2);
cutsText[0] = strBreak[0];
cutsText[1] = strBreak[1];
strBreak = scrStringSplit("intro_02", 42, 2);
cutsText[2] = strBreak[0];
cutsText[3] = strBreak[1];
strBreak = scrStringSplit("intro_03", 42, 2);
cutsText[4] = strBreak[0];
cutsText[5] = strBreak[1];
strBreak = scrStringSplit("intro_04", 42, 2);
cutsText[6] = strBreak[0];
cutsText[7] = strBreak[1];
strBreak = scrStringSplit("intro_05", 42, 2);
cutsText[8] = strBreak[0];
cutsText[9] = strBreak[1];
strBreak = scrStringSplit("intro_06", 42, 2);
cutsText[10] = strBreak[0];
cutsText[11] = strBreak[1];
strBreak = scrStringSplit("intro_07", 42, 2);
cutsText[12] = strBreak[0];
cutsText[13] = strBreak[1];
strBreak = scrStringSplit("intro_08", 42, 2);
cutsText[14] = strBreak[0];
cutsText[15] = strBreak[1];
strScore = scrString("score");
strTime = scrString("time");
strTheEnd = scrString("the_end");
var i = 0;
xDebugWarp[i] = 1473;
yDebugWarp[i] = 3504;
i++;
xDebugWarp[i] = 2976;
yDebugWarp[i] = 3504;
i++;
xDebugWarp[i] = 3504;
yDebugWarp[i] = 3504;
i++;
xDebugWarp[i] = 3648;
yDebugWarp[i] = 3024;
i++;
xDebugWarp[i] = 4880;
yDebugWarp[i] = 3056;
i++;
xDebugWarp[i] = 5808;
yDebugWarp[i] = 3056;
i++;
xDebugWarp[i] = 7120;
yDebugWarp[i] = 3200;
i++;
xDebugWarp[i] = 7376;
yDebugWarp[i] = 3280;
i++;
xDebugWarp[i] = 7728;
yDebugWarp[i] = 3504;
i++;
xDebugWarp[i] = 8176;
yDebugWarp[i] = 2656;
i++;
xDebugWarp[i] = 8016;
yDebugWarp[i] = 2528;
i++;
xDebugWarp[i] = 6848;
yDebugWarp[i] = 2608;
i++;
xDebugWarp[i] = 6560;
yDebugWarp[i] = 1888;
i++;
xDebugWarp[i] = 7872;
yDebugWarp[i] = 1936;
i++;
xDebugWarp[i] = 8704;
yDebugWarp[i] = 1664;
i++;
xDebugWarp[i] = 9248;
yDebugWarp[i] = 1712;
i++;
xDebugWarp[i] = 10992;
yDebugWarp[i] = 1712;
i++;
scr24_AttractMode();
introSkipCount = 0;

if (global.playIntro)
    state = 80;
else
    scrResetSpeedRun();

tBgmStart = -1;
zoneBgm[UnknownEnum.Value_0] = bgm24_stage1A;
zoneBgm[UnknownEnum.Value_1] = bgm24_stage1B;
zoneBgm[UnknownEnum.Value_2] = bgm24_stage2A;
zoneBgm[UnknownEnum.Value_3] = bgm24_stage2B;
zoneBgm[UnknownEnum.Value_4] = bgm24_stage3A;
zoneBgm[UnknownEnum.Value_5] = bgm24_stage3B;
zoneBgm[UnknownEnum.Value_6] = bgm24_specialRoom;
zoneBgm[UnknownEnum.Value_7] = bgm24_miniboss;
zoneBgm[UnknownEnum.Value_8] = bgm24_boss;
soundTextLoop = sfx_text_loop00c;
soundPlayerDie = sfx_damage06c;
soundPlayerDontDie = sfx_damage07b;
soundPlayerBounce = sfx_damage09b;
soundPlayerWarp = sfx_polyWarp00;
soundPlayerRevive = sfx_polyHoly00;
soundSoulSpawn = sfx_spawn00;
soundSoulDie = sfx_die04;
soundFragmentCollect = sfx_collect12;
soundSoulGuard = sfx_shot18b;
soundSoulTracker = sfx_laser01;
soundShotWeakNormal = sfx_shot26a;
soundShotWeakCharge = sfx_shot26b;
soundShotFireNormal = sfx_shot28a;
soundShotFireCharge = sfx_shot28b;
soundShotSpreadNormal = sfx_shot29a;
soundShotSpreadCharge = sfx_shot29b;
soundShotHomingNormal = sfx_shot27a;
soundShotHomingCharge = sfx_shot27b;
soundItemScoreSmall = sfx_collect09a;
soundItemScoreBig = sfx_collect09b;
soundItemTime = sfx_charge04;
soundItemBellLoop = sfx_special_loop00;
soundItemLife = sfx_special16;
soundItemWeapon = sfx_powerup03;
soundItemTalisman = sfx_special13;
soundItemLotus = sfx_shatter00;
soundEggCrack = sfx_crack00;
soundEggHatch = sfx_burst00;
soundFamiliarHint = sfx_warn06;
soundFrogItemJump = sfx_metal02;
soundSecretTrigger = sfx_warp01;
soundSecretSpawn = sfx_collect11;
soundTimeBonus = sfx_collect02;
soundWeaponWheel = sfx_spin03;
soundCycleScore = sfx_magic04;
soundBridgeDrop = sfx_select12a;
soundFireHazard = sfx_burn04;
soundBulletBounce = sfx_jump02;
soundEnemyLandHard = sfx_thud05;
soundCloudShot = sfx_elec01;
soundFoolSpearToss = sfx_toss01;
soundPlantShot = sfx_shot17;
soundTrollJump = sfx_jump04;
soundSpewerShot = sfx_crack01b;
soundBorkusJump = sfx_jump00;
soundBorkusBombDrop = sfx_dash01;
soundBigBomb = sfx_explosion02;
soundFrogTongue[0] = sfx_frog00a;
soundFrogTongue[1] = sfx_frog00b;
soundQuakeStart = sfx_rumble01b;
soundQuakeShake = sfx_rumble01a;
soundSpearTrapSwitch = sfx_switch04;
soundSpearTrapMove = sfx_stab00;
soundTriyeShot = sfx_laser02;
soundBatTrigger = sfx_die11k;
soundWingerAttack = sfx_die15;
soundSlasherAttack = sfx_dash02;
soundFishEmerge = sfx_splash00;
soundSpiritShot = sfx_shot23;
soundLordShot = sfx_shot23;
soundSnipShot = sfx_burn05;
soundEnemyDamage = sfx_damage12b;
soundEnemyNoDamage = sfx_metal00;
soundDeathType1[0] = sfx_burn03a;
soundDeathType1[1] = sfx_burn03b;
soundDeathType1[2] = sfx_burn03c;
soundDeathType2 = sfx_burn02;
soundDeathType3[UnknownEnum.Value_4] = sfx_die11h;
soundDeathType3[UnknownEnum.Value_7] = sfx_die11f;
soundDeathType3[UnknownEnum.Value_8] = sfx_move01;
soundDeathType3[UnknownEnum.Value_13] = sfx_die11c;
soundDeathType3[UnknownEnum.Value_17] = sfx_flap02;
soundDeathType3[UnknownEnum.Value_25] = sfx_die11o;
soundDeathType3[UnknownEnum.Value_23] = sfx_crash00;
soundDeathType3[UnknownEnum.Value_27] = sfx_drill00;
soundDeathType3[UnknownEnum.Value_30] = sfx_stab02;
soundDeathType4[0] = sfx_explosion07a;
soundDeathType4[1] = sfx_explosion07e;
soundDeathType4[2] = sfx_explosion07f;
soundDeathType5 = sfx_thud03;
soundDeathType6 = sfx_grind07;
soundDeathType7 = sfx_die18;

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3,
    Value_4,
    Value_5,
    Value_6,
    Value_7,
    Value_8,
    Value_13 = 13,
    Value_17 = 17,
    Value_23 = 23,
    Value_25 = 25,
    Value_27 = 27,
    Value_30 = 30
}
