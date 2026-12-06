if (!instance_exists(mapObj))
{
    futureState = STATE_MAP;
    exit;
}

if (textMessagePos < textMessageLength)
    aiTimer = 1;

if ((aiTimer % 40) != 0)
    exit;

if (mapObj.type == MO_SCROLL)
{
    var loops = 0;
    var cancelChoice;
    
    do
    {
        cancelChoice = false;
        selX = scrIRandomRange(0, upgradesAvail - 1);
        selUpgrade = scroll[selX];
        selUpgradeName = upgradeInfo[selUpgrade][UP_NAME];
        selUpgradeDesc = upgradeInfo[selUpgrade][UP_DESC];
        selUpgradeNameFull = upgradeInfo[selUpgrade][UP_FULL_NAME];
        
        if (selUpgrade == UP_MINING)
        {
            var numMines = 0;
            
            with (o33_GoldMine)
            {
                if (player == other.player)
                    numMines++;
            }
            
            if (numMines == 0)
                cancelChoice = true;
        }
        
        if (selUpgrade == UP_BALLISTICS)
        {
            var numRangeUnits = 0;
            
            for (var i = 0; i < ds_list_size(unitPool[player]); i++)
            {
                var u = ds_list_find_value(unitPool[player], i);
                
                if (unitList[u].projCost > 0)
                    numRangeUnits++;
            }
            
            if (numRangeUnits < 2)
                cancelChoice = true;
        }
        
        loops++;
        
        if (loops >= 10)
            cancelChoice = false;
    }
    until (!cancelChoice);
    
    fire2pressed = true;
    exit;
}

if (mapObj.type == MO_TAVERN)
{
    if (subState == 41)
    {
        if (unitList[mapObj.v1].cost > gold[player] && unitList[mapObj.v2].cost > gold[player] && unitList[mapObj.v3].cost > gold[player])
        {
            selX = 0;
            selY = 1;
            fire2pressed = true;
            exit;
        }
        
        if (ds_list_size(unitPool[player]) >= POOL_SIZE && ds_list_size(reservePool[player]) >= RESERVE_SIZE)
        {
            selX = 0;
            selY = 1;
            fire2pressed = true;
            exit;
        }
        
        if (instance_exists(selUnit))
        {
            var loops = 0;
            
            do
            {
                var r = scrChoose(1, 2, 2);
                
                if (selUnit.projCost > 0)
                {
                    var numRangeUnits = 0;
                    
                    for (var i = 0; i < ds_list_size(unitPool[player]); i++)
                    {
                        var u = ds_list_find_value(unitPool[player], i);
                        
                        if (unitList[u].projCost > 0)
                            numRangeUnits++;
                    }
                    
                    if (numRangeUnits >= (crystalStart[player] + 2))
                        r = 2;
                }
                
                if (selUnit.type == UnknownEnum.Value_6)
                {
                    var numSpiders = 0;
                    
                    for (var i = 0; i < ds_list_size(unitPool[player]); i++)
                    {
                        var u = ds_list_find_value(unitPool[player], i);
                        
                        if (unitList[u].type == UnknownEnum.Value_6)
                            numSpiders++;
                    }
                    
                    if (numSpiders >= 3)
                        r = 2;
                }
                
                if (r == 1 && gold[player] >= selUnit.cost)
                {
                    fire2pressed = true;
                }
                else
                {
                    loops++;
                    
                    if (loops >= 25)
                    {
                        selX = 0;
                        selY = 1;
                        fire2pressed = true;
                        exit;
                    }
                    
                    selX++;
                    
                    if (selX > 2)
                        selX = 0;
                    
                    if (selX == 0)
                        selUnit = unitList[mapObj.v1];
                    
                    if (selX == 1)
                        selUnit = unitList[mapObj.v2];
                    
                    if (selX == 2)
                        selUnit = unitList[mapObj.v3];
                }
            }
            until (fire2pressed == true);
        }
    }
    
    if (subState == 42)
    {
        var bumpUnit = ds_list_find_value(unitPool[player], rSelX);
        
        if (instance_exists(selUnit))
        {
            while (true)
            {
                var r = scrChoose(1, 2);
                
                if (r == 1 && unitList[bumpUnit].cost <= selUnit.cost)
                {
                    fire2pressed = true;
                    exit;
                }
                else
                {
                    rSelX++;
                    bumpUnit = ds_list_find_value(unitPool[player], rSelX);
                    
                    if (rSelX == (ds_list_size(unitPool[player]) - 1))
                    {
                        fire2pressed = true;
                        exit;
                    }
                }
            }
        }
    }
}

enum UnknownEnum
{
    Value_6 = 6
}
