if (!instance_exists(mapObj))
{
    futureState = STATE_MAP;
    exit;
}

if (subState == 0)
{
    if (mapObj.type == MO_GOLD)
        subState = 10;
    
    if (mapObj.type == MO_MINE)
        subState = 20;
    
    if (mapObj.type == MO_SCROLL)
        subState = 30;
    
    if (mapObj.type == MO_TAVERN)
        subState = 40;
}

if (subState == 10)
{
    scrSfx(soundGetGold, 60);
    subState = 11;
    gold[player] += mapObj.v1;
    goldDelta += mapObj.v1;
    mapObj.destroy = true;
    var fx = instance_create(mapObj.x, mapObj.y, o33_GoldFX);
    
    if (instance_exists(fx))
        fx.value = mapObj.v1;
    
    if (!aiTurn)
        scrMessageSet(scrStringExt("found_gold", mapObj.v1, MESSAGE_MAX, 0));
}

if (subState == 11)
{
    futureState = STATE_MAP;
    exit;
}

if (subState == 20)
{
    subState = 21;
    
    if (mapObj.player != player)
    {
        scrSfx(soundClaimMine, 60);
        mapObj.player = player;
        
        if (!aiTurn)
            scrMessageSet(scrStringExt("claimed_mine", "*", MESSAGE_MAX, 0));
    }
}

if (subState == 21)
{
    futureState = STATE_MAP;
    exit;
}

if (subState == 30)
{
    mapObj.destroy = true;
    
    if (!aiTurn)
    {
        scrSfx(soundShopNavi, 50);
        scrMessageSet(scrStringExt("found_scroll", mapObj.v1, MESSAGE_MAX, 0));
    }
    
    var upgradeCount = 0;
    
    for (var i = 0; i < NUM_UPGRADES; i++)
    {
        if (upgrades[player][i])
            upgradeCount++;
    }
    
    var upgradeTotal = 0;
    
    for (var i = 0; i < NUM_UPGRADES; i++)
    {
        if (lvlUpgradeOn[i])
            upgradeTotal++;
    }
    
    upgradesAvail = upgradeTotal - upgradeCount;
    
    if (upgradesAvail > 3)
        upgradesAvail = 3;
    
    if (upgradesAvail <= 0)
    {
        if (!aiTurn)
            scrMessageSet(scrStringExt("nothing_to_learn", mapObj.v1, MESSAGE_MAX, 0));
        
        futureState = STATE_MAP;
        exit;
    }
    
    for (u = 0; u < 3; u++)
        scroll[u] = -1;
    
    var u = 0;
    var alternates = upgradesAvail;
    
    for (var v = 1; v <= 3; v++)
    {
        var up;
        
        if (v == 1)
            up = mapObj.v1;
        
        if (v == 2)
            up = mapObj.v2;
        
        if (v == 3)
            up = mapObj.v3;
        
        var redundant = false;
        
        if (upgrades[player][up])
            redundant = true;
        
        var j = u - 1;
        
        while (j >= 0)
        {
            if (scroll[j] == up)
                redundant = true;
            
            j--;
        }
        
        if (redundant)
        {
            if (alternates > 0)
            {
                do
                {
                    up = scrIRandomRange(0, NUM_UPGRADES - 1);
                    redundant = false;
                    
                    if (upgrades[player][up])
                        redundant = true;
                    
                    j = u - 1;
                    
                    while (j >= 0)
                    {
                        if (scroll[j] == up)
                            redundant = true;
                        
                        j--;
                    }
                }
                until (!redundant && lvlUpgradeOn[up]);
                
                alternates--;
                scroll[u] = up;
                u++;
            }
            else
            {
                scroll[u] = -1;
                break;
            }
        }
        else
        {
            alternates--;
            scroll[u] = up;
            u++;
        }
    }
    
    selX = 0;
    
    if (lvlSymmetry)
    {
        var _opp;
        
        if (player == 1)
            _opp = 2;
        else
            _opp = 1;
        
        if (!symScrollVisit[player])
        {
            symScrollVisit[player] = true;
            
            if (!symScrollVisit[_opp])
            {
                for (var i = 0; i < 3; i++)
                    symFirstScrollList[i] = scroll[i];
            }
            else
            {
                for (var i = 0; i < 3; i++)
                    scroll[i] = symFirstScrollList[i];
            }
        }
    }
    
    subState = 31;
}

if (subState == 31)
{
    selUpgrade = scroll[selX];
    selUpgradeName = upgradeInfo[selUpgrade][UP_NAME];
    selUpgradeDesc = upgradeInfo[selUpgrade][UP_DESC];
    selUpgradeNameFull = upgradeInfo[selUpgrade][UP_FULL_NAME];
    
    if (aiTurn)
        event_user(13);
    
    var prevSelX = selX;
    
    if (pressRight)
        selX++;
    
    if (pressLeft)
        selX--;
    
    if (selX >= upgradesAvail)
        selX = 0;
    
    if (selX < 0)
        selX = upgradesAvail - 1;
    
    if (prevSelX != selX)
        scrSfx(soundShopNavi, 50);
    
    if (fire2pressed)
    {
        scrSfx(soundLearnSkill, 60);
        scrMessageSet(scrStringVal("gained_skill", selUpgradeNameFull));
        upgrades[player][selUpgrade] += 1;
        
        if (!aiTurn)
            upgradePicks[selUpgrade]++;
        
        blinkBonusTimer = 96;
        blinkBonusIndex = selUpgrade;
        
        if (selUpgrade == UP_LEADERSHIP)
            leadership[player] += 2;
        
        if (selUpgrade == UP_BALLISTICS)
            crystalStart[player] += 3;
        
        if (selUpgrade == UP_LOGISTICS)
        {
            moveMax[player] += 1;
            moves += 1;
        }
        
        futureState = STATE_MAP;
        exit;
    }
}

