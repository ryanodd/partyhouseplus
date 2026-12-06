function scr50_EvaluateMap()
{
    var UNIT_COUNT_MAXIMUM = 50;
    threatValue = 0;
    
    for (var ii = 0; ii < GRID_X_NUM; ii++)
    {
        for (var jj = 0; jj < GRID_Y_NUM; jj++)
        {
            var loc = map[ii][jj];
            var RIGHT = 0;
            
            if (ii < (GRID_X_NUM - 1))
            {
                adjOwner[RIGHT] = map[ii + 1][jj].owner;
                adjTerrain[RIGHT] = map[ii + 1][jj].terrain;
            }
            else
            {
                adjOwner[RIGHT] = -1;
                adjTerrain[RIGHT] = -1;
            }
            
            var UP = 1;
            
            if (jj > 0)
            {
                adjOwner[UP] = map[ii][jj - 1].owner;
                adjTerrain[UP] = map[ii][jj - 1].terrain;
            }
            else
            {
                adjOwner[UP] = -1;
                adjTerrain[UP] = -1;
            }
            
            var LEFT = 2;
            
            if (ii > 0)
            {
                adjOwner[LEFT] = map[ii - 1][jj].owner;
                adjTerrain[LEFT] = map[ii - 1][jj].terrain;
            }
            else
            {
                adjOwner[LEFT] = -1;
                adjTerrain[LEFT] = -1;
            }
            
            var DOWN = 3;
            
            if (jj < (GRID_Y_NUM - 1))
            {
                adjOwner[DOWN] = map[ii][jj + 1].owner;
                adjTerrain[DOWN] = map[ii][jj + 1].terrain;
            }
            else
            {
                adjOwner[DOWN] = -1;
                adjTerrain[DOWN] = -1;
            }
            
            enemyToThe[RIGHT] = false;
            var xx = ii + 1;
            
            while (xx < GRID_X_NUM)
            {
                for (var yy = 0; yy < GRID_Y_NUM; yy++)
                {
                    if (map[xx][yy].owner == opp)
                        enemyToThe[RIGHT] = true;
                }
                
                xx++;
            }
            
            enemyToThe[LEFT] = false;
            xx = ii - 1;
            
            while (xx >= 0)
            {
                for (var yy = 0; yy < GRID_Y_NUM; yy++)
                {
                    if (map[xx][yy].owner == opp)
                        enemyToThe[LEFT] = true;
                }
                
                xx--;
            }
            
            enemyToThe[UP] = false;
            
            for (xx = 0; xx < GRID_X_NUM; xx++)
            {
                var yy = jj - 1;
                
                while (yy >= 0)
                {
                    if (map[xx][yy].owner == opp)
                        enemyToThe[UP] = true;
                    
                    yy--;
                }
            }
            
            enemyToThe[DOWN] = false;
            
            for (xx = 0; xx < GRID_X_NUM; xx++)
            {
                var yy = jj + 1;
                
                while (yy < GRID_Y_NUM)
                {
                    if (map[xx][yy].owner == opp)
                        enemyToThe[DOWN] = true;
                    
                    yy++;
                }
            }
            
            ownValue[ii][jj] = 0;
            
            for (var k = 0; k < NUM_RESOURCES; k++)
            {
                if (loc.resources[k])
                    ownValue[ii][jj] += 15;
            }
            
            if (loc.terrain <= 2 && loc.owner == 0)
                ownValue[ii][jj] += 150;
            
            for (var dir = 0; dir < 4; dir++)
            {
                if (adjTerrain[dir] <= 2 && adjOwner[dir] == 0)
                    ownValue[ii][jj] += 30;
            }
            
            if (loc.owner == opp && loc.terrain <= 2)
            {
                if (oppCastles >= CASTLES_TO_WIN && flagCounter[opp] >= 2)
                {
                    ownValue[ii][jj] += 800;
                    var numDefendingUnitsHere = min(UNIT_COUNT_MAXIMUM, oppUnitTotals[ii][jj]);
                    
                    repeat (numDefendingUnitsHere)
                        ownValue[ii][jj] -= 1;
                }
                else if ((myCastles + oppCastles) >= 4 && myCastles < CASTLES_TO_WIN)
                {
                    ownValue[ii][jj] += 100;
                    
                    if ((myCastles + oppCastles) >= 6)
                        ownValue[ii][jj] += 50;
                    
                    var numDefendingUnitsHere = min(UNIT_COUNT_MAXIMUM, oppUnitTotals[ii][jj]);
                    
                    repeat (numDefendingUnitsHere)
                        ownValue[ii][jj] -= 1;
                }
            }
            
            var foundFirstAdjacent = false;
            
            for (var dir = 0; dir < 4; dir++)
            {
                if (adjOwner[dir] == opp && adjTerrain[dir] <= 2)
                {
                    if (oppCastles >= CASTLES_TO_WIN && flagCounter[opp] < 2)
                    {
                        if (!foundFirstAdjacent)
                            ownValue[ii][jj] += 125;
                        else
                            ownValue[ii][jj] += 25;
                        
                        var numDefendingUnitsHere = min(UNIT_COUNT_MAXIMUM, oppUnitTotals[ii + dcos(dir * 90)][jj - dsin(dir * 90)]);
                        
                        repeat (numDefendingUnitsHere)
                            ownValue[ii][jj] -= 1;
                        
                        var numOurUnitsHere = min(UNIT_COUNT_MAXIMUM, myUnitTotals[ii][jj]);
                        
                        repeat (numOurUnitsHere)
                            ownValue[ii][jj] += 2;
                    }
                    else if ((myCastles + oppCastles) >= 4 && myCastles < CASTLES_TO_WIN)
                    {
                        if (!foundFirstAdjacent)
                            ownValue[ii][jj] += 20;
                        else
                            ownValue[ii][jj] += 5;
                        
                        var numDefendingUnitsHere = min(UNIT_COUNT_MAXIMUM, oppUnitTotals[ii + dcos(dir * 90)][jj - dsin(dir * 90)]);
                        
                        repeat (numDefendingUnitsHere)
                            ownValue[ii][jj] -= 1;
                        
                        var numOurUnitsHere = min(UNIT_COUNT_MAXIMUM, myUnitTotals[ii][jj]);
                        
                        repeat (numOurUnitsHere)
                            ownValue[ii][jj] += 2;
                    }
                    
                    foundFirstAdjacent = true;
                }
            }
            
            if (loc.owner == player)
            {
                if (myCastles >= CASTLES_TO_WIN)
                    ownValue[ii][jj] += 25;
            }
            
            if (loc.owner == opp)
            {
                var numDefendingUnitsHere = min(UNIT_COUNT_MAXIMUM, oppUnitTotals[ii][jj]);
                
                repeat (numDefendingUnitsHere)
                    ownValue[ii][jj] -= 2;
            }
            
            holdValue[ii][jj] = 0;
            
            for (var dir = 0; dir < 4; dir++)
            {
                if (adjOwner[dir] == opp || (adjOwner[dir] == false && abs(adjTerrain[dir]) != MOUNTAIN && adjTerrain[dir] != -1))
                {
                    if (enemyToThe[dir])
                        holdValue[ii][jj] += 5;
                }
            }
            
            if (loc.owner == player && loc.terrain <= 2 && (oppCastles + myCastles) >= 5)
                holdValue[ii][jj] += 10;
            
            if (loc.owner == opp && loc.terrain <= 2)
                holdValue[ii][jj] += 125;
            
            for (var dir = 0; dir < 4; dir++)
            {
                if (adjOwner[dir] == opp && adjTerrain[dir] <= 2)
                    holdValue[ii][jj] += 30;
            }
            
            var closestDistance = 10;
            
            for (xx = 0; xx < GRID_X_NUM; xx++)
            {
                for (var yy = 0; yy < GRID_Y_NUM; yy++)
                {
                    if (map[xx][yy].owner == opp)
                    {
                        var dist = abs(ii - xx) + abs(jj - yy);
                        
                        if (dist < closestDistance)
                            closestDistance = dist;
                        
                        if (closestDistance < 0)
                            closestDistance = 0;
                    }
                }
            }
            
            if (closestDistance == 1)
                holdValue[ii][jj] += 20;
            
            if (closestDistance == 2)
                holdValue[ii][jj] += 10;
            
            if (loc.owner == player)
            {
                repeat (myUnitTotals[ii][jj])
                    holdValue[ii][jj] -= 1;
            }
            
            if (loc.owner == player)
                threatValue += holdValue[ii][jj];
            
            harassValue[ii][jj] = 0;
            closestDistance = 10;
            
            for (xx = 0; xx < GRID_X_NUM; xx++)
            {
                for (var yy = 0; yy < GRID_Y_NUM; yy++)
                {
                    if (map[xx][yy].owner == player)
                    {
                        var dist = abs(ii - xx) + abs(jj - yy);
                        
                        if (dist < closestDistance)
                            closestDistance = dist;
                    }
                }
            }
            
            if (closestDistance == 1)
                harassValue[ii][jj] += 30;
            
            if (closestDistance == 2)
                harassValue[ii][jj] += 15;
            
            if (closestDistance == 3)
                harassValue[ii][jj] += 10;
            
            if (closestDistance == 4)
                harassValue[ii][jj] += 5;
            
            if (loc.owner == opp)
            {
                harassValue[ii][jj] += 125;
                
                repeat (oppUnitTotals[ii][jj])
                    harassValue[ii][jj] += 5;
            }
        }
    }
}
