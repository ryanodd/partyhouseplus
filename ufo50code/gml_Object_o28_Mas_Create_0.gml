depth = -200;
scrInputClear();
setup = 50;
nextSetup = 0;
t = 0;
countdown = 4;
winState = 0;
set_view(0, 224);
winnerChar = 0;
multip = false;

if (global.numPlayers == 2)
    multip = true;

navi[0] = 0;

if (multip)
    navi[1] = 1;
else
    navi[1] = 9;

naviSel[0] = 0;
naviSel[1] = 0;
playerSel[0] = 0;
playerSel[1] = 1;
cb = 0;
rCount = -1;
uCount = 0;
tLaunch = 0;
sUfo[0] = sUFO;
sUfo[1] = sUFOSilver;
sUfo[2] = s28_UfoB;
sUfo[3] = s28_UfoC;
sUfo[4] = s28_UfoD;
sUfo[5] = s28_UfoE;
pointPos[0] = 1;
pointPos[1] = 2;
pointPos[2] = 3;
pointPos[3] = 5;
pointPos[4] = 7;
pointPos[5] = 9;
currStage = 0;
tPSpawn = 0;
tRank = 0;
goalPos = 0;
p1InGoal = false;
p2InGoal = false;
dsRank = ds_grid_create(2, 6);
dsScore = ds_grid_create(3, 6);
dsScorePrev = ds_grid_create(2, 6);

for (var i = 0; i < 6; i++)
{
    ds_grid_set(dsRank, 0, i, -1);
    ds_grid_set(dsRank, 1, i, 99 + i);
    ds_grid_set(dsScore, 0, i, 0);
    ds_grid_set(dsScore, 1, i, 0);
    ds_grid_set(dsScore, 2, i, 0);
    ds_grid_copy(dsScorePrev, dsScore);
}

x = 192;
y = 108;
var snum = instance_number(o28_Spawn);

if (snum > 0)
{
    for (var i = 0; i < snum; i++)
    {
        spawn[i] = instance_nearest(x, y, o28_Spawn);
        x += 384;
    }
}

bgmTrig = false;
iCrowd = 0;

for (var i = 0; i < 96; i++)
{
    crowd[i] = 0;
    
    if (scrIRandomRange(0, 3) != 0)
    {
        iCrowd[i] = scrChoose(0, 1);
        crowd[i] = scrIRandomRange(1, 6);
    }
}

xUfoCuts = -96;
sinUfoCuts = 270;

for (var i = 0; i < 6; i++)
    iUfoCuts[i] = i;

crowd[23] = 0;
crowd[29] = 0;
crowd[30] = 0;
crowd[45] = 0;
crowd[46] = 0;
crowd[52] = 0;
crowd[53] = 0;
crowd[54] = 0;
crowd[68] = 0;
crowd[69] = 0;
crowd[70] = 0;
crowd[71] = 0;
crowd[77] = 0;
crowd[78] = 0;
crowd[93] = 0;
crowd[94] = 0;
lapP1TimeStamp = 0;
lapP2TimeStamp = 0;
raceP1TimeStamp = 0;
raceP2TimeStamp = 0;
kills[0] = 0;
kills[1] = 0;
scrLoadGame();
scrResetSpeedRun();

if (global.attractMode)
{
    setup = 0;
    playerSel[0] = -1;
    playerSel[1] = -1;
    set_yview(0);
    currStage = scrIRandomRange(0, 7);
    nview = currStage * 384;
    set_xview(nview);
    dsList = ds_list_create();
    
    for (var i = 0; i < 6; i++)
        ds_list_add(dsList, i);
    
    scrShuffle(dsList);
    
    for (var i = 0; i < 6; i++)
        ds_grid_set(dsScore, 0, i, ds_list_find_value(dsList, i));
    
    ds_list_destroy(dsList);
    dsList = -1;
}

tBGM = 0;
trigEndPhaseBGM = false;
