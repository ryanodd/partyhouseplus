scrInputClear();

if (textMessagePos < textMessageLength)
    exit;

var THINK_TIME;

if (!fogOfWar && !custom)
    THINK_TIME = 100;
else
    THINK_TIME = 1;

aiTimer++;
maxBuilds[HOUSE] = 4;
maxBuilds[BATH] = 5;
maxBuilds[NEST] = 50;
maxBuilds[TREE] = 50;

if ((state == STATE_GOD_SELECT && subState == 0) || (aiTimer % THINK_TIME) == 0)
{
    if (player == 1)
        opp = 2;
    else
        opp = 1;
    
    myCastles = 0;
    oppCastles = 0;
    
    for (var i = 0; i < NUM_UNITS; i++)
        oppUnitTypes[i] = 0;
    
    for (var i = 0; i < NUM_BUILDINGS; i++)
        numBuilds[i] = 0;
    
    for (var i = 0; i < GRID_X_NUM; i++)
    {
        for (var j = 0; j < GRID_Y_NUM; j++)
        {
            var loc = map[i][j];
            myUnitTotals[i][j] = 0;
            oppUnitTotals[i][j] = 0;
            oppBuildingTotals[i][j] = 0;
            
            if (loc.owner == player && loc.terrain <= 2)
                myCastles++;
            
            if (loc.owner == opp && loc.terrain <= 2)
                oppCastles++;
            
            if (loc.owner == player)
            {
                for (k = 0; k < NUM_UNITS; k++)
                    myUnitTotals[i][j] += loc.units[k];
                
                for (k = 0; k < NUM_BUILDINGS; k++)
                    numBuilds[k] += loc.buildings[k];
            }
            
            if (loc.owner == opp)
            {
                if (AI_SPYING || aiKnowledge[i][j])
                {
                    for (k = 0; k < NUM_UNITS; k++)
                    {
                        oppUnitTotals[i][j] += loc.units[k];
                        oppUnitTypes[k] += loc.units[k];
                    }
                    
                    for (k = 0; k < NUM_BUILDINGS; k++)
                        oppBuildingTotals[i][j] += loc.buildings[k];
                }
            }
        }
    }
    
    var mostUnits = 0;
    oppMainUnit = -1;
    var k = NUM_UNITS - 1;
    
    while (k >= 0)
    {
        if ((oppUnitTypes[k] * UNIT_VALUE[k]) > mostUnits)
        {
            mostUnits = oppUnitTypes[k] * UNIT_VALUE[k];
            oppMainUnit = k;
        }
        
        k--;
    }
    
    prefUnit = -1;
    
    if (oppMainUnit != -1)
    {
        if (oppMainUnit == SOLDIERS)
            prefUnit = BOMBERS;
        
        if (oppMainUnit == ARCHERS)
            prefUnit = KNIGHTS;
        
        if (oppMainUnit == KNIGHTS)
            prefUnit = SOLDIERS;
        
        if (oppMainUnit == PRIESTS)
            prefUnit = ARCHERS;
        
        if (oppMainUnit == BOMBERS)
            prefUnit = PRIESTS;
    }
    
    currTeleportCost = 0;
    
    for (var i = 0; i < NUM_GODS; i++)
    {
        var _prog = godPrograms[player][i];
        
        for (var j = 0; j < NUM_ACTIONS_PER_GOD; j++)
        {
            var _act = _prog.actions[j];
            
            if (_act.actionID == 14)
                currTeleportCost = _act.params[1][1];
        }
    }
    
    if (AI_SAVE_FOSSILS)
    {
        aiSaveFossils = 0;
        
        for (var i = 0; i < NUM_GODS; i++)
        {
            var teleportDiscount = 0;
            var _prog = godPrograms[player][i];
            
            for (var j = 0; j < NUM_ACTIONS_PER_GOD; j++)
            {
                var _act = _prog.actions[j];
                
                if (_act.actionID == 6)
                    teleportDiscount += (numBuilds[HOUSE] * _act.params[1][0]);
                
                if (_act.actionID == 12)
                {
                    teleportDiscount += _act.params[0][0];
                    teleportDiscount += (numBuilds[HOUSE] * _act.params[1][0]);
                }
                
                if (_act.actionID == 14)
                    aiSaveFossils = max(0, _act.params[1][1] - teleportDiscount);
            }
        }
    }
    else
    {
        aiSaveFossils = 3;
    }
    
    scr50_EvaluateMap();
}

