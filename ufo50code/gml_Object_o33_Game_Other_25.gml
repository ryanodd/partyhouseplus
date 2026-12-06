if (subState == SUB_AIM_START)
{
    aiState = 0;
    scr33_LoadAI(difficulty);
    degreesTested = 0;
    testAngle = aimerAngle;
    mostUtility = -999999;
    bestAngle = testAngle;
    rotationDir = scrChoose(aiRotationAmount, -aiRotationAmount);
    shotError = 0;
}

if (subState == SUB_AIM)
{
    if (aiState == 0)
    {
        aiState = 1;
        var unitXTotal = 0;
        var unitYTotal = 0;
        var unitTotal = 0;
        
        with (o33__Unit)
        {
            if (player != other.player)
            {
                unitXTotal += pX;
                unitYTotal += pY;
                unitTotal++;
            }
        }
        
        enemyCenterX = unitXTotal / unitTotal;
        enemyCenterY = unitYTotal / unitTotal;
        unitXTotal = 0;
        unitYTotal = 0;
        unitTotal = 0;
        
        with (o33__Unit)
        {
            if (player == other.player)
            {
                unitXTotal += pX;
                unitYTotal += pY;
                unitTotal++;
            }
        }
        
        friendCenterX = unitXTotal / unitTotal;
        friendCenterY = unitYTotal / unitTotal;
    }
    
    if (aiState == 1)
    {
        currUnit.thinking = true;
        
        repeat (aiDegreesPerFrame)
        {
            testAngle += rotationDir;
            degreesTested += abs(rotationDir);
            
            if (testAngle >= 360)
                testAngle -= 360;
            else if (testAngle < 0)
                testAngle += 360;
            
            var testX = scr33_GetAimX(currUnit, testAngle);
            var testY = scr33_GetAimY(currUnit, testAngle);
            var predict;
            
            if (shotMode == UnknownEnum.Value_1)
            {
                if (!currUnit.stunned)
                    predict = scr33_PredictShot(currUnit, testAngle, currUnit.meleePow * GC_SPEED_PER_POW, shotMode, aiBounceLimit, ray_bounce_list, wallStack);
                else
                    predict = scr33_PredictShot(currUnit, testAngle, STUN_POW, shotMode, aiBounceLimit, ray_bounce_list, wallStack);
            }
            else if (shotMode == UnknownEnum.Value_2)
            {
                predict = scr33_PredictShot(currUnit, testAngle, currUnit.rangePow * GC_SPEED_PER_POW, shotMode, aiBounceLimit, ray_bounce_list, wallStack);
            }
            
            if (!instance_exists(predict))
                continue;
            
            var finalX = -1;
            var finalY = -1;
            
            if (is_array(predict.path))
            {
                finalX = predict.path[predict.pathIndex - 1][0];
                finalY = predict.path[predict.pathIndex - 1][1];
            }
            
            var friendlyHits = 0;
            var friendlyNearWaterHits = 0;
            var friendlySickHits = 0;
            var friendlyVampireHeals = 0;
            var enemyHits = 0;
            var enemyNearWaterHits = 0;
            var enemyWeakHits = 0;
            var enemyUniqueHits = 0;
            var enemyVampireHeals = 0;
            
            if (is_array(predict.hits))
            {
                var n = array_length(predict.hits);
                
                for (var i = 0; i < n; i++)
                {
                    if (!instance_exists(predict.hits[i]))
                        continue;
                    
                    if (predict.hits[i].player == player)
                    {
                        friendlyHits++;
                        
                        if (predict.hits[i].nearWater && !predict.hits[i].waterSafe)
                            friendlyNearWaterHits++;
                        
                        if (predict.hits[i].stunned || predict.hits[i].poisoned)
                            friendlySickHits++;
                        
                        if (predict.hits[i].lifeDrain && shotMode == UnknownEnum.Value_2 && currUnit.projType == UnknownEnum.Value_2)
                            friendlyVampireHeals++;
                    }
                    else if (predict.damage > 0 || !predict.hits[i].poisoned)
                    {
                        enemyHits++;
                        
                        if (predict.hits[i].nearWater && !predict.hits[i].waterSafe)
                            enemyNearWaterHits++;
                        
                        if (predict.hits[i].poisoned || predict.hits[i].hp <= predict.damage)
                            enemyWeakHits++;
                        
                        if (predict.hits[i].lifeDrain && shotMode == UnknownEnum.Value_2 && currUnit.projType == UnknownEnum.Value_2)
                            enemyVampireHeals++;
                        
                        var isUnique = true;
                        var j = i - 1;
                        
                        while (j >= 0)
                        {
                            if (predict.hits[i] == predict.hits[j])
                                isUnique = false;
                            
                            j--;
                        }
                        
                        if (isUnique)
                            enemyUniqueHits++;
                    }
                }
            }
            
            var goldGain = 0;
            var crystalGain = 0;
            var hpGain = 0;
            
            if (is_array(predict.collects) && shotMode == UnknownEnum.Value_1)
            {
                var n = array_length(predict.collects);
                
                for (var i = 0; i < n; i++)
                {
                    if (!instance_exists(predict.collects[i]))
                        continue;
                    
                    if (predict.collects[i].object_index == o33_Gold || predict.collects[i].object_index == o33_Gold5)
                        goldGain += predict.collects[i].value;
                    
                    if (predict.collects[i].object_index == o33_Crystal || predict.collects[i].object_index == o33_Crystal3)
                        crystalGain += predict.collects[i].value;
                    
                    if (predict.collects[i].object_index == o33_Potion)
                        hpGain += predict.collects[i].value;
                }
            }
            
            if (is_array(predict.bumpers))
            {
                var n = array_length(predict.bumpers);
                
                for (var i = 0; i < n; i++)
                {
                    if (!instance_exists(predict.bumpers[i]))
                        continue;
                    
                    if (predict.bumpers[i].object_index == o33_GoldBoulder)
                        goldGain++;
                    
                    if (predict.bumpers[i].object_index == o33_CrystalBig)
                        crystalGain++;
                    
                    if (predict.bumpers[i].object_index == o33_Fountain && shotMode != UnknownEnum.Value_2)
                        hpGain++;
                }
            }
            
            goldGain *= currUnit.mining;
            crystalGain *= currUnit.mining;
            var posUtility = 0;
            
            if (shotMode == UnknownEnum.Value_1)
            {
                var dEnemy = point_distance(finalX, finalY, enemyCenterX, enemyCenterY);
                var dFriend = point_distance(finalX, finalY, friendCenterX, friendCenterY);
                var dMe = point_distance(finalX, finalY, currUnit.pX, currUnit.pY);
                
                if (currUnit.type != UnknownEnum.Value_7 && currUnit.type != UnknownEnum.Value_8)
                    posUtility = dMe + (0.5 * dFriend);
                else if (currUnit.type == UnknownEnum.Value_7 || currUnit.type == UnknownEnum.Value_8)
                    posUtility = dMe + (0.5 * (800 - dFriend));
                
                if (currUnit.damage >= 3 || (currUnit.damage >= 2 && currUnit.hp >= 5 && !currUnit.poisoned))
                    posUtility += (800 - dEnemy);
                
                if (turnsWithoutDamage >= (TURNS_UNTIL_STALEMATE - 2))
                    posUtility += (800 - dEnemy);
                
                if (!currUnit.sandSafe && predict.onSand)
                    posUtility -= 500;
                
                if (predict.drowned)
                    posUtility -= 8000;
                
                if (fogMargin > 0 && !point_in_rectangle(finalX, finalY, fogMargin, fogMargin, room_width - fogMargin - 1, room_height - fogMargin - 1))
                {
                    var lastMelee = 0;
                    var n = array_length(currUnit.shotSequence);
                    
                    for (var s = 0; s < n; s++)
                    {
                        if (currUnit.shotSequence[s] == UnknownEnum.Value_1)
                            lastMelee = s;
                    }
                    
                    if (shotStep == lastMelee || currUnit.stunned)
                        posUtility -= 8000;
                    else
                        posUtility -= 200;
                }
                
                if (!currUnit.waterSafe && predict.nearWater)
                    posUtility -= 200;
                
                if (currUnit.waterSafe && predict.onWater)
                    posUtility += 500;
            }
            else if (shotMode == UnknownEnum.Value_2 && currUnit.projType == UnknownEnum.Value_8)
            {
                var dEnemy = point_distance(finalX, finalY, enemyCenterX, enemyCenterY);
                var dTarget = 9999;
                
                if (is_array(predict.hits))
                {
                    var n = array_length(predict.hits);
                    
                    for (var i = 0; i < n; i++)
                    {
                        if (!instance_exists(predict.hits[i]))
                            continue;
                        
                        if (predict.hits[i].player != player)
                        {
                            var dist = point_distance(finalX, finalY, predict.hits[i].pX, predict.hits[i].pY);
                            
                            if (dist < dTarget)
                                dTarget = dist;
                        }
                    }
                }
                
                if (dTarget == 9999)
                    posUtility += (800 - dEnemy);
                else
                    posUtility += (800 - dTarget);
            }
            
            var hitUtility = 0;
            
            if (shotMode == UnknownEnum.Value_2 && currUnit.projType == UnknownEnum.Value_2)
            {
                hitUtility += (1000 * (friendlyHits - friendlyNearWaterHits - friendlyVampireHeals));
                hitUtility += (1500 * enemyVampireHeals);
                
                if (currUnit.projType == UnknownEnum.Value_2)
                    hitUtility += (200 * (friendlySickHits - friendlyVampireHeals));
            }
            else if (shotMode == UnknownEnum.Value_2 && currUnit.projType == UnknownEnum.Value_4)
            {
                hitUtility += (1000 * (friendlyHits - friendlyNearWaterHits));
            }
            else
            {
                hitUtility += (900 * enemyHits);
                hitUtility += (200 * enemyUniqueHits);
                hitUtility += (200 * enemyNearWaterHits);
                hitUtility += (200 * enemyWeakHits);
                hitUtility -= (1000 * friendlyNearWaterHits);
                
                if (shotMode == UnknownEnum.Value_1)
                    hitUtility -= (2000 * predict.hazardHits);
            }
            
            var resourceUtility = 0;
            resourceUtility += (400 * goldGain);
            var totalRangeUnits = 0;
            var myRangeUnits = 0;
            
            with (o33__Unit)
            {
                if (projCost > 0)
                    totalRangeUnits++;
                
                if (player == other.player && projCost > 0)
                    myRangeUnits++;
            }
            
            if (totalRangeUnits > 0 && aiArrowDenial)
                resourceUtility += (400 * crystalGain);
            else if (myRangeUnits > 0 && !aiArrowDenial)
                resourceUtility += (400 * crystalGain);
            
            if (myRangeUnits > 0 && crystals[player] <= 1)
                resourceUtility += (400 * crystalGain);
            
            if (currUnit.hp < currUnit.MAX_HEALTH && !currUnit.lifeDrain)
                resourceUtility += (400 * hpGain);
            
            if (currUnit.poisoned || currUnit.stunned || currUnit.hp <= 2)
                resourceUtility += (1000 * hpGain);
            
            if (currUnit.lifeDrain)
                resourceUtility -= (2400 * hpGain);
            
            var finalUtility = posUtility + resourceUtility + hitUtility;
            var blockedShot = -4;
            
            if (shotMode == UnknownEnum.Value_2)
            {
                with (o33_TestProjectile)
                    blockedShot = scr33_BallCollision(testX, testY);
            }
            
            if (instance_exists(blockedShot))
                finalUtility = -999999;
            
            if (finalUtility > mostUtility)
            {
                mostUtility = finalUtility;
                bestAngle = testAngle;
            }
            
            with (o33_Ray)
                instance_destroy();
            
            if (degreesTested >= aiDegreesToSearch)
            {
                if (scrIRandomRange(1, 100) <= aiErrorChance && !upgrades[player][UP_AIMING])
                {
                    do
                        shotError = scrIRandomRange(-aiErrorRange, aiErrorRange);
                    until (shotError != 0);
                    
                    bestAngle += shotError;
                }
                
                aiState = 2;
                exit;
            }
        }
    }
    
    if (aiState == 2)
    {
        currUnit.thinking = false;
        var angleDiff = angle_difference(aimerAngle, bestAngle);
        
        if (angleDiff < 0)
            aimerAngle += 2;
        
        if (angleDiff > 0)
            aimerAngle -= 2;
        
        if (aimerAngle >= 360)
            aimerAngle -= 360;
        
        if (aimerAngle < 0)
            aimerAngle += 360;
        
        angleDiff = angle_difference(aimerAngle, bestAngle);
        
        if (abs(angleDiff) <= 2)
        {
            aimerAngle = bestAngle;
            fire2pressed = true;
            
            if (instance_exists(blocking))
            {
                bestAngle -= shotError;
                shotError = 0;
            }
        }
        
        if (!instance_exists(blocking))
            fire2pressed = true;
    }
}

