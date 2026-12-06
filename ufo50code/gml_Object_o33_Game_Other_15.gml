scrRandomize(0);

if (mode == MODE_SKIRMISH)
{
    for (var p = 1; p <= 2; p++)
    {
        leadership[p] = lvlLeadership[p];
        crystalStart[p] = lvlCrystalStart[p];
        gold[p] = lvlGold[p];
        
        for (var i = 0; i < NUM_UPGRADES; i++)
            upgrades[p][i] = lvlUpgrades[p][i];
    }
    
    goldGone = true;
    terrainNW = lvlTerrainNW;
    terrainNE = lvlTerrainNE;
    terrainSW = lvlTerrainSW;
    terrainSE = lvlTerrainSE;
    inCastle = lvlInCastle;
    ds_list_clear(unitPool[1]);
    ds_list_clear(unitPool[2]);
    
    if (lvlUnitDefault)
    {
        do
        {
            for (var p = 1; p <= 2; p++)
            {
                ds_list_clear(unitPool[p]);
                totalValue[p] = 0;
                totalUnits[p] = 0;
                var numRangeUnits = 0;
                
                do
                {
                    var u;
                    
                    do
                        u = scrIRandomRange(1, UC_NUM_UNITS);
                    until (lvlUnitOn[u] && (u != UnknownEnum.Value_12 || numRangeUnits >= 1));
                    
                    if (unitList[u].projCost > 0)
                        numRangeUnits++;
                    
                    ds_list_add(unitPool[p], u);
                    totalValue[p] += unitList[u].cost;
                    totalUnits[p] += 1;
                }
                until (totalValue[p] >= (8 * UC_AVERAGE_COST) || totalUnits[p] >= 8);
            }
        }
        until (abs(totalValue[1] - totalValue[2]) <= (UC_AVERAGE_COST / 2));
        
        if (totalValue[1] <= totalValue[2])
        {
            attacker = 1;
            defender = 2;
        }
        else
        {
            attacker = 2;
            defender = 1;
        }
        
        if (metaMode == META_STORY)
        {
            attacker = 1;
            defender = 2;
        }
    }
    else
    {
        for (var p = 1; p <= 2; p++)
        {
            for (var i = 0; i < POOL_SIZE; i++)
            {
                if (lvlUnitStart[p][i] > 0)
                    ds_list_add(unitPool[p], lvlUnitStart[p][i]);
            }
        }
        
        attacker = 1;
        defender = 2;
    }
}

crystals[1] = crystalStart[1];
crystals[2] = crystalStart[2];
fogMargin = 0;
turnCount = 0;
fogAlpha = 0;
fogAlphaTimer = 0;
var numUnits = ds_list_size(unitPool[1]) + ds_list_size(unitPool[2]);
var unitsUnder16 = 16 - numUnits;
fogTurnStart = FOG_TURN_START - floor(unitsUnder16 / 2);

if (lvlDifficulty != DIFF_CURRENT)
    difficulty = lvlDifficulty;

scr33_LoadAI(difficulty);

if (lvlArenaDefault)
{
    scrShuffle(atomPool);
    var k = 0;
    
    for (var i = 0; i < LEVEL_WIDTH; i++)
    {
        for (var j = 0; j < LEVEL_HEIGHT; j++)
        {
            if (lvlExtraGold)
            {
                do
                    k++;
                until (ds_list_find_value(atomPool, k) != 1 && ds_list_find_value(atomPool, k) != 4 && ds_list_find_value(atomPool, k) != 14 && ds_list_find_value(atomPool, k) != 5);
            }
            
            arena[i][j] = ds_list_find_value(atomPool, k);
            k++;
        }
    }
}
else
{
    for (var i = 0; i < LEVEL_WIDTH; i++)
    {
        for (var j = 0; j < LEVEL_HEIGHT; j++)
            arena[i][j] = lvlArena[i][j];
    }
}