if (state == STATE_GOD_SELECT && subState == 0)
{
    trappedIn = false;
    
    if (myCastles == 1)
    {
        var leftTrap, rightTrap, downTrap, upTrap;
        
        for (var i = 0; i < GRID_X_NUM; i++)
        {
            for (var j = 0; j < GRID_Y_NUM; j++)
            {
                var loc = map[i][j];
                
                if (loc.owner == player && loc.terrain <= 2)
                {
                    if (i > 0)
                    {
                        if (abs(map[i - 1][j].terrain) == MOUNTAIN)
                            leftTrap = true;
                        else
                            leftTrap = false;
                    }
                    else
                    {
                        leftTrap = true;
                    }
                    
                    if (i < (GRID_X_NUM - 1))
                    {
                        if (abs(map[i + 1][j].terrain) == MOUNTAIN)
                            rightTrap = true;
                        else
                            rightTrap = false;
                    }
                    else
                    {
                        rightTrap = true;
                    }
                    
                    if (j > 0)
                    {
                        if (abs(map[i][j - 1].terrain) == MOUNTAIN)
                            upTrap = true;
                        else
                            upTrap = false;
                    }
                    else
                    {
                        upTrap = true;
                    }
                    
                    if (j < (GRID_Y_NUM - 1))
                    {
                        if (abs(map[i][j + 1].terrain) == MOUNTAIN)
                            downTrap = true;
                        else
                            downTrap = false;
                    }
                    else
                    {
                        downTrap = true;
                    }
                }
            }
        }
        
        if ((leftTrap + rightTrap + downTrap + upTrap) >= 3)
        {
            trappedIn = true;
            resources[player][FOSSILS]++;
            
            if (resources[player][FOSSILS] > RES_MAX[FOSSILS])
                resources[player][FOSSILS] = RES_MAX[FOSSILS];
        }
    }
    
    mountainWithFlag = false;
    
    for (var i = 0; i < GRID_X_NUM; i++)
    {
        for (var j = 0; j < GRID_Y_NUM; j++)
        {
            var loc = map[i][j];
            
            if (loc.terrain == -MOUNTAIN && loc.owner != player)
                mountainWithFlag = true;
        }
    }
    
    var totalValue = scr50_EvaluateGods();
    var r = scrIRandomRange(1, totalValue);
    var valuePos = 0;
    aiChoice = -1;
    var loopCounter = 0;
    
    for (var i = 0; i < NUM_GODS; i++)
    {
        valuePos += max(1, godValue[i]);
        
        if (r <= valuePos && godAvail[i] >= GOD_COOLDOWN)
        {
            aiChoice = i;
            break;
        }
        
        if (scr50_LoopIsStuck(loopCounter++, 20))
        {
            aiChoice = i;
            break;
        }
    }
}
else if (state == STATE_GOD_SELECT && subState == 1 && (aiTimer % THINK_TIME) == 0)
{
    if (god == aiChoice)
        fire2pressed = true;
    else
        pressRight = true;
    
    aiUpgradeChoice = scrIRandomRange(0, 2);
}
else if (state == STATE_GOD_SELECT && subState == 4 && (aiTimer % THINK_TIME) == 0)
{
    if (aiUpgradeChoice)
    {
        pressDown = true;
        aiUpgradeChoice--;
    }
    else
    {
        fire2pressed = true;
    }
}
else if ((state == STATE_ACTIONS && subState == 21 && (aiTimer % THINK_TIME) == 0) || (state == STATE_ACTIONS && subState == (200 + (10 * TELEPORT) + 1) && (aiTimer % THINK_TIME) == 0))
{
    var allowMountainCross, allowDiag, allowFar;
    
    if (subState == 21)
    {
        allowDiag = params[0][MOVE_DIAGONAL];
        allowMountainCross = params[0][MOVE_MOUNTAIN];
        allowFar = false;
    }
    else
    {
        allowDiag = true;
        allowMountainCross = true;
        allowFar = true;
    }
    
    with (o50_Move)
        instance_destroy();
    
    ds_list_clear(potMoves);
    
    for (var i = 0; i < GRID_X_NUM; i++)
    {
        for (var j = 0; j < GRID_Y_NUM; j++)
        {
            if (abs(map[i][j].terrain) == MOUNTAIN && allowMountainCross != 1)
                continue;
            
            if (i > 0)
            {
                if (myUnitTotals[i - 1][j])
                    scr50_EvaluateMove(i - 1, j, i, j);
            }
            
            if (i < (GRID_X_NUM - 1))
            {
                if (myUnitTotals[i + 1][j])
                    scr50_EvaluateMove(i + 1, j, i, j);
            }
            
            if (j > 0)
            {
                if (myUnitTotals[i][j - 1])
                    scr50_EvaluateMove(i, j - 1, i, j);
            }
            
            if (j < (GRID_Y_NUM - 1))
            {
                if (myUnitTotals[i][j + 1])
                    scr50_EvaluateMove(i, j + 1, i, j);
            }
            
            if (allowDiag == 1)
            {
                if (i > 0 && j > 0)
                {
                    if (myUnitTotals[i - 1][j - 1])
                        scr50_EvaluateMove(i - 1, j - 1, i, j);
                }
                
                if (i < (GRID_X_NUM - 1) && j > 0)
                {
                    if (myUnitTotals[i + 1][j - 1])
                        scr50_EvaluateMove(i + 1, j - 1, i, j);
                }
                
                if (i > 0 && j < (GRID_Y_NUM - 1))
                {
                    if (myUnitTotals[i - 1][j + 1])
                        scr50_EvaluateMove(i - 1, j + 1, i, j);
                }
                
                if (i < (GRID_X_NUM - 1) && j < (GRID_Y_NUM - 1))
                {
                    if (myUnitTotals[i + 1][j + 1])
                        scr50_EvaluateMove(i + 1, j + 1, i, j);
                }
            }
            
            if (allowFar == 1)
            {
                if (i > 1)
                {
                    if (myUnitTotals[i - 2][j])
                        scr50_EvaluateMove(i - 2, j, i, j);
                }
                
                if (i < (GRID_X_NUM - 2))
                {
                    if (myUnitTotals[i + 2][j])
                        scr50_EvaluateMove(i + 2, j, i, j);
                }
                
                if (j > 1)
                {
                    if (myUnitTotals[i][j - 2])
                        scr50_EvaluateMove(i, j - 2, i, j);
                }
                
                if (j < (GRID_Y_NUM - 2))
                {
                    if (myUnitTotals[i][j + 2])
                        scr50_EvaluateMove(i, j + 2, i, j);
                }
            }
        }
    }
    
    var totalValue = 0;
    
    for (var i = 0; i < ds_list_size(potMoves); i++)
    {
        var thisMove = ds_list_find_value(potMoves, i);
        
        if (verify(thisMove))
        {
            thisMove.val = power(thisMove.val, AI_MOVE_IQ);
            totalValue += thisMove.val;
        }
    }
    
    var r = scrIRandomRange(1, totalValue);
    
    if (oppCastles >= CASTLES_TO_WIN)
        r = 0;
    
    var valuePos = 0;
    aiToX = -1;
    aiToY = -1;
    aiFromX = -1;
    aiFromY = -1;
    
    for (var i = 0; i < ds_list_size(potMoves); i++)
    {
        var thisMove = ds_list_find_value(potMoves, i);
        
        if (verify(thisMove))
        {
            valuePos += thisMove.val;
            
            if (r <= valuePos)
            {
                aiToX = thisMove.toX;
                aiToY = thisMove.toY;
                aiFromX = thisMove.fromX;
                aiFromY = thisMove.fromY;
                break;
            }
        }
    }
    
    if (aiToX == -1 || aiToY == -1 || aiFromX == -1 || aiFromY == -1)
    {
        fire1pressed = true;
        exit;
    }
    
    selX = aiFromX;
    selY = aiFromY;
    fire2pressed = true;
}
else if ((state == STATE_ACTIONS && subState == 22 && (aiTimer % THINK_TIME) == 0) || (state == STATE_ACTIONS && subState == (200 + (10 * TELEPORT) + 2) && (aiTimer % THINK_TIME) == 0))
{
    var toValue = holdValue[aiToX][aiToY];
    var fromValue = holdValue[aiFromX][aiFromY];
    
    if (toValue < 1)
        toValue = 1;
    
    if (fromValue < 1)
        fromValue = 1;
    
    var denom = toValue + fromValue;
    var percentTransfer = toValue / denom;
    
    if (oppCastles >= CASTLES_TO_WIN)
        percentTransfer = 1;
    
    if (map[aiToX][aiToY].owner == opp && map[aiToX][aiToY].terrain <= 2 && map[aiFromX][aiFromY].owner != opp && map[aiFromX][aiFromY].terrain <= 2)
        percentTransfer = 1;
    
    var unitsAvail = 0;
    
    for (var i = 0; i < NUM_UNITS; i++)
        unitsAvail += map[aiFromX][aiFromY].units[i];
    
    var unitsToTransfer = ceil(unitsAvail * percentTransfer);
    
    for (var i = 0; i < unitsToTransfer; i++)
    {
        var loopCounter = 0;
        var u;
        
        do
        {
            u = scrIRandomRange(0, NUM_UNITS - 1);
            
            if (scr50_LoopIsStuck(loopCounter++, 5))
            {
                scr50_Sfx(soundNextAction, 50);
                subState = 101;
                selectMode = 0;
                subChoice = false;
                exit;
            }
        }
        until ((map[aiFromX][aiFromY].units[u] - movingUnits[u]) > 0 && movingUnits[u] < UNIT_MAX[u]);
        
        movingUnits[u]++;
    }
    
    fire2pressed = true;
}
else if ((state == STATE_ACTIONS && subState == 24 && (aiTimer % THINK_TIME) == 0) || (state == STATE_ACTIONS && subState == (200 + (10 * TELEPORT) + 4) && (aiTimer % THINK_TIME) == 0))
{
    selX = aiToX;
    selY = aiToY;
    fire2pressed = true;
}
else if (state == STATE_ACTIONS && subState == 31 && (aiTimer % THINK_TIME) == 0)
{
    for (var i = 0; i < GRID_X_NUM; i++)
    {
        for (var j = 0; j < GRID_Y_NUM; j++)
        {
            var loc = map[i][j];
            
            if (loc.owner == player && (loc.terrain <= 2 || loc.buildings[NEST] > 0))
                scr50_EvaluateBuy(i, j);
        }
    }
    
    fire2pressed = true;
}
else if (state == STATE_ACTIONS && subState == 32 && (aiTimer % THINK_TIME) == 0)
{
    if (ds_list_empty(potBuys))
    {
        aiToX = selX;
        aiToY = selY;
    }
    else
    {
        var totalValue = 0;
        
        for (var i = 0; i < ds_list_size(potBuys); i++)
        {
            var thisBuy = ds_list_find_value(potBuys, i);
            
            if (verify(thisBuy))
            {
                thisBuy.val = power(thisBuy.val, AI_RECRUIT_IQ);
                totalValue += thisBuy.val;
            }
        }
        
        var r = scrIRandomRange(1, totalValue);
        var valuePos = 0;
        aiToX = -1;
        aiToY = -1;
        
        for (var i = 0; i < ds_list_size(potBuys); i++)
        {
            var thisBuy = ds_list_find_value(potBuys, i);
            
            if (verify(thisBuy))
            {
                valuePos += thisBuy.val;
                
                if (r <= valuePos)
                {
                    aiToX = thisBuy.xPos;
                    aiToY = thisBuy.yPos;
                    break;
                }
            }
        }
    }
    
    if (aiToX == -1 || aiToY == -1)
    {
        fire1pressed = true;
        exit;
    }
    
    var numTypes = 0;
    
    if (params[0][0] != -1)
        numTypes++;
    
    if (params[1][0] != -1)
        numTypes++;
    
    if (params[2][0] != -1)
        numTypes++;
    
    var buyMax = scr50_AIBuyLimit(myCastles, oppCastles);
    
    if (unitsBought >= buyMax)
    {
        subY = numTypes;
        fire2pressed = true;
        exit;
    }
    
    var canAfford = false;
    
    for (var i = 0; i < numTypes; i++)
    {
        if (resources[player][params[i][2]] >= params[i][1])
        {
            if (params[i][2] != FOSSILS || (resources[player][FOSSILS] - params[i][1]) >= aiSaveFossils)
                canAfford = true;
        }
    }
    
    if (!canAfford)
    {
        subY = numTypes;
        fire2pressed = true;
        exit;
    }
    
    selX = aiToX;
    selY = aiToY;
    var loopCounter = 0;
    
    do
    {
        subY = scrIRandomRange(0, numTypes - 1);
        
        if (scr50_LoopIsStuck(loopCounter++, 6))
        {
            scr50_Sfx(soundNextAction, 50);
            subState = 101;
            selectMode = 0;
            subChoice = false;
            exit;
        }
    }
    until (resources[player][params[subY][2]] >= params[subY][1] && (params[subY][2] != FOSSILS || (resources[player][FOSSILS] - params[subY][1]) >= aiSaveFossils));
    
    if (AI_COUNTERDRAFT && params[subY][2] == SEEDS)
    {
        repeat (2)
        {
            var reroll = false;
            
            if (oppMainUnit != -1)
            {
                if (oppMainUnit == BOMBERS && params[subY][0] == SOLDIERS)
                    reroll = true;
                
                if (oppMainUnit == BOMBERS && params[subY][0] == KNIGHTS)
                    reroll = true;
                
                if (oppMainUnit == PRIESTS && params[subY][0] == BOMBERS)
                    reroll = true;
                
                if (oppMainUnit == PRIESTS && params[subY][0] == SOLDIERS)
                    reroll = true;
                
                if (oppMainUnit == KNIGHTS && params[subY][0] == ARCHERS)
                    reroll = true;
                
                if (oppMainUnit == KNIGHTS && params[subY][0] == KNIGHTS)
                    reroll = true;
                
                if (oppMainUnit == ARCHERS && params[subY][0] == ARCHERS)
                    reroll = true;
                
                if (oppMainUnit == ARCHERS && params[subY][0] == BOMBERS)
                    reroll = true;
                
                if (oppMainUnit == ARCHERS && params[subY][0] == PRIESTS)
                    reroll = true;
                
                if (oppMainUnit == SOLDIERS && params[subY][0] == KNIGHTS)
                    reroll = true;
                
                if (oppMainUnit == SOLDIERS && params[subY][0] == ARCHERS)
                    reroll = true;
            }
            
            if (reroll)
            {
                loopCounter = 0;
                
                do
                {
                    subY = scrIRandomRange(0, numTypes - 1);
                    
                    if (scr50_LoopIsStuck(loopCounter++, 7))
                    {
                        scr50_Sfx(soundNextAction, 50);
                        subState = 101;
                        selectMode = 0;
                        subChoice = false;
                        exit;
                    }
                }
                until (resources[player][params[subY][2]] >= params[subY][1] && (params[subY][2] != FOSSILS || (resources[player][FOSSILS] - params[subY][1]) >= aiSaveFossils));
            }
        }
    }
    
    fire2pressed = true;
    unitsBought++;
}
else if (state == STATE_ACTIONS && subState == 41 && (aiTimer % THINK_TIME) == 0)
{
    fire2pressed = true;
}
else if (state == STATE_ACTIONS && subState == 42 && (aiTimer % THINK_TIME) == 0)
{
    var numTypes = 0;
    
    if (params[0][0] != -1)
        numTypes++;
    
    if (params[1][0] != -1)
        numTypes++;
    
    if (params[2][0] != -1)
        numTypes++;
    
    var musterLevel = 0;
    
    for (var i = 0; i < NUM_GODS; i++)
    {
        var _prog = godPrograms[player][i];
        
        for (var j = 0; j < NUM_ACTIONS_PER_GOD; j++)
        {
            var _act = _prog.actions[j];
            
            if (_act.actionID == 9)
                musterLevel = _act.level;
        }
    }
    
    for (var k = 0; k < numTypes; k++)
    {
        var thisType = params[k][0];
        isViable[k] = false;
        bestX[k] = -1;
        bestY[k] = -1;
        var bestValue;
        
        if (thisType == NEST)
            bestValue = -100;
        else
            bestValue = 10000;
        
        if (resources[player][params[k][2]] >= params[k][1])
        {
            for (var i = 0; i < GRID_X_NUM; i++)
            {
                for (var j = 0; j < GRID_Y_NUM; j++)
                {
                    var loc = map[i][j];
                    
                    if (loc.owner == player)
                    {
                        var numBuildingsHere = 0;
                        
                        for (var b = 0; b < NUM_BUILDINGS; b++)
                            numBuildingsHere += loc.buildings[b];
                        
                        if (numBuildingsHere < 3)
                        {
                            if (thisType == NEST)
                            {
                                if (musterLevel == 0 && loc.terrain > 2)
                                {
                                    isViable[k] = true;
                                    
                                    if (holdValue[i][j] > bestValue)
                                    {
                                        bestValue = holdValue[i][j];
                                        bestX[k] = i;
                                        bestY[k] = j;
                                    }
                                }
                                else if (musterLevel >= 1)
                                {
                                    isViable[k] = true;
                                    
                                    if (holdValue[i][j] > bestValue)
                                    {
                                        bestValue = holdValue[i][j];
                                        bestX[k] = i;
                                        bestY[k] = j;
                                    }
                                }
                            }
                            else if (numBuilds[thisType] < maxBuilds[thisType])
                            {
                                isViable[k] = true;
                                
                                if (holdValue[i][j] < bestValue)
                                {
                                    bestValue = holdValue[i][j];
                                    bestX[k] = i;
                                    bestY[k] = j;
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    var noneViable = true;
    
    for (var k = 0; k < numTypes; k++)
    {
        if (isViable[k])
            noneViable = false;
    }
    
    if (noneViable)
    {
        subY = numTypes;
        fire2pressed = true;
        exit;
    }
    
    var loopCounter = 0;
    
    do
    {
        if (scr50_LoopIsStuck(loopCounter++, 8))
        {
            scr50_Sfx(soundNextAction, 50);
            subState = 101;
            selectMode = 0;
            subChoice = false;
            exit;
        }
        
        subY = scrIRandomRange(0, numTypes - 1);
    }
    until (isViable[subY]);
    
    if (bestX[subY] == -1 || bestY[subY] == -1)
    {
        scr50_Sfx(soundNextAction, 50);
        subState = 101;
        selectMode = 0;
        subChoice = false;
        exit;
    }
    
    selX = bestX[subY];
    selY = bestY[subY];
    fire2pressed = true;
}
else if (state == STATE_ACTIONS && subState == 61 && (aiTimer % THINK_TIME) == 0)
{
    var targetWorkers = scrChoose(3, 4, 5);
    
    if (resources[player][FOSSILS] > aiSaveFossils && resources[player][SEEDS] < RES_MAX[SEEDS])
    {
        subY = 0;
        fire2pressed = true;
        exit;
    }
    else if (resources[player][WORKERS] < targetWorkers && resources[player][SEEDS] > params[1][1] && resources[player][WORKERS] < RES_MAX[WORKERS])
    {
        subY = 1;
        fire2pressed = true;
        exit;
    }
    else
    {
        subY = 2;
        fire2pressed = true;
        exit;
    }
}
else if (state == STATE_ACTIONS && subState == 51 && (aiTimer % THINK_TIME) == 0)
{
    if (miracleAttempts > 10)
    {
        subY = 3;
        fire2pressed = true;
        exit;
    }
    
    if (trappedIn && action.actionID == 8 && resources[player][FOSSILS] >= params[1][1])
    {
        subY = 1;
        fire2pressed = true;
        miracleAttempts++;
        exit;
    }
    
    if (mountainWithFlag && action.actionID == 8 && resources[player][FOSSILS] >= params[1][1])
    {
        subY = 1;
        fire2pressed = true;
        miracleAttempts++;
        exit;
    }
    
    if (myCastles >= CASTLES_TO_WIN && action.actionID == 8 && resources[player][FOSSILS] >= params[2][1])
    {
        subY = 2;
        fire2pressed = true;
        miracleAttempts++;
        exit;
    }
    
    var numTypes = 0;
    
    if (params[0][0] != -1)
        numTypes++;
    
    if (params[1][0] != -1)
        numTypes++;
    
    if (params[2][0] != -1)
        numTypes++;
    
    var canAfford = false;
    
    for (var i = 0; i < numTypes; i++)
    {
        if (resources[player][params[i][2]] >= params[i][1])
        {
            if ((params[i][0] != CONJURE || resources[player][params[i][2]] < currTeleportCost) && params[i][0] != REVEAL && params[i][0] != EARTH_MOVE)
                canAfford = true;
        }
    }
    
    if (!canAfford)
    {
        subY = numTypes;
        fire2pressed = true;
        exit;
    }
    
    var loopCounter = 0;
    
    do
    {
        if (scr50_LoopIsStuck(loopCounter++, 9))
        {
            scr50_Sfx(soundNextAction, 50);
            subState = 101;
            selectMode = 0;
            subChoice = false;
            exit;
        }
        
        subY = scrIRandomRange(0, numTypes - 1);
    }
    until (params[subY][0] != REVEAL && (params[subY][0] != CONJURE || resources[player][params[subY][2]] < currTeleportCost) && params[subY][0] != EARTH_MOVE && resources[player][params[subY][2]] >= params[subY][1] && (params[subY][0] != LIGHTNING || oppCastles < CASTLES_TO_WIN));
    
    fire2pressed = true;
    miracleAttempts++;
}
else if (state == STATE_ACTIONS && subState == (200 + (10 * OFFERING) + 1) && (aiTimer % THINK_TIME) == 0)
{
    mirX = scrIRandomRange(0, 4);
    fire2pressed = true;
}
else if (state == STATE_ACTIONS && subState == (200 + (10 * CONJURE) + 1) && (aiTimer % THINK_TIME) == 0)
{
    for (var i = 0; i < GRID_X_NUM; i++)
    {
        for (var j = 0; j < GRID_Y_NUM; j++)
        {
            var loc = map[i][j];
            
            if (loc.owner == player && (loc.terrain == player || loc.buildings[NEST] > 0))
                scr50_EvaluateBuy(i, j);
        }
    }
    
    if (ds_list_empty(potBuys))
    {
        aiToX = selX;
        aiToY = selY;
    }
    else
    {
        var totalValue = 0;
        
        for (var i = 0; i < ds_list_size(potBuys); i++)
        {
            var thisBuy = ds_list_find_value(potBuys, i);
            
            if (verify(thisBuy))
            {
                thisBuy.val = power(thisBuy.val, AI_RECRUIT_IQ);
                totalValue += thisBuy.val;
            }
        }
        
        var r = scrIRandomRange(1, totalValue);
        var valuePos = 0;
        aiToX = -1;
        aiToY = -1;
        
        for (var i = 0; i < ds_list_size(potBuys); i++)
        {
            var thisBuy = ds_list_find_value(potBuys, i);
            
            if (verify(thisBuy))
            {
                valuePos += thisBuy.val;
                
                if (r <= valuePos)
                {
                    aiToX = thisBuy.xPos;
                    aiToY = thisBuy.yPos;
                    break;
                }
            }
        }
    }
    
    if (aiToX == -1 || aiToY == -1)
    {
        fire1pressed = true;
        exit;
    }
    
    selX = aiToX;
    selY = aiToY;
    fire2pressed = true;
}
else if ((state == STATE_ACTIONS && subState == (200 + (10 * FREEZE) + 1) && (aiTimer % THINK_TIME) == 0) || (state == STATE_ACTIONS && subState == (200 + (10 * LIGHTNING) + 1) && (aiTimer % THINK_TIME) == 0))
{
    var targX = -1;
    var targY = -1;
    var targValue = -1;
    
    for (var i = 0; i < GRID_X_NUM; i++)
    {
        for (var j = 0; j < GRID_Y_NUM; j++)
        {
            var loc = map[i][j];
            var potVictims = 0;
            
            for (var k = 0; k < NUM_UNITS; k++)
                potVictims += loc.units[k];
            
            if (loc.owner == opp && !loc.frozen && potVictims > 0 && harassValue[i][j] > targValue)
            {
                targX = i;
                targY = j;
                targValue = harassValue[i][j];
            }
        }
    }
    
    if (targX == -1 || targY == -1)
    {
        fire1pressed = true;
        exit;
    }
    
    selX = targX;
    selY = targY;
    fire2pressed = true;
}
else if (state == STATE_ACTIONS && subState == (200 + (10 * EARTH_MOVE) + 1) && (aiTimer % THINK_TIME) == 0)
{
    if (!trappedIn && !mountainWithFlag)
    {
        fire1pressed = true;
        exit;
    }
    
    var mountX, mountY;
    
    if (trappedIn)
    {
        trappedIn = false;
        mountX = -1;
        mountY = -1;
        
        for (var i = 0; i < GRID_X_NUM; i++)
        {
            for (var j = 0; j < GRID_Y_NUM; j++)
            {
                var loc = map[i][j];
                
                if (loc.owner == player)
                {
                    if (i > 0)
                    {
                        if (abs(map[i - 1][j].terrain) == MOUNTAIN)
                        {
                            mountX = i - 1;
                            mountY = j;
                            break;
                        }
                    }
                    
                    if (j > 0)
                    {
                        if (abs(map[i][j - 1].terrain) == MOUNTAIN)
                        {
                            mountX = i;
                            mountY = j - 1;
                            break;
                        }
                    }
                    
                    if (i < (GRID_X_NUM - 1))
                    {
                        if (abs(map[i + 1][j].terrain) == MOUNTAIN)
                        {
                            mountX = i + 1;
                            mountY = j;
                            break;
                        }
                    }
                    
                    if (j < (GRID_Y_NUM - 1))
                    {
                        if (abs(map[i][j + 1].terrain) == MOUNTAIN)
                        {
                            mountX = i;
                            mountY = j + 1;
                            break;
                        }
                    }
                }
            }
        }
    }
    else if (mountainWithFlag)
    {
        mountainWithFlag = false;
        mountX = -1;
        mountY = -1;
        
        for (var i = 0; i < GRID_X_NUM; i++)
        {
            for (var j = 0; j < GRID_Y_NUM; j++)
            {
                var loc = map[i][j];
                
                if (loc.owner != player && loc.terrain == -MOUNTAIN)
                {
                    mountX = i;
                    mountY = j;
                    break;
                }
            }
        }
    }
    
    if (mountX == -1 || mountY == -1)
    {
        fire1pressed = true;
        trappedIn = false;
        exit;
    }
    
    selX = mountX;
    selY = mountY;
    fire2pressed = true;
}
else if (state == STATE_ACTIONS && subState == (200 + (10 * EARTH_MOVE) + 3) && (aiTimer % THINK_TIME) == 0)
{
    var mountX = -1;
    var mountY = -1;
    
    for (var i = 0; i < GRID_X_NUM; i++)
    {
        for (var j = 0; j < GRID_Y_NUM; j++)
        {
            var loc = map[i][j];
            
            if (loc.owner == opp)
            {
                if (i < (GRID_X_NUM - 1))
                {
                    var _terr = abs(map[i + 1][j].terrain);
                    
                    if (_terr != MOUNTAIN && _terr >= 3)
                    {
                        mountX = i + 1;
                        mountY = j;
                        break;
                    }
                }
                
                if (j < (GRID_Y_NUM - 1))
                {
                    var _terr = abs(map[i][j + 1].terrain);
                    
                    if (_terr != MOUNTAIN && _terr >= 3)
                    {
                        mountX = i;
                        mountY = j + 1;
                        break;
                    }
                }
                
                if (i > 0)
                {
                    var _terr = abs(map[i - 1][j].terrain);
                    
                    if (_terr != MOUNTAIN && _terr >= 3)
                    {
                        mountX = i - 1;
                        mountY = j;
                        break;
                    }
                }
                
                if (j > 0)
                {
                    var _terr = abs(map[i][j - 1].terrain);
                    
                    if (_terr != MOUNTAIN && _terr >= 3)
                    {
                        mountX = i;
                        mountY = j - 1;
                        break;
                    }
                }
            }
        }
    }
    
    if (mountX == -1 || mountY == -1)
    {
        fire1pressed = true;
        trappedIn = false;
        exit;
    }
    
    selX = mountX;
    selY = mountY;
    fire2pressed = true;
    trappedIn = false;
}
else if (state == STATE_ACTIONS && subState == 100)
{
    if ((aiTimer % THINK_TIME) == 0)
        fire2pressed = true;
}
