if (!NEW_MULTIPLAYER)
{
    gear[HP] = 2;
    gear[MEDKITS] = 1;
    gear[SHIELD] = 2;
    gear[DEFLECT] = 2;
    gear[TRIGGER] = 2;
    gear[DAMAGE] = 1;
    gear[SPREAD] = 1;
    gear[BOUNCE] = 1;
    gear[PUSH] = 1;
    gear[CLONE] = 1;
    gear[WALK] = 2;
    gear[DASH] = 2;
    gear[MINES] = 2;
    gear[REMOTE] = 1;
    gear[SPRAY] = 2;
    gear[LURE] = 1;
    
    repeat (2)
    {
        var i;
        
        do
            i = scrIRandomRange(0, NUM_GEAR - 1);
        until (gear[i] >= 0);
        
        gear[i] = -1;
    }
}
else
{
    var totalGearLevels = 0;
    
    for (var i = 0; i < NUM_GEAR; i++)
    {
        gear[i] = GEAR_LEVELS[i];
        totalGearLevels += GEAR_LEVELS[i];
    }
    
    var loseAmt = scrIRandomRange(18, totalGearLevels);
    
    repeat (loseAmt)
    {
        var i;
        
        do
            i = scrIRandomRange(0, NUM_GEAR - 1);
        until (gear[i] >= 1);
        
        gear[i]--;
        
        if (gear[i] == 0)
            gear[i] = -1;
    }
}

with (o30_Threat)
    instance_destroy();

ds_list_clear(threatPool);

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

var startingThreats;

if (!NEW_MULTIPLAYER)
    startingThreats = 2;
else
    startingThreats = 1;

repeat (startingThreats)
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

SHOW_PRICES = false;

if (NEW_MULTIPLAYER)
    SHOW_METER = true;
else
    SHOW_METER = false;

futureState = STATE_2P_GAMBLE;
