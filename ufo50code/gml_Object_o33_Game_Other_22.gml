if (textMessagePos < textMessageLength)
    aiTimer = 1;

if ((aiTimer % 64) != 0)
    exit;

if (player == 1)
    opponent = 2;
else
    opponent = 1;

dCastle = point_distance(generalX[player], generalY[player], castleX[opponent], castleY[opponent]);

for (var p = 1; p <= 2; p++)
{
    armyValue[p] = 0;
    
    for (var q = 0; q < ds_list_size(unitPool[p]); q++)
    {
        var unit = ds_list_find_value(unitPool[p], q);
        var unitClass = unitList[unit];
        armyValue[p] += unitClass.cost;
    }
}

castleThreatened = false;

with (o33_ThreatenPoint)
{
    if (player == other.player && x == other.generalX[other.opponent] && y == other.generalY[other.opponent])
        other.castleThreatened = true;
}

castleExtraTheatened = false;

with (o33_ExtraTheatenPoint)
{
    if (player == other.player && x == other.generalX[other.opponent] && y == other.generalY[other.opponent])
        other.castleExtraTheatened = true;
}

for (i = 0; i < 4; i++)
{
    bestUtility[i] = -1;
    currUtility[i] = 0;
}

canAttack = false;
var longestPath = 0;
var currentPath = 0;

for (var dir = 0; dir < 4; dir++)
{
    utility[dir] = 0;
    var nodeX = generalX[player] + 16 + (NODE_X_SPACING * dcos(dir * 90));
    var nodeY = (generalY[player] + 16) - (NODE_Y_SPACING * dsin(dir * 90));
    var nodeHere = instance_position(nodeX, nodeY, o33_Node);
    
    if (dir == 0)
        roadType = o33_RoadEast;
    
    if (dir == 1)
        roadType = o33_RoadNorth;
    
    if (dir == 2)
        roadType = o33_RoadWest;
    
    if (dir == 3)
        roadType = o33_RoadSouth;
    
    var openRoad = collision_rectangle(generalX[player] + 8, generalY[player] + 8, generalX[player] + 24, generalY[player] + 24, roadType, false, true);
    
    if (instance_exists(nodeHere) && instance_exists(openRoad))
    {
        utility[dir] = scr33_EvaluateNode(nodeHere);
        
        if (utility[dir] == -1)
        {
        }
        else
        {
            currUtility[dir] = utility[dir];
            
            if (currUtility[dir] > bestUtility[dir])
                bestUtility[dir] = currUtility[dir];
            
            currentPath++;
            
            if (currentPath > longestPath)
                longestPath = currentPath;
            
            var prevX = nodeX;
            var prevY = nodeY;
            
            for (var dir2 = 0; dir2 < 4; dir2++)
            {
                utility2[dir2] = 0;
                var nodeX2 = nodeX + (NODE_X_SPACING * dcos(dir2 * 90));
                var nodeY2 = nodeY + (-NODE_Y_SPACING * dsin(dir2 * 90));
                nodeHere = instance_position(nodeX2, nodeY2, o33_Node);
                
                if (dir2 == 0)
                    roadType = o33_RoadEast;
                
                if (dir2 == 1)
                    roadType = o33_RoadNorth;
                
                if (dir2 == 2)
                    roadType = o33_RoadWest;
                
                if (dir2 == 3)
                    roadType = o33_RoadSouth;
                
                openRoad = collision_rectangle(prevX - 8, prevY - 8, prevX + 8, prevY + 8, roadType, false, true);
                var backTracking;
                
                if (abs(dir - dir2) == 2)
                    backTracking = true;
                else
                    backTracking = false;
                
                if (instance_exists(nodeHere) && instance_exists(openRoad) && !backTracking)
                {
                    utility2[dir2] = scr33_EvaluateNode(nodeHere);
                    
                    if (utility2[dir2] == -1)
                    {
                    }
                    else
                    {
                        currUtility[dir] = utility[dir] + utility2[dir2];
                        
                        if (currUtility[dir] > bestUtility[dir])
                            bestUtility[dir] = currUtility[dir];
                        
                        currentPath++;
                        
                        if (currentPath > longestPath)
                            longestPath = currentPath;
                        
                        var prevX2 = nodeX2;
                        var prevY2 = nodeY2;
                        
                        for (var dir3 = 0; dir3 < 4; dir3++)
                        {
                            utility3[dir3] = 0;
                            var nodeX3 = nodeX2 + (NODE_X_SPACING * dcos(dir3 * 90));
                            var nodeY3 = nodeY2 + (-NODE_Y_SPACING * dsin(dir3 * 90));
                            nodeHere = instance_position(nodeX3, nodeY3, o33_Node);
                            
                            if (dir3 == 0)
                                roadType = o33_RoadEast;
                            
                            if (dir3 == 1)
                                roadType = o33_RoadNorth;
                            
                            if (dir3 == 2)
                                roadType = o33_RoadWest;
                            
                            if (dir3 == 3)
                                roadType = o33_RoadSouth;
                            
                            openRoad = collision_rectangle(prevX2 - 8, prevY2 - 8, prevX2 + 8, prevY2 + 8, roadType, false, true);
                            
                            if (abs(dir2 - dir3) == 2)
                                backTracking = true;
                            else
                                backTracking = false;
                            
                            if (instance_exists(nodeHere) && instance_exists(openRoad) && !backTracking)
                            {
                                utility3[dir3] = scr33_EvaluateNode(nodeHere);
                                
                                if (utility3[dir3] == -1)
                                {
                                }
                                else
                                {
                                    currUtility[dir] = utility[dir] + utility2[dir2] + utility3[dir3];
                                    
                                    if (currUtility[dir] > bestUtility[dir])
                                        bestUtility[dir] = currUtility[dir];
                                    
                                    currentPath++;
                                    
                                    if (currentPath > longestPath)
                                        longestPath = currentPath;
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}

var bestChoice = -1;
var highestUtility = 0;
var i = scrIRandomRange(0, 3);

repeat (4)
{
    if (bestUtility[i] > highestUtility)
    {
        highestUtility = bestUtility[i];
        bestChoice = i;
    }
    
    i++;
    
    if (i >= 4)
        i = 0;
}

if (bestChoice == -1)
{
    highestUtility = -1;
    i = scrIRandomRange(0, 3);
    
    repeat (4)
    {
        if (bestUtility[i] > highestUtility)
        {
            highestUtility = bestUtility[i];
            bestChoice = i;
        }
        
        i++;
        
        if (i >= 4)
            i = 0;
    }
    
    if (moves == (moveMax[player] - 1) && longestPath < 3 && highestUtility == 0)
        bestChoice = -1;
}

if (castleThreatened && !canAttack && (generalX[player] != castleX[player] || generalY[player] != castleY[player]) && moves == (moveMax[player] - 1) && ds_list_size(unitPool[player]) > 0)
    bestChoice = -1;

if (bestChoice == 0)
    pressRight = true;

if (bestChoice == 1)
    pressUp = true;

if (bestChoice == 2)
    pressLeft = true;

if (bestChoice == 3)
    pressDown = true;

if (bestChoice == -1)
    fire1pressed = true;
