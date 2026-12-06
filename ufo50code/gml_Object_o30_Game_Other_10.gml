for (var i = 0; i < NUM_GEAR; i++)
    gearSale[i] = false;

var loopEscape = 0;
var saleItem;

do
{
    saleItem = scrIRandomRange(0, NUM_GEAR - 1);
    loopEscape++;
}
until ((gear[saleItem] < GEAR_LEVELS[saleItem] && (GEAR_PRICE[saleItem][gear[saleItem]] - SALE_DISCOUNT) <= money) || loopEscape > 50);

gearSale[saleItem] = true;

for (var i = 0; i < NUM_GEAR; i++)
    gearHike[i] = false;

if (lvl > 2)
{
    loopEscape = 0;
    var hikeItem;
    
    do
    {
        hikeItem = scrIRandomRange(0, NUM_GEAR - 1);
        loopEscape++;
    }
    until ((gear[hikeItem] < GEAR_LEVELS[hikeItem] && hikeItem != saleItem) || loopEscape > 50);
    
    gearHike[hikeItem] = true;
}

with (o30_Threat)
    instance_destroy();

ds_list_clear(threatPool);

if (lvl != LAST_LEVEL)
{
    repeat (4)
        scr30_AddThreat(RABBIT, 5);
    
    repeat (4)
        scr30_AddThreat(WHALE, 9);
    
    repeat (4)
        scr30_AddThreat(PUMPKIN, 6);
    
    repeat (4)
        scr30_AddThreat(TOUCAN, 4);
    
    repeat (2)
        scr30_AddThreat(RUNNER, 9);
    
    repeat (3)
        scr30_AddThreat(FLOWER, 3);
    
    repeat (2)
        scr30_AddThreat(LAVA, 3);
}
else
{
    repeat (2)
        scr30_AddThreat(RABBIT, 6);
    
    repeat (3)
        scr30_AddThreat(WHALE, 9);
    
    repeat (2)
        scr30_AddThreat(PUMPKIN, 9);
    
    repeat (1)
        scr30_AddThreat(TOUCAN, 7);
    
    repeat (1)
        scr30_AddThreat(TOUCAN, 8);
    
    repeat (1)
        scr30_AddThreat(RUNNER, 9);
    
    repeat (1)
        scr30_AddThreat(FLOWER, 6);
    
    repeat (1)
        scr30_AddThreat(LAVA, 3);
}

var topTile;

do
{
    scrShuffle(threatPool);
    topTile = ds_list_find_value(threatPool, 0);
}
until (topTile.type != LAVA && topTile.type != SPAWN);

threatCount = 0;

for (var i = 0; i < THREAT_MAX; i++)
{
    threat[i][TYPE] = -1;
    threat[i][AMT] = 0;
}

if (lvl == LAST_LEVEL)
{
    do
    {
        var newThreat = ds_list_find_value(threatPool, 0);
        ds_list_delete(threatPool, 0);
        
        if (verify(newThreat))
        {
            threat[threatCount][TYPE] = newThreat.type;
            threat[threatCount][AMT] = newThreat.amt;
            threatCount++;
        }
    }
    until (ds_list_empty(threatPool));
}
else if (lvl == 1 && numPlayers == 1)
{
    var newThreat = ds_list_find_value(threatPool, 0);
    ds_list_delete(threatPool, 0);
    
    if (verify(newThreat))
    {
        threat[threatCount][TYPE] = newThreat.type;
        threat[threatCount][AMT] = 2;
        threatCount++;
    }
}
else
{
    var newThreat = ds_list_find_value(threatPool, 0);
    ds_list_delete(threatPool, 0);
    
    if (verify(newThreat))
    {
        threat[threatCount][TYPE] = newThreat.type;
        threat[threatCount][AMT] = newThreat.amt;
        threatCount++;
    }
}

if (lvl != LAST_LEVEL)
    prize = 100;
else
    prize = 3200;

if (global.cheatID == 1 && lvl == 1 && numPlayers == 1)
    prize = 600;

if (lvl == 1 && numPlayers == 1)
    futureState = STATE_PREP_FIGHT;
else
    futureState = STATE_GAMBLE;
