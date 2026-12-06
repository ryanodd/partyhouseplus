depth = -200;
scrInputClear();
expNeed[1] = 50;
expNeed[2] = 100;
expNeed[3] = 200;
expNeed[4] = 400;
expNeed[5] = 800;
expNeed[6] = 1500;
expNeed[7] = 2600;
expNeed[8] = 4400;
expNeed[9] = 7000;
expNeed[10] = 10000;
expNeed[11] = 13000;
expNeed[12] = 16000;
expNeed[13] = 18000;
expNeed[14] = 19000;
expNeed[15] = 20000;
expNeed[16] = 99999;
hpMax[1] = 500;
hpMax[2] = 550;
hpMax[3] = 600;
hpMax[4] = 700;
hpMax[5] = 850;
hpMax[6] = 1000;
hpMax[7] = 1200;
hpMax[8] = 1400;
hpMax[9] = 1600;
hpMax[10] = 1800;
hpMax[11] = 2000;
hpMax[12] = 2100;
hpMax[13] = 2200;
hpMax[14] = 2300;
hpMax[15] = 2400;
hpMax[16] = 2500;
iCuts[0][0] = -1;
tCuts[0][0] = 120;
iCuts[0][1] = 0;
tCuts[0][1] = 20;
iCuts[0][2] = 1;
tCuts[0][2] = 150;
iCuts[0][3] = 2;
tCuts[0][3] = 30;
iCuts[0][4] = 3;
tCuts[0][4] = 30;
iCuts[0][5] = 4;
tCuts[0][5] = 180;
iCuts[0][6] = 5;
tCuts[0][6] = 20;
iCuts[0][7] = -1;
tCuts[0][7] = 60;
iCuts[0][8] = 6;
tCuts[0][8] = 20;
iCuts[0][9] = 7;
tCuts[0][9] = 120;
iCuts[0][10] = 8;
tCuts[0][10] = 60;
iCuts[0][11] = 9;
tCuts[0][11] = 240;
iCuts[0][12] = 10;
tCuts[0][12] = 20;
iCuts[0][13] = -1;
tCuts[0][13] = 60;
iCuts[0][14] = 11;
tCuts[0][14] = 20;
iCuts[0][15] = 12;
tCuts[0][15] = 150;
iCuts[0][16] = 13;
tCuts[0][16] = 150;
iCuts[0][17] = 14;
tCuts[0][17] = 210;
iCuts[0][18] = 15;
tCuts[0][18] = 20;
iCuts[0][19] = -1;
tCuts[0][19] = 60;
iCuts[0][20] = 16;
tCuts[0][20] = 20;
iCuts[0][21] = 17;
tCuts[0][21] = 180;
iCuts[0][22] = 18;
tCuts[0][22] = 180;
iCuts[0][23] = 19;
tCuts[0][23] = 240;
iCuts[0][24] = -1;
tCuts[0][24] = 180;
iCuts[0][25] = -9;
tCuts[0][25] = -1;
iCuts[1][0] = -1;
tCuts[1][0] = 120;
iCuts[1][1] = 0;
tCuts[1][1] = 20;
iCuts[1][2] = 1;
tCuts[1][2] = 150;
iCuts[1][3] = 2;
tCuts[1][3] = 30;
iCuts[1][4] = 3;
tCuts[1][4] = 30;
iCuts[1][5] = 4;
tCuts[1][5] = 180;
iCuts[1][6] = 5;
tCuts[1][6] = 20;
iCuts[1][7] = -1;
tCuts[1][7] = 60;
iCuts[1][8] = 6;
tCuts[1][8] = 20;
iCuts[1][9] = 7;
tCuts[1][9] = 120;
iCuts[1][10] = 8;
tCuts[1][10] = 60;
iCuts[1][11] = 9;
tCuts[1][11] = 240;
iCuts[1][12] = 10;
tCuts[1][12] = 20;
iCuts[1][13] = -1;
tCuts[1][13] = 60;
iCuts[1][14] = 20;
tCuts[1][14] = 20;
iCuts[1][15] = 21;
tCuts[1][15] = 150;
iCuts[1][16] = 22;
tCuts[1][16] = 150;
iCuts[1][17] = 23;
tCuts[1][17] = 210;
iCuts[1][18] = 24;
tCuts[1][18] = 20;
iCuts[1][19] = -1;
tCuts[1][19] = 60;
iCuts[1][20] = 25;
tCuts[1][20] = 20;
iCuts[1][21] = 26;
tCuts[1][21] = 180;
iCuts[1][22] = 27;
tCuts[1][22] = 30;
iCuts[1][23] = 28;
tCuts[1][23] = 30;
iCuts[1][24] = 29;
tCuts[1][24] = 300;
iCuts[1][25] = 30;
tCuts[1][25] = 90;
iCuts[1][26] = 31;
tCuts[1][26] = 90;
iCuts[1][27] = -1;
tCuts[1][27] = 180;
iCuts[1][28] = -9;
tCuts[1][28] = -1;
var n = 0;
ACTION_ATTACK = n;
n++;
ACTION_ATTACK_TARGETED = n;
n++;
ACTION_ATTACK_DOUBLE = n;
n++;
ACTION_ATTACK_WEAKEST = n;
n++;
ACTION_ARM = n;
n++;
ACTION_DEFEND = n;
n++;
ACTION_HIDE = n;
n++;
ACTION_EXPOSE = n;
n++;
ACTION_HEAL = n;
n++;
ACTION_REVIVE = n;
n++;
ACTION_ESCAPE = n;
n++;
ACTION_PASS = n;
n++;
battleOptionString[ACTION_ATTACK] = scrString("bo_attack");
battleOptionString[ACTION_HEAL] = scrString("bo_heal");
battleOptionString[ACTION_REVIVE] = scrString("bo_revive");
battleOptionString[ACTION_DEFEND] = scrString("bo_defend");
battleOptionString[ACTION_PASS] = scrString("bo_pass");
battleOptionString[ACTION_ESCAPE] = scrString("bo_escape");