if (subState == 40)
{
    subState = 41;
    
    if (!aiTurn)
    {
        scrSfx(soundShopNavi, 50);
        
        if (mapObj.v4 == mapObj.TAVERN_VISITS)
            scrMessageSet(scrString("hire_at_tavern"));
        else if (mapObj.v4 > 1)
            scrMessageSet(scrStringVal("hire_at_tavern_2", mapObj.v4));
        else if (mapObj.v4 == 1)
            scrMessageSet(scrStringVal("hire_at_tavern_3"));
    }
    
    if (upgrades[player][UP_BARGAINING])
    {
        scrSfx(soundGetGold, 60);
        gold[player] += UC_AVERAGE_COST;
        var fx = instance_create(mapObj.x, mapObj.y, o33_GoldFX);
        
        if (instance_exists(fx))
            fx.value = UC_AVERAGE_COST;
    }
    
    selX = 0;
    selY = 0;
}

if (subState == 41)
{
    if (selX == 0)
        selUnit = unitList[mapObj.v1];
    
    if (selX == 1)
        selUnit = unitList[mapObj.v2];
    
    if (selX == 2)
        selUnit = unitList[mapObj.v3];
    
    if (selY == 1)
        selUnit = -4;
    
    if (aiTurn)
        event_user(13);
    
    var prevSelX = selX;
    var prevSelY = selY;
    
    if (pressRight)
        selX++;
    
    if (pressLeft)
        selX--;
    
    if (pressUp || pressDown)
        selY = !selY;
    
    if (selX > 2)
        selX = 0;
    
    if (selX < 0)
        selX = 2;
    
    if (selY == 1)
        selX = 0;
    
    if (prevSelX != selX || prevSelY != selY)
        scrSfx(soundShopNavi, 50);
    
    if (fire1pressed)
    {
        scrSfx(soundShopNavi, 50);
        selY = 1;
        selX = 0;
    }
    
    if (fire2pressed && selY == 1)
    {
        if (instance_exists(mapObj))
        {
            mapObj.v4--;
            
            if (mapObj.v4 == 0)
                mapObj.destroy = true;
        }
        
        futureState = STATE_MAP;
        scrMessageSet("");
        exit;
    }
    
    if (fire2pressed && selY == 0 && instance_exists(selUnit))
    {
        if (gold[player] >= selUnit.cost)
        {
            if (ds_list_size(unitPool[player]) >= POOL_SIZE && ds_list_size(reservePool[player]) >= RESERVE_SIZE)
            {
                scrSfx(soundNope, 60);
                
                if (!aiTurn)
                    scrMessageSet(scrStringExt("no_space_to_hire", "*", MESSAGE_MAX, 0));
            }
            else if (ds_list_size(unitPool[player]) >= 8)
            {
                if (!aiTurn)
                {
                    scrSfx(soundShopSubmenu, 50);
                    scrMessageSet(scrStringExt("bump_to_reserves", "*", MESSAGE_MAX, 0));
                }
                
                subState = 42;
                rSelX = 0;
                exit;
            }
            else
            {
                scrSfx(soundHireDisk, 60);
                gold[player] -= selUnit.cost;
                goldDelta -= selUnit.cost;
                ds_list_add(unitPool[player], selUnit.type);
                blinkDiskIndex = ds_list_size(unitPool[player]) - 1;
                blinkDiskTimer = 48;
                scrMessageSet(scrStringVal("hired_disk", selUnit.name));
                
                if (!aiTurn)
                    unitPicks[selUnit.type]++;
            }
        }
        else if (!aiTurn)
        {
            scrSfx(soundNope, 60);
            scrMessageSet(scrStringExt("not_enough_gold", "*", MESSAGE_MAX, 0));
        }
    }
}

if (subState == 42)
{
    if (selX == 0)
        selUnit = unitList[mapObj.v1];
    
    if (selX == 1)
        selUnit = unitList[mapObj.v2];
    
    if (selX == 2)
        selUnit = unitList[mapObj.v3];
    
    if (selY == 1)
        selUnit = -4;
    
    if (aiTurn)
        event_user(13);
    
    var prevRSelX = rSelX;
    
    if (pressRight)
        rSelX++;
    
    if (pressLeft)
        rSelX--;
    
    if (rSelX > (ds_list_size(unitPool[player]) - 1))
        rSelX = 0;
    
    if (rSelX < 0)
        rSelX = ds_list_size(unitPool[player]) - 1;
    
    if (prevRSelX != rSelX)
        scrSfx(soundShopNavi, 50);
    
    if (fire2pressed)
    {
        scrSfx(soundHireDisk, 60);
        var bumpedUnit = ds_list_find_value(unitPool[player], rSelX);
        ds_list_delete(unitPool[player], rSelX);
        ds_list_add(reservePool[player], bumpedUnit);
        ds_list_insert(unitPool[player], rSelX, selUnit.type);
        blinkDiskIndex = rSelX;
        blinkDiskTimer = 48;
        gold[player] -= selUnit.cost;
        goldDelta -= selUnit.cost;
        scrMessageSet(scrStringVal("hired_disk", selUnit.name));
        subState = 41;
        exit;
    }
}