if (subState == SUB_CHARGE)
{
    fire2 = true;
    var angleDiff = angle_difference(aimerAngle, bestAngle);
    
    if (angleDiff < 0)
        aimerAngle += 2;
    
    if (angleDiff > 0)
        aimerAngle -= 2;
    
    if (aimerAngle >= 360)
        aimerAngle -= 360;
    
    if (aimerAngle < 0)
        aimerAngle += 360;
    
    angleDiff = angle_difference(aimerAngle, bestAngle);
    
    if (abs(angleDiff) <= 2)
    {
        aimerAngle = bestAngle;
        
        if (instance_exists(blocking))
        {
            bestAngle -= shotError;
            shotError = 0;
        }
        
        var inFog = false;
        
        if (instance_exists(currUnit))
        {
            if (fogMargin > 0 && !point_in_rectangle(currUnit.pX, currUnit.pY, fogMargin, fogMargin, room_width - fogMargin - 1, room_height - fogMargin - 1))
                inFog = true;
        }
        
        if (mostUtility > 0)
        {
            if (pow == maxPow)
            {
                fire2 = false;
                fire2released = true;
            }
        }
        else if (inFog && shotMode == UnknownEnum.Value_1)
        {
            if (pow == maxPow)
            {
                fire2 = false;
                fire2released = true;
            }
        }
        else
        {
            if (shotMode == UnknownEnum.Value_1 && pow >= 2)
            {
                fire2 = false;
                fire2released = true;
            }
            
            if (shotMode == UnknownEnum.Value_2)
            {
                fire2 = false;
                fire2released = true;
            }
        }
    }
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_2,
    Value_4 = 4,
    Value_7 = 7,
    Value_8
}
