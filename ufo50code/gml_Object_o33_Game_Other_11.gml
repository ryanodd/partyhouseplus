if (subState == 0)
{
    subState = 1;
    scrRandomize(0);
    campaignWinner = false;
    player = 1;
    
    if (numPlayers == 2)
        player = scrChoose(1, 2);
    
    moves = 0;
    firstTurn = true;
    battleOn = false;
    winner = false;
    attacker = false;
    defender = false;
    inCastle = false;
    mapObj = -4;
    mapList = false;
    goldGone = false;
    symScrollVisit[1] = false;
    symScrollVisit[2] = false;
    symFirstScrollList[0] = -1;
    symFirstScrollList[1] = -1;
    symFirstScrollList[2] = -1;
    
    for (var p = 1; p <= 2; p++)
    {
        leadership[p] = 3;
        gold[p] = lvlGold[p];
        crystalStart[p] = lvlCrystalStart[p];
        moveMax[p] = 2;
        
        for (var u = 0; u < NUM_UPGRADES; u++)
            upgrades[p][u] = lvlUpgrades[p][u];
    }
    
    mapLayout = lvlMapLayout;
    leftEdge = scr33_SelectMap(mapLayout);
}
else if (subState == 1)
{
    var halfway = leftEdge + 152;
    
    with (o33_Castle)
    {
        if (x < halfway)
        {
            other.generalX[1] = x;
            other.generalY[1] = y;
            other.castleX[1] = x;
            other.castleY[1] = y;
        }
        else
        {
            other.generalX[2] = x;
            other.generalY[2] = y;
            other.castleX[2] = x;
            other.castleY[2] = y;
        }
    }
    
    for (var i = 0; i < NODE_X_NUM; i++)
    {
        for (var j = 0; j < NODE_Y_NUM; j++)
            nodeMap[i][j] = 0;
    }
    
    tileAssign = ds_list_create();
    
    if (lvlMapAssignDefault)
    {
        for (var i = 0; i < NUM_TERRAIN; i++)
            ds_list_set(tileAssign, i, i);
        
        scrShuffle(tileAssign);
    }
    else
    {
        for (var i = 0; i < NUM_TERRAIN; i++)
            ds_list_set(tileAssign, i, lvlMapAssign[i]);
    }
    
    with (o33__MapObject)
    {
        if (!fixed)
            instance_destroy();
        else
            destroy = true;
    }
    
    if (!lvlMapFixed)
    {
        oddMap = scrChoose(true, false);
        nodeObjList = ds_list_create();
        
        for (var i = 0; i < instance_number(o33_Node); i++)
        {
            var n = instance_find(o33_Node, i);
            
            if (instance_exists(n))
            {
                if (n.x == castleX[1] && n.y == castleY[1])
                {
                }
                else if (n.x == castleX[2] && n.y == castleY[2])
                {
                }
                else
                {
                    ds_list_add(nodeObjList, n);
                }
            }
        }
        
        scrShuffle(nodeObjList);
        mapObjList = ds_list_create();
        
        repeat (4)
            ds_list_add(mapObjList, o33_Scroll);
        
        repeat (4)
            ds_list_add(mapObjList, o33_GoldMine);
        
        repeat (6)
            ds_list_add(mapObjList, o33_MapGold);
        
        for (var i = 0; i < ds_list_size(nodeObjList); i++)
        {
            var currNode = ds_list_find_value(nodeObjList, i);
            
            if (instance_exists(currNode))
            {
                var xPos = scr33_GetNodeXPos(currNode.x);
                var yPos = scr33_GetNodeYPos(currNode.y);
                var sum = xPos + yPos;
                var sumIsOdd = sum % 2;
                
                if (sumIsOdd == oddMap)
                {
                    if (!ds_list_empty(other.mapObjList))
                    {
                        instance_create(currNode.x, currNode.y, ds_list_find_value(mapObjList, 0));
                        ds_list_delete(mapObjList, 0);
                    }
                    else
                    {
                        var r = scrChoose(o33_GoldMine, o33_MapGold, o33_Scroll);
                        instance_create(currNode.x, currNode.y, r);
                    }
                }
            }
        }
        
        var p1Taverns = 2;
        var p2Taverns = 2;
        var extraTaverns = 1;
        
        for (var i = 0; i < ds_list_size(nodeObjList); i++)
        {
            var currNode = ds_list_find_value(nodeObjList, i);
            
            if (instance_exists(currNode))
            {
                var xPos = scr33_GetNodeXPos(currNode.x);
                var yPos = scr33_GetNodeYPos(currNode.y);
                var sum = xPos + yPos;
                var sumIsOdd = sum % 2;
                
                if (sumIsOdd != oddMap && xPos <= p1Taverns && p1Taverns)
                {
                    instance_create(currNode.x, currNode.y, o33_Tavern);
                    p1Taverns--;
                }
                
                if (sumIsOdd != oddMap && xPos >= (NODE_X_NUM - p2Taverns - 1) && p2Taverns)
                {
                    instance_create(currNode.x, currNode.y, o33_Tavern);
                    p2Taverns--;
                }
                
                if (sumIsOdd != oddMap && xPos >= 3 && xPos <= (NODE_X_NUM - 4) && extraTaverns)
                {
                    instance_create(currNode.x, currNode.y, o33_Tavern);
                    extraTaverns--;
                }
            }
        }
        
        ds_list_clear(mapObjList);
        ds_list_clear(nodeObjList);
    }
    else
    {
        with (o33__MapObject)
        {
            v1 = 0;
            v2 = 0;
            v3 = 0;
            v4 = 0;
            destroy = false;
            player = 0;
            event_user(0);
            
            if (fixedV1 != -1)
                v1 = fixedV1;
            
            if (fixedV2 != -1)
                v2 = fixedV2;
            
            if (fixedV3 != -1)
                v3 = fixedV3;
            
            if (fixedV4 != -1)
                v4 = fixedV4;
        }
    }
    
    ds_list_clear(unitPool[1]);
    ds_list_clear(unitPool[2]);
    ds_list_clear(reservePool[1]);
    ds_list_clear(reservePool[2]);
    
    if (lvlUnitDefault)
    {
        ds_list_add(unitPool[1], UnknownEnum.Value_1);
        ds_list_add(unitPool[1], UnknownEnum.Value_1);
        ds_list_add(reservePool[1], UnknownEnum.Value_15);
        ds_list_add(reservePool[1], UnknownEnum.Value_1);
        ds_list_add(reservePool[1], UnknownEnum.Value_1);
        ds_list_add(unitPool[2], UnknownEnum.Value_1);
        ds_list_add(unitPool[2], UnknownEnum.Value_1);
        ds_list_add(reservePool[2], UnknownEnum.Value_15);
        ds_list_add(reservePool[2], UnknownEnum.Value_1);
        ds_list_add(reservePool[2], UnknownEnum.Value_1);
    }
    else
    {
        for (var p = 1; p <= 2; p++)
        {
            for (var i = 0; i < POOL_SIZE; i++)
            {
                if (lvlUnitStart[p][i] != 0)
                    ds_list_add(unitPool[p], lvlUnitStart[p][i]);
            }
            
            for (var i = 0; i < RESERVE_SIZE; i++)
            {
                if (lvlReserveStart[p][i] != 0)
                    ds_list_add(reservePool[p], lvlReserveStart[p][i]);
            }
        }
    }
    
    scrMessageSet("");
    futureState = STATE_MAP_GEN;
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_15 = 15
}
