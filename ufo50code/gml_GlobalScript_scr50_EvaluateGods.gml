function scr50_EvaluateGods()
{
    var totalValue = 0;
    
    for (var g = 0; g < NUM_GODS; g++)
    {
        godValue[g] = scr50_EvaluateGod(g);
        totalValue += godValue[g];
    }
    
    return totalValue;
}

function scr50_EvaluateGod(arg0)
{
    var MOVE_VALUE = 12;
    var godVal = 0;
    
    if (godAvail[arg0] >= GOD_COOLDOWN)
    {
        if ((godPower[player][arg0] % POWER_PER_UPGRADE) == 2)
            godVal += 8;
        
        for (var k = 0; k < NUM_RESOURCES; k++)
            projRes[k] = resources[player][k];
        
        var prog = godPrograms[player][arg0];
        
        for (var a = 0; a <= 2; a++)
        {
            var act = prog.actions[a];
            var par = act.params;
            
            if (act.type == PRODUCE)
            {
                for (var p = 0; p <= 2; p++)
                {
                    var amt = par[p][0];
                    var resType = par[p][1];
                    var buildType = par[p][2];
                    
                    if (resType != -1)
                    {
                        if (buildType == -1)
                        {
                            godVal += (RES_VALUE[resType] * amt);
                            projRes[resType] += amt;
                        }
                        else
                        {
                            godVal += (RES_VALUE[resType] * amt * numBuilds[buildType]);
                            projRes[resType] += amt * numBuilds[buildType];
                        }
                    }
                }
            }
            
            if (act.type == MUSTER)
            {
                for (var p = 0; p <= 2; p++)
                {
                    var amt = par[p][0];
                    var unitType = par[p][1];
                    var buildType = par[p][2];
                    
                    if (unitType != -1)
                        godVal += (UNIT_VALUE[unitType] * amt * numBuilds[buildType]);
                }
            }
            
            if (act.type == MOVE)
            {
                godVal += MOVE_VALUE;
                
                if (par[0][MOVE_DIAGONAL] == 1)
                    godVal += 8;
                
                if (par[0][MOVE_MOUNTAIN] == 1)
                    godVal += (8 + (4 * mountainWithFlag));
                
                if (par[0][MOVE_ATTACK] == 1)
                    godVal += 8;
                
                if (oppCastles >= CASTLES_TO_WIN || myCastles >= CASTLES_TO_WIN)
                    godVal += 200;
            }
            
            if (act.type == RECRUIT)
            {
                var buyMax = scr50_AIBuyLimit(myCastles, oppCastles);
                var sumValue = 0;
                var numValue = 0;
                
                for (var p = 0; p <= 2; p++)
                {
                    var unitType = par[p][0];
                    var cost = par[p][1];
                    var resType = par[p][2];
                    
                    if (unitType != -1)
                    {
                        numValue++;
                        var numCanBuy = floor(projRes[resType] / cost);
                        
                        if (resType == FOSSILS)
                            numCanBuy = floor((projRes[resType] - aiSaveFossils) / cost);
                        
                        numCanBuy = min(numCanBuy, buyMax);
                        sumValue += (numCanBuy * UNIT_VALUE[unitType]);
                        
                        if (AI_COUNTERDRAFT && unitType == prefUnit)
                            sumValue += (numCanBuy * UNIT_VALUE[unitType]);
                        
                        var savings = numCanBuy * (UNIT_VALUE[unitType] - (RES_VALUE[resType] * cost));
                        sumValue += savings;
                    }
                }
                
                godVal += ceil(sumValue / numValue);
            }
            
            if (act.type == BUILD)
            {
                var buildLocations = 0;
                
                for (var ii = 0; ii < GRID_X_NUM; ii++)
                {
                    for (var jj = 0; jj < GRID_Y_NUM; jj++)
                    {
                        if (map[ii][jj].owner == player)
                        {
                            buildLocations += 3;
                            
                            for (var kk = 0; kk < NUM_BUILDINGS; kk++)
                                buildLocations -= map[ii][jj].buildings[kk];
                        }
                    }
                }
                
                for (var p = 0; p <= 2; p++)
                {
                    var buildType = par[p][0];
                    var cost = par[p][1];
                    var resType = par[p][2];
                    buildValue[p] = 0;
                    
                    if (buildType != -1)
                    {
                        var numCanBuy = floor(projRes[resType] / cost);
                        numCanBuy = min(numCanBuy, buildLocations, maxBuilds[buildType] - numBuilds[buildType]);
                        buildValue[p] += numCanBuy * BLD_VALUE[buildType];
                        var savings = numCanBuy * (BLD_VALUE[buildType] - (RES_VALUE[resType] * cost));
                        buildValue[p] += savings;
                    }
                }
                
                godVal += max(buildValue[0], buildValue[1], buildValue[2]);
            }
            
            if (act.type == MIRACLE)
            {
                if (act.actionID == 8)
                {
                    var offerCost = par[0][1];
                    godVal += ((18 / POWER_PER_UPGRADE) * floor(projRes[FOSSILS] / offerCost));
                    var earthCost = par[1][1];
                    
                    if (trappedIn && projRes[FOSSILS] >= earthCost)
                        godVal += 50;
                    
                    var freezeCost = par[2][1];
                    
                    if (myCastles >= CASTLES_TO_WIN && projRes[FOSSILS] > freezeCost)
                        godVal += 50;
                }
                
                if (act.actionID == 14)
                {
                    var teleportCost = par[1][1];
                    godVal += (MOVE_VALUE * floor(projRes[FOSSILS] / teleportCost));
                    
                    if (oppCastles >= CASTLES_TO_WIN && projRes[FOSSILS] >= teleportCost)
                        godVal += 400;
                    
                    if (trappedIn && projRes[FOSSILS] >= teleportCost)
                        godVal += 50;
                    
                    if (!fogOfWar)
                    {
                        var conjureCost = par[0][1];
                        var averageUnitValue = 7;
                        var availFossils = projRes[FOSSILS];
                        
                        while (availFossils >= teleportCost)
                            availFossils -= teleportCost;
                        
                        var numUnitsAffordable = floor(availFossils / conjureCost);
                        godVal += (averageUnitValue * numUnitsAffordable);
                    }
                }
            }
            
            if (act.type == TRADE)
            {
                var fossilExchangeRate = par[0][3];
                var fossilSellAmt = projRes[FOSSILS] - aiSaveFossils;
                
                if (fossilSellAmt < 0)
                    fossilSellAmt = 0;
                
                godVal += (fossilSellAmt * fossilExchangeRate);
                projRes[SEEDS] += fossilSellAmt * fossilExchangeRate;
                var workerExchangeRate = par[1][1];
                var workerWantAmt = 4 - projRes[WORKERS];
                
                if (workerWantAmt < 0)
                    fossilTradeAmt = 0;
                
                var workerAffordAmt = floor(projRes[SEEDS] / workerExchangeRate);
                var workerBuyAmt = min(workerWantAmt, workerAffordAmt);
                godVal += (workerBuyAmt * RES_VALUE[WORKERS]);
            }
        }
    }
    
    if (arg0 == PLENTY && !SCRAMBLED_ACTIONS)
    {
        if (oppCastles >= CASTLES_TO_WIN && flagCounter[opp] >= 2)
            godVal = 0;
        else if (oppCastles >= CASTLES_TO_WIN && !mountainWithFlag)
            godVal = 0;
    }
    
    godVal = power(godVal, AI_GOD_IQ);
    return godVal;
}
