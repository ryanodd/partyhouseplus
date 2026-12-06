depth = -301;
scrRandomize(3939);
state = -1;
substate = 0;
miscCount = 0;

if (global.attractMode)
    state = -2;

tutFreeze = false;
endCreateX = 96;
endCreateY = 32;
set_yview(8);
alarm[1] = -1;
arenaX = 96;
arenaY = 32;
arenaWidth = 12;
arenaHeight = 12;
rank = 0;
myScore = 0;
savedTotalPrev = 0;
savedTotal = 0;
potionType = 0;
activeInput = false;
makeMush = false;
lastFloorStar = -1;
debugOn = false;

for (i = 0; i < (arenaWidth / 2); i++)
{
    for (j = 0; j < (arenaHeight / 2); j++)
    {
        obj = instance_create(arenaX + (32 * i), arenaY + (32 * j), o27_bgFloor);
        
        if (i == 0)
            obj.loc = 1;
    }
}

if (global.attractMode)
{
    instance_create(144, 48, o27__Follower);
    instance_create(176, 48, o27__Follower);
    instance_create(208, 48, o27__Follower);
    instance_create(208, 128, o27_FloorGenTut);
    instance_create(x, y, o27_BG);
    rank = 4;
}
else
{
    event_perform(ev_other, ev_user0);
    event_perform(ev_other, ev_user0);
    instance_create(0, 0, o27_FloorGen);
    instance_create(x, y, o27_BG);
}

GOLD_GOAL = 200;
CHERRY_GOAL = 20000;
GARDEN_GOAL = 10;
scrInputClear();
scrLoadGame();
scrResetSpeedRun();
bgmTrig = false;
metaCounter = 0;