if (lvlMaxGoldAndLife)
{
    with (o33_Boulder)
    {
        instance_create(x, y, scrChoose(o33_GoldBoulder, o33_Fountain));
        instance_destroy();
    }
    
    with (o33_Stump)
    {
        instance_create(x, y, scrChoose(o33_GoldBoulder, o33_Fountain));
        instance_destroy();
    }
    
    with (o33_Crystal)
    {
        instance_create(x, y, scrChoose(o33_Gold, o33_Potion));
        instance_destroy();
    }
}

if (goldGone)
{
    with (o33_Gold)
    {
        var r = scrIRandomRange(1, 5);
        
        if (r == 1)
            instance_create(x, y, o33_Crystal);
        
        if (r == 2)
            instance_create(x, y, o33_Potion);
        
        instance_destroy();
    }
    
    with (o33_GoldBoulder)
    {
        instance_create(x, y, o33_Boulder);
        instance_destroy();
    }
}

if (lvlExtraGold)
{
    with (o33_Potion)
    {
        instance_create(x, y, o33_Gold);
        instance_destroy();
    }
    
    with (o33_Boulder)
    {
        instance_create(x, y, o33_GoldBoulder);
        instance_destroy();
    }
    
    with (o33_Fountain)
    {
        instance_create(x, y, o33_GoldBoulder);
        instance_destroy();
    }
}

if (crystalStart[1] == 0)
{
    with (o33_Crystal)
    {
        var r = scrIRandomRange(1, 3);
        
        if (r == 2)
            instance_create(x, y, o33_Potion);
        
        instance_destroy();
    }
    
    with (o33_CrystalBig)
    {
        with (o33___Wall)
        {
            if (owner == other.id)
                instance_destroy();
        }
        
        instance_create(x, y, o33_Mountain);
        instance_destroy();
    }
}

if (lvlExcludeLifeGain)
{
    with (o33_Fountain)
    {
        instance_create(x, y, scrChoose(o33_GoldBoulder, o33_Boulder, o33_Boulder));
        instance_destroy();
    }
    
    with (o33_Potion)
    {
        if (scrChoose(0, 1) == 0)
            instance_create(x, y, scrChoose(o33_Crystal, o33_Gold));
        
        instance_destroy();
    }
}

if (lvlExcludeSand)
{
    with (o33_Sand)
        instance_destroy();
}

if (inCastle)
    lvlExcludeWater = true;

if (lvlExcludeWater)
{
    with (o33_Water)
        instance_destroy();
}

with (o33__CircleObstacle)
{
    destX = -1;
    destY = -1;
}

with (o33___Wall)
{
    destX = -1;
    destY = -1;
}

with (o33__Environment)
{
    destX = -1;
    destY = -1;
}

for (var i = 0; i < LEVEL_WIDTH; i++)
{
    for (var j = 0; j < LEVEL_HEIGHT; j++)
    {
        var atomID = arena[i][j];
        var atomY = floor(atomID / ATOM_POOL_WIDTH);
        var atomX = atomID - (ATOM_POOL_WIDTH * atomY);
        var atomLeft = atomX * ATOM_WIDTH;
        var atomRight = (atomX + 1) * ATOM_WIDTH;
        var atomTop = atomY * ATOM_HEIGHT;
        var atomBottom = (atomY + 1) * ATOM_HEIGHT;
        
        with (o33__CircleObstacle)
        {
            if (bbox_left >= atomLeft && bboxRight() <= atomRight && bbox_top >= atomTop && bboxBottom() <= atomBottom)
            {
                destX = i;
                destY = j;
            }
        }
        
        with (o33___Wall)
        {
            if (bbox_left >= atomLeft && bboxRight() <= atomRight && bbox_top >= atomTop && bboxBottom() <= atomBottom)
            {
                destX = i;
                destY = j;
            }
        }
        
        with (o33__Environment)
        {
            if (bbox_left >= atomLeft && bboxRight() <= atomRight && bbox_top >= atomTop && bboxBottom() <= atomBottom)
            {
                destX = i;
                destY = j;
            }
        }
    }
}

var atomWidth = ATOM_WIDTH;
var atomHeight = ATOM_HEIGHT;
var levelBorder = LEVEL_BORDER;

