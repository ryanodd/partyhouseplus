depth = -200;
EVENT_DEBUG = 0;
p1 = -4;
p2 = -4;

if (global.numPlayers == 0)
{
    global.numPlayers = 1;
    room_goto(rm46_PhotoShoot06);
    exit;
}

scrInputClear();
scrRandomize(39);
state = 0;
t = 0;
scr46_AttractMode();

if (room == rm46_PhotoShoot06 || room == rm46_PhotoShoot07)
    global.g46_map = false;

if (global.g46_practice == 1)
{
    state = 50;
}
else if (global.g46_map)
{
    global.g46_map = false;
    state = 30;
}

juiceChain = 0;
drawHUD = false;
xIntro = x - 138;
spdIntro = 7;
mapCursor = 1;
scrLoadGame();

if (global.g46_justLaunched)
{
    scrResetSpeedRun();
    global.g46_justLaunched = false;
}

if (room == rm46_PhotoShoot01)
    level = 0;
else if (room == rm46_PhotoShoot02)
    level = 1;
else if (room == rm46_PhotoShoot03)
    level = 2;
else if (room == rm46_PhotoShoot04)
    level = 3;
else if (room == rm46_PhotoShoot05)
    level = 4;
else if (room == rm46_PhotoShoot06)
    level = 5;
else if (room == rm46_PhotoShoot07)
    level = 6;

stageRoom[0] = rm46_PhotoShoot01;
stageRoom[1] = rm46_PhotoShoot02;
stageRoom[2] = rm46_PhotoShoot03;
stageRoom[3] = rm46_PhotoShoot04;
stageRoom[4] = rm46_PhotoShoot05;
stageRoom[5] = rm46_PhotoShoot06;
stageRoom[5] = rm46_PhotoShoot07;
stageName[0] = scrString("level_1");
stageName[1] = scrString("level_2");
stageName[2] = scrString("level_3");
stageName[3] = scrString("level_4");
stageName[4] = scrString("level_5");
stageName[5] = scrString("level_6");
stageName[6] = scrString("level_7");
endText[0][0] = scrString("endingA_1");
endText[1][0] = scrString("endingA_2");
endText[2][0] = scrString("endingA_3");
endText[3][0] = scrString("endingA_4");
endText[4][0] = scrString("endingA_5");
endText[0][1] = scrString("endingB_1");
endText[1][1] = scrString("endingB_2");
endText[2][1] = scrString("endingB_3");
endText[3][1] = scrString("endingB_4");
endText[4][1] = scrString("endingB_5");
xMap[0] = 64;
yMap[0] = 96;
xMap[1] = 128;
yMap[1] = 128;
xMap[2] = 192;
yMap[2] = 160;
xMap[3] = 256;
yMap[3] = 96;
xMap[4] = 288;
yMap[4] = 32;
xMap[5] = 0;
yMap[5] = 0;
xMap[6] = 0;
yMap[6] = 0;
strScore[0] = string_format(global.g46_score[0], 6, 0);
strScore[0] = string_replace_all(strScore[0], " ", "0");
strScore[1] = string_format(global.g46_score[1], 6, 0);
strScore[1] = string_replace_all(strScore[1], " ", "0");
extFlash = 0;
extend[0] = 8000;
extend[1] = 12000;
extend[2] = 16000;
extend[3] = 20000;
extend[4] = 24000;
extend[5] = 28000;
extend[6] = 32000;
extend[7] = 36000;
extbar = floor((global.g46_extscore / extend[global.g46_extchain]) * 6);
camMode = 0;
yThresh = 16;
yShipRef[0] = 0;
yShipRef[1] = 0;
camLerp = 0;
camLerpMax = 60;
set_view(max(0, x - 184), max(0, min(room_height - 208, y - 112)));
menuSel = 0;
endingType = 0;
warningState = 0;
warningTime = 0;
stageBgm[0] = bgm46_stage01;
stageBgm[1] = bgm46_stage02;
stageBgm[2] = bgm46_stage03;
stageBgm[3] = bgm46_stage02;
stageBgm[4] = bgm46_stage05;
stageBgm[5] = bgm46_prologue;
stageBgm[6] = bgm46_boss;
var _soundShotA = sfx_magic01;
var _soundShotB = sfx_shot00;
soundScoreBonusShow = sfx_score01;
soundScoreBonusSum = sfx_special05;
soundPlayerShotNormal = sfx_shot17q;
soundPlayerShotCharge = sfx_shot23;
soundPlayerDie = sfx_explosion06;
soundPhotoJuiceCollect = sfx_collect10a;
soundPhotoReady = sfx_collect11;
soundPhotoTake = sfx_camera00;
soundLifeGet = sfx_magic05;
soundExtendGet = sfx_special12;
soundBalloonPop = sfx_powerup03;
soundBeamRecoil = sfx_spawn01c;
soundEnemyDamage = sfx_damage11;
soundEnemyShield = sfx_metal02;
soundEnemyDiePopcorn = sfx_die14;
soundEnemyDieNormal = sfx_die15;
soundEnemyDieBig = sfx_explosion02;
soundEnemyDieRevenge = sfx_laser00;
soundEnemyDiePhoto = sfx_die16;
soundEnemyKamikaze = sfx_shot18b;
soundBellaShot = _soundShotA;
soundEggShot = sfx_shot04;
soundEggBounce = sfx_bounce00;
soundTrainShot = sfx_shot13;
soundToadedShot = _soundShotB;
soundConductorShotA = sfx_toss03;
soundConductorShotB = sfx_elec01;
soundDinolordWarn = sfx_warn04;
soundDinolordLunge = sfx_toss05;
soundDinolordShotA = _soundShotB;
soundDinolordShotB = _soundShotA;
soundDreamShotA = _soundShotB;
soundDreamShotB = _soundShotA;
soundLiferDie = sfx_spin03;
soundBossDie = sfx_explosion01;

enemy_control = function(arg0)
{
    with (o46__EnemyPar)
    {
        if (!autoControl)
            continue;
        
        if (!popin)
        {
            if (x <= (arg0 + 384))
                popin = true;
        }
        
        if (state == -1)
        {
            if (x < (arg0 + 384 + 32))
            {
                speed = mSpeed;
                state = 0;
            }
        }
        else if (x < (arg0 - 96) || y < -32)
        {
            instance_destroy();
        }
    }
};