if (!global.g19_dataLoaded)
{
    scrLoadGame();
    global.g19_dataLoaded = true;
    
    if (!saveExists)
        scrResetSpeedRun();
    
    scrRandomize(50);
    scr19_AttractMode();
}

state = 0;
swimState = 0;
battleState = 0;
t = 0;
cb = 0;
damageTest = 0;
currDepth = 0;
seaDepth = 3590;
eSpawnRate = 300;
tSpawn = eSpawnRate + 300;
bossBattle = false;

for (var i = 0; i < 3; i++)
{
    lifePre[i] = global.g19_life[i];
    tDamageFeedback[i] = 0;
}

lizCurr = 0;
tBattle = 0;
tInputDly = 0;
lizNext = false;
elmBoost = 0;
elmAtk = 0;
enemyShake = 0;
eDefendee = -1;
drawCoin = false;
drawRelic = false;
criticalHit = false;
textBox[0] = "";
textBox[1] = "";
textBox[2] = "";
textBoxLines = 1;
xBattleBG = 0;
yBattleBG = 0;

if (room == rm19_divers02)
{
    xBattleBG = 384;
    yBattleBG = 0;
}

if (room == rm19_divers03)
{
    xBattleBG = 0;
    yBattleBG = 144;
}

if (room == rm19_divers04 || room == rm19_divers07)
{
    xBattleBG = 384;
    yBattleBG = 144;
}

if (room == rm19_divers05)
{
    xBattleBG = 0;
    yBattleBG = 288;
}

if (room == rm19_divers06)
{
    xBattleBG = 384;
    yBattleBG = 288;
}

camOffset = 32;
screenShake = 0;
var itemTotal = ds_grid_width(global.g19_dsItem);
var shopItemCount = 0;
var shopItemType = 0;

for (var i = 0; i < itemTotal; i++)
{
    itemEquipCount[i] = 0;
    itemCurrAvailable[i] = 0;
    
    if (ds_grid_get(global.g19_dsItem, i, 7) != -1)
    {
        if (ds_grid_get(global.g19_dsItem, i, 1) != shopItemType)
        {
            shopItemType = ds_grid_get(global.g19_dsItem, i, 1);
            shopItemCount = 0;
        }
        
        itemListShop[shopItemType][shopItemCount] = i;
        shopItemCount++;
    }
}

for (var i = 0; i < 3; i++)
{
    lizSpiked[i] = 0;
    
    for (var j = 0; j < 2; j++)
    {
        var ii = (i * 2) + j;
        
        if (global.g19_invEquip[ii] != -1)
            itemEquipCount[global.g19_invEquip[ii]]++;
        
        if (global.g19_invEquip[ii] == 49)
            lizSpiked[i] = true;
    }
}

if (global.cheatID == 1)
    global.g19_invStock[65] = 3;