with (o33__CircleObstacle)
{
    if (destX == -1 || destY == -1)
    {
        instance_destroy();
    }
    else
    {
        var relX = x - (floor(x / atomWidth) * atomWidth);
        x = (destX * atomWidth) + levelBorder + relX;
        pX = x + radius;
        var relY = y - (floor(y / atomHeight) * atomHeight);
        y = (destY * atomHeight) + levelBorder + relY;
        pY = y + radius;
    }
}

with (o33___Wall)
{
    if (destX == -1)
    {
        instance_destroy();
    }
    else
    {
        var relX = x - (floor(x / atomWidth) * atomWidth);
        x = (destX * atomWidth) + levelBorder + relX;
        var relY = y - (floor(y / atomHeight) * atomHeight);
        y = (destY * atomHeight) + levelBorder + relY;
    }
}

with (o33__Environment)
{
    if (destX == -1)
    {
        instance_destroy();
    }
    else
    {
        var relX = x - (floor(x / atomWidth) * atomWidth);
        x = (destX * atomWidth) + levelBorder + relX;
        var relY = y - (floor(y / atomHeight) * atomHeight);
        y = (destY * atomHeight) + levelBorder + relY;
    }
}

var c;

if (lvlMapCamp[1] && inCastle == 1)
    c = 0;
else if (lvlMapCamp[2] && inCastle == 2)
    c = 0;
else if (inCastle)
    c = 288;
else
    c = 0;

tile_layer_delete(3000);
tile_layer_delete(2900);

for (var i = 0; i < room_width; i += 32)
{
    for (var j = 0; j < room_height; j += 32)
    {
        var t = scrIRandomRange(1, 5);
        tile_add(bg33_MarbleHeroes, (t * 32) + c, 0, 32, 32, i, j, 3000);
    }
}

with (o33_Water)
{
    tile_add(bg33_MarbleHeroes, 96 + c, 256, 32, 32, x, y, 2900);
    tile_add(bg33_MarbleHeroes, 32 + c, 256, 32, 32, x - 32, y, 2950);
    tile_add(bg33_MarbleHeroes, 96 + c, 192, 32, 32, x, y - 32, 2950);
    tile_add(bg33_MarbleHeroes, 160 + c, 256, 32, 32, x + 32, y, 2950);
    tile_add(bg33_MarbleHeroes, 96 + c, 320, 32, 32, x, y + 32, 2950);
    tile_add(bg33_MarbleHeroes, 64 + c, 192, 32, 32, x - 32, y - 32, 2975);
    tile_add(bg33_MarbleHeroes, 128 + c, 192, 32, 32, x + 32, y - 32, 2975);
    tile_add(bg33_MarbleHeroes, 64 + c, 320, 32, 32, x - 32, y + 32, 2975);
    tile_add(bg33_MarbleHeroes, 128 + c, 320, 32, 32, x + 32, y + 32, 2975);
}

with (o33_Sand)
{
    tile_add(bg33_MarbleHeroes, 96 + c, 416, 32, 32, x, y, 2900);
    tile_add(bg33_MarbleHeroes, 32 + c, 416, 32, 32, x - 32, y, 2950);
    tile_add(bg33_MarbleHeroes, 96 + c, 352, 32, 32, x, y - 32, 2950);
    tile_add(bg33_MarbleHeroes, 160 + c, 416, 32, 32, x + 32, y, 2950);
    tile_add(bg33_MarbleHeroes, 96 + c, 480, 32, 32, x, y + 32, 2950);
    tile_add(bg33_MarbleHeroes, 64 + c, 352, 32, 32, x - 32, y - 32, 2975);
    tile_add(bg33_MarbleHeroes, 128 + c, 352, 32, 32, x + 32, y - 32, 2975);
    tile_add(bg33_MarbleHeroes, 64 + c, 480, 32, 32, x - 32, y + 32, 2975);
    tile_add(bg33_MarbleHeroes, 128 + c, 480, 32, 32, x + 32, y + 32, 2975);
}

scr33_BuildPerimeter(c);
futureState = STATE_ARMY_SETUP;

enum UnknownEnum
{
    Value_12 = 12
}
