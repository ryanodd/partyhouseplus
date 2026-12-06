with (o02___Unit)
    instance_destroy();

with (o02_Hourglass)
    instance_destroy();

with (o02_Flag)
    instance_destroy();

for (var i = 0; i < 12; i++)
{
    for (var j = 0; j < 7; j++)
    {
        var getTile = tile_layer_find(1000000, 32 * i, 32 * j);
        
        while (tile_get_left(getTile) >= 192)
            tile_set_region(getTile, tile_get_left(getTile) - 192, tile_get_top(getTile), 32, 32);
    }
}

for (var p = 1; p <= 2; p++)
{
    if (p == 1)
        selX[p] = 64;
    else
        selX[p] = 304;
    
    selY[p] = 114;
    selSprite[p] = s02_SelectorOff;
    selImage[p] = 0;
    selRight[p] = false;
    selLeft[p] = false;
    selUp[p] = false;
    selDown[p] = false;
    selGrab[p] = false;
    selSwapFromX[p] = selX[p];
    selSwapFromY[p] = selY[p];
    selSwapper[p] = -4;
    selStartColumn[p] = 0;
    selSwapping[p] = false;
}

instance_create(184, 0, o02_Hourglass);
turnCounter = 0;
timerMax = TIMER_LENGTH;
fastForward = false;
heroAnnouncementTimer = 0;
moveSpeed = 2;
castleRedHP = levels[lvl][RED_HP];
castleBlueHP = levels[lvl][BLUE_HP];

if (mode == MODE_RANKED)
    genPercent = rank;
else
    genPercent = levels[lvl][AI_BUFF];

genFloat = 0;
genInt = 0;
ds_list_clear(unitPool[RED]);
ds_list_clear(unitPool[BLUE]);

if (players == 2 && lvl == (TOTAL_LEVELS - 1))
{
    for (var i = 0; i < 8; i++)
        ds_list_add(unitPool[RED], custom[RED][i]);
    
    for (var i = 0; i < 8; i++)
        ds_list_add(unitPool[BLUE], custom[BLUE][i]);
}
else if (players == 2 && lvl == TOTAL_LEVELS)
{
    for (var i = 0; i < 8; i++)
        ds_list_add(unitPool[RED], customRandom[RED][i]);
    
    for (var i = 0; i < 8; i++)
        ds_list_add(unitPool[BLUE], customRandom[BLUE][i]);
}
else
{
    for (var i = RED_GRUNTS; i <= RED_SHIELDMEN; i++)
    {
        for (var j = 1; j <= levels[lvl][i]; j++)
            ds_list_add(unitPool[RED], i);
    }
    
    for (var i = BLUE_GRUNTS; i <= BLUE_SHIELDMEN; i++)
    {
        for (var j = 1; j <= levels[lvl][i]; j++)
            ds_list_add(unitPool[BLUE], i);
    }
}

mirrorMatch = true;

if (ds_list_size(unitPool[RED]) != ds_list_size(unitPool[BLUE]))
{
    mirrorMatch = false;
}
else
{
    for (var i = 0; i < ds_list_size(unitPool[RED]); i++)
    {
        if (ds_list_find_value(unitPool[RED], i) != (ds_list_find_value(unitPool[BLUE], i) - 8))
            mirrorMatch = false;
    }
}

bagRandom = false;

if (!mirrorMatch || (players == 1 && mode == MODE_CAMPAIGN))
{
    bagRandom = true;
    scrShuffle(unitPool[RED]);
    scrShuffle(unitPool[BLUE]);
}

bagIndex[RED] = 0;
bagIndex[BLUE] = 0;
hasHero = levels[lvl][HAS_HERO];
castleRedHurt = 0;
castleBlueHurt = 0;
winner = false;
ds_list_clear(promotedUnits[RED]);
ds_list_clear(promotedUnits[BLUE]);
heroCounter[RED] = 0;
heroCounter[BLUE] = 0;
heroCost[RED] = 5;
heroCost[BLUE] = 5;

for (var i = 0; i < castleRedHP; i++)
{
    flag = instance_create(22, 160 - (32 * i), o02_Flag);
    
    with (flag)
    {
        image_speed = 0.1;
        team = RED;
        num = i + 1;
        sprite_index = s02_Flag;
        image_index = scrChoose(0, 1, 2);
    }
}

if (mode != MODE_ENDLESS)
{
    for (var i = 0; i < castleBlueHP; i++)
    {
        flag = instance_create(330, 160 - (32 * i), o02_Flag);
        
        with (flag)
        {
            image_speed = 0.1;
            team = BLUE;
            num = i + 1;
            image_xscale = -1;
            x += 32;
            sprite_index = s02_Flag;
            image_index = scrChoose(0, 1, 2);
        }
    }
}

points = 0;
pointMultiplier = 1;
multBlink = 0;
pointsDelta = 0;
scrSwitchState(STATE_PLAY);