pageInit = false;
pageLen = -1;
stateTrans = 0;
tTrans = 0;
stepTrans = 0;
modeTrans = 0;
iRest = 0;
currMenu = 9;
nextMenu = 0;
subMenu = 0;
menuSel = 0;
tMenuDly = 0;
txtSurface[0] = scrString("menu_shop");
txtSurface[1] = scrString("menu_loadout");
txtSurface[2] = scrString("menu_dive");
txtBattle0[0] = "";
txtBattle0[1] = "";
txtBattle0[2] = scrString("bo_pass");
txtBattle0[3] = scrString("bo_escape");
txtBattle1[0] = "";
txtBattle1[1] = "";
storeText = 0;
storeTextCount = 0;
scr19_StoreText("store_welcome", 0);
scr19_StoreText("store_thanks", 2);
scr19_StoreText("store_cant_afford", 4);
scr19_StoreText("store_no_room", 6);
scr19_StoreText("game_meta_message_19", 8, 0);
endingType = 0;
stepCuts = 0;
tEnd = -1;
scr19_PropPlace(room);

for (var i = 0; i < 3; i++)
{
    lizLevel[i] = 0;
    lifeMax[i] = 0;
}

scr19_PlayerLevel();

if (global.g19_spawnmode == 0)
{
    global.g19_spawnmode = 1;
}
else
{
    lizard = instance_create(global.g19_xspawn, global.g19_yspawn, o19_Lizard);
    veil = instance_create(x, y, o19_Veil);
    lizard.facedir = global.g19_spawndir;
    
    if (global.g19_spawndir == 0)
    {
        lizard.xspeed = 1;
        lizard.holdRight = true;
    }
    else if (global.g19_spawndir == 1)
    {
        lizard.yspeed = -1;
        lizard.holdUp = true;
    }
    else if (global.g19_spawndir == 2)
    {
        lizard.xspeed = -1;
        lizard.holdLeft = true;
    }
    else if (global.g19_spawndir == 3)
    {
        lizard.yspeed = 1;
        lizard.holdDown = true;
    }
    
    stateTrans = 2;
    dirTrans = global.g19_spawndir;
    state = 1;
}

bgmMode = 0;

if (room == rm19_divers08)
{
    scrBGM(bgm19_green);
    bgmMode = 1;
}

if (room == rm19_divers03)
{
    scrBGM(bgm19_red);
    bgmMode = 1;
}

soundMainMenuNavi = sfx_navi00;
soundMainMenuSelect = sfx_select04;
soundMainMenuReturn = sfx_reverse00;
soundDive = sfx_polyAlert01;
soundTransition = sfx_transition05;
soundListNavi = sfx_navi11;
soundTargetNavi = sfx_navi09;
soundTargetBank = sfx_charge02;
soundTabNavi = sfx_navi03;
soundBattleNavi = sfx_navi12;
soundBattleSelect = sfx_select14;
soundBattleWin = sfx_special10;
soundLevelUp = sfx_special11;
soundPlayerDamageA = sfx_damage03;
soundPlayerDamageB[0] = sfx_damage06a;
soundPlayerDamageB[1] = sfx_damage06b;
soundPlayerDamageB[2] = sfx_damage06c;
soundPlayerDie = sfx_die10;
soundDeselect = sfx_deselect01;
soundNope = sfx_nope02;
soundItemBuy = sfx_money_loop00;
soundItemSet = sfx_navi06;
soundItemEquip = sfx_switch02;
soundItemUnequip = sfx_drop00;
soundItemSwap = sfx_magic04;
soundMapEnemySwimA[0] = sfx_swim01a;
soundMapEnemySwimA[1] = sfx_swim01b;
soundMapEnemySwimA[2] = sfx_swim01c;
soundMapEnemySpawn = sfx_spawn00;
soundMapEnemyJump = sfx_toss03;
soundMapEnemyShot = sfx_shot12;
soundMapEnemyContact = sfx_warn06;
soundSwitch = sfx_switch05;
soundTextbox = sfx_select11;
soundOpenInventory = sfx_warn04;
soundOpenChest = sfx_special04d;
soundBombDrop = sfx_drop01;
soundBombExplode = sfx_thud03;
soundBattleTransition = sfx_wave00;
soundHeal = sfx_magic05;
soundLeech = sfx_buzz00;
soundRevive = sfx_magic06;
soundMist = sfx_toss02;
soundAttackSpear = sfx_slash04;
soundAttackHammer = sfx_slash02;
soundAttackShield = sfx_elec02;
soundEnemyDefend = sfx_slash13;
soundEnemyArm = sfx_switch04;
soundEnemyHide = sfx_warp01;
soundEnemyExpose = sfx_grind04;
soundEnemyDamageDefault = sfx_damage03;
soundEnemyDamageSlime = sfx_damage07a;
soundEnemyDamageElec = sfx_damage07b;
soundEnemyDamageShell = sfx_damage07c;
soundGetEmblem = sfx_thud03;
soundEndingThud = sfx_thud00;
