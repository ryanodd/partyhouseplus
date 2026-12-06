if (!instance_exists(o50_Game))
    exit;

timer++;

if (team == 1)
    enemyTeam = 2;
else
    enemyTeam = 1;

height = scr50_GetElevation(x, y);

if (flightY <= -8)
    height = 2;

if (moveToTarget && (timer % updateFreq) == 0)
{
    var cellX = scr50_GetCellX(targetX);
    var cellY = scr50_GetCellY(targetY);
    var loopCounter = 0;
    
    while (mp_grid_get_cell(o50_Game.mapGrid, cellX, cellY) == -1)
    {
        targetX += scrChoose(-8, 0, 8);
        
        if (targetX < (o50_Game.COMBAT_LEFT + o50_Game.terrainX))
            targetX = o50_Game.COMBAT_LEFT + o50_Game.terrainX;
        
        if (targetX > ((o50_Game.COMBAT_RIGHT + o50_Game.terrainX) - 1))
            targetX = (o50_Game.COMBAT_RIGHT + o50_Game.terrainX) - 1;
        
        targetY += scrChoose(-8, 0, 8);
        
        if (targetY < o50_Game.COMBAT_TOP)
            targetY = o50_Game.COMBAT_TOP;
        
        if (targetY > (o50_Game.COMBAT_BOTTOM - 1))
            targetY = o50_Game.COMBAT_BOTTOM - 1;
        
        cellX = scr50_GetCellX(targetX);
        cellY = scr50_GetCellY(targetY);
        
        if (scr50_LoopIsStuck(loopCounter++, 101))
            break;
    }
    
    if (!flying)
        mp_grid_clear_rectangle(o50_Game.pathGrid, bbox_left, bbox_top, bbox_right, bbox_bottom);
    else
        mp_grid_clear_rectangle(o50_Game.flightGrid, bbox_left, bbox_top, bbox_right, bbox_bottom);
    
    var pathSuccess;
    
    if (!flying)
        pathSuccess = mp_grid_path(o50_Game.pathGrid, targetPath, x, y, targetX, targetY, true);
    else
        pathSuccess = mp_grid_path(o50_Game.flightGrid, targetPath, x, y, targetX, targetY, true);
    
    if (pathSuccess)
    {
        var nextX = path_get_point_x(targetPath, 1);
        var nextY = path_get_point_y(targetPath, 1);
        tX = nextX;
        tY = nextY;
        aimDirection = point_direction(x, y, nextX, nextY);
        deltaX = spd * dcos(aimDirection);
        deltaY = -spd * dsin(aimDirection);
    }
    else
    {
        pathSuccess = mp_grid_path(o50_Game.mapGrid, targetPath, x, y, targetX, targetY, true);
        
        if (pathSuccess)
        {
            var nextX = path_get_point_x(targetPath, 1);
            var nextY = path_get_point_y(targetPath, 1);
            aimDirection = point_direction(x, y, nextX, nextY);
            deltaX = spd * dcos(aimDirection);
            deltaY = -spd * dsin(aimDirection);
        }
        else
        {
            deltaX = 0;
            deltaY = 0;
            remX = 0;
            remY = 0;
            goal = -4;
        }
    }
    
    if (!flying)
        mp_grid_add_rectangle(o50_Game.pathGrid, bbox_left, bbox_top, bbox_right, bbox_bottom);
    else
        mp_grid_add_rectangle(o50_Game.flightGrid, bbox_left, bbox_top, bbox_right, bbox_bottom);
}

if (moveToTarget)
{
    if (abs(x - targetX) < 1 && abs(y - targetY) < 1)
    {
        deltaX = 0;
        deltaY = 0;
        remX = 0;
        remY = 0;
        x = targetX;
        y = targetY;
    }
}

if (moveToTarget)
{
    if (stuckTimer < updateFreq)
    {
        if (x == prevX && y == prevY && (x != targetX || y != targetY) && (deltaX != 0 || deltaY != 0))
            stuckTimer++;
        else
            stuckTimer = 0;
    }
    
    if (stuckTimer >= updateFreq)
    {
        if (stuckTimer == updateFreq)
        {
            var currDirection = point_direction(0, 0, deltaX, deltaY);
            var newDirection = currDirection + scrChoose(135, 180, 225);
            deltaX = spd * dcos(newDirection);
            deltaY = spd * -dsin(newDirection);
            remX = 0;
            remY = 0;
            goal = -4;
        }
        
        stuckTimer++;
    }
    
    if (stuckTimer == (updateFreq + 56))
        stuckTimer = 0;
    
    prevX = x;
    prevY = y;
}

if (deltaX > 0)
{
    if (!attackTimer)
        faceDirection = 1;
    
    var moveX = deltaX;
    var loopCounter = 0;
    
    while (remX >= 1)
    {
        moveX += remX;
        remX--;
        
        if (scr50_LoopIsStuck(loopCounter++, 102))
            break;
    }
    
    loopCounter = 0;
    
    while (moveX >= 1)
    {
        if (!scr50_ObstacleCheck(bbox_left + 1, bbox_top, bbox_right + 1, bbox_bottom, 0, flying))
            x++;
        else
            remX = 0;
        
        moveX--;
        
        if (scr50_LoopIsStuck(loopCounter++, 103))
            break;
    }
    
    if (moveX > 0)
        remX += moveX;
}

if (deltaX < 0)
{
    if (!attackTimer)
        faceDirection = -1;
    
    var moveX = deltaX;
    var loopCounter = 0;
    
    while (remX <= -1)
    {
        moveX += remX;
        remX++;
        
        if (scr50_LoopIsStuck(loopCounter++, 104))
            break;
    }
    
    loopCounter = 0;
    
    while (moveX <= -1)
    {
        if (!scr50_ObstacleCheck(bbox_left - 1, bbox_top, bbox_right - 1, bbox_bottom, 0, flying))
            x--;
        else
            remX = 0;
        
        moveX++;
        
        if (scr50_LoopIsStuck(loopCounter++, 105))
            break;
    }
    
    if (moveX < 0)
        remX += moveX;
}

if (deltaY > 0)
{
    var moveY = deltaY;
    var loopCounter = 0;
    
    while (remY >= 1)
    {
        moveY += remY;
        remY--;
        
        if (scr50_LoopIsStuck(loopCounter++, 106))
            break;
    }
    
    while (moveY >= 1)
    {
        if (!scr50_ObstacleCheck(bbox_left, bbox_top + 1, bbox_right, bbox_bottom + 1, 0, flying))
            y++;
        else
            remY = 0;
        
        moveY--;
        
        if (scr50_LoopIsStuck(loopCounter++, 107))
            break;
    }
    
    if (moveY > 0)
        remY += moveY;
}

if (deltaY < 0)
{
    var moveY = deltaY;
    var loopCounter = 0;
    
    while (remY <= -1)
    {
        moveY += remY;
        remY++;
        
        if (scr50_LoopIsStuck(loopCounter++, 108))
            break;
    }
    
    while (moveY <= -1)
    {
        if (!scr50_ObstacleCheck(bbox_left, bbox_top - 1, bbox_right, bbox_bottom - 1, 0, flying))
            y--;
        else
            remY = 0;
        
        moveY++;
        
        if (scr50_LoopIsStuck(loopCounter++, 109))
            break;
    }
    
    if (moveY < 0)
        remY += moveY;
}

if (hp <= 0)
    instance_destroy();

if (o50_Game.numPlayers == 2 || team == 1)
{
    if ((timer % 32) == 0)
    {
        if (orders == ORDER_ATTACK)
        {
            var enemyCount = 0;
            
            with (o50__Unit)
            {
                if (team == other.enemyTeam)
                    enemyCount++;
            }
            
            if (enemyCount == 0)
            {
                goal = -4;
                orders = ORDER_HOLD;
            }
        }
        else if (orders == ORDER_RAZE)
        {
            if (instance_number(o50_Building) == 0)
            {
                goal = -4;
                orders = ORDER_HOLD;
            }
        }
    }
}

if (orders == ORDER_ATTACK && attackStyle == MELEE)
{
    if (!instance_exists(goal))
    {
        goal = scr50_GetUnit(x - priorityRange, y - priorityRange, x + priorityRange, y + priorityRange, enemyTeam, -1, true, avoidFlying);
        
        if (!instance_exists(goal))
            goal = scr50_GetUnit(o50_Game.COMBAT_LEFT + o50_Game.terrainX, o50_Game.COMBAT_TOP, o50_Game.COMBAT_RIGHT + o50_Game.terrainX, o50_Game.COMBAT_BOTTOM, enemyTeam, -1, true, avoidFlying);
    }
    else
    {
        var engaged = false;
        
        if (abs(goal.x - x) <= rangeMax && abs(goal.y - y) <= rangeVert)
            engaged = true;
        
        if (!engaged)
        {
            var inFront = scr50_GetUnit(x, y - rangeVert, x + (rangeMax * 2 * faceDirection), y + rangeVert, enemyTeam, -1, true, avoidFlying);
            
            if (instance_exists(inFront))
                goal = inFront;
        }
        
        if (x <= goal.x)
            faceDirection = 1;
        else
            faceDirection = -1;
        
        if (((timer + 1) % updateFreq) == 0)
        {
            if (x < (goal.x - rangeMax))
                targetX = goal.x - rangeMax;
            else if (x > (goal.x + rangeMax))
                targetX = goal.x + rangeMax;
            else if (x < goal.x && x > (goal.x - rangeMin))
                targetX = goal.x - rangeMin;
            else if (x > goal.x && x < (goal.x + rangeMin))
                targetX = goal.x + rangeMin;
            else
                targetX = x;
            
            if (abs(goal.y - y) > rangeVert)
                targetY = goal.y;
            else
                targetY = y;
            
            if (goal.orders == ORDER_FLEE || goal.type == ARCHERS || meleeLeading)
            {
                if (goal.deltaX < 0)
                    targetX += floor(goal.deltaX * goal.updateFreq);
                else if (goal.deltaX > 0)
                    targetX += floor(goal.deltaX * goal.updateFreq);
                
                if (goal.deltaY < 0)
                    targetY += floor(goal.deltaY * goal.updateFreq);
                else if (goal.deltaY > 0)
                    targetY += floor(goal.deltaY * goal.updateFreq);
            }
            
            var cellX = scr50_GetCellX(targetX);
            var cellY = scr50_GetCellY(targetY);
            
            if (mp_grid_get_cell(o50_Game.mapGrid, cellX, cellY) == -1)
            {
                targetX = goal.x;
                targetY = goal.y;
            }
            
            moveToTarget = true;
        }
        
        if (abs(goal.x - x) <= rangeMax && abs(goal.x - x) >= rangeHardMin && abs(goal.y - y) <= rangeVert && (timer % attackFreq) == 0)
            script_execute(attackScript, goal, 0);
    }
}
else if (orders == ORDER_ATTACK && attackStyle == RANGE)
{
    if (!instance_exists(goal))
    {
        if (type == ARCHERS)
            scr50_ArcherRange(id, 0);
        
        if (type == PRIESTS)
            scr50_PriestRange(id, 0);
        
        if (type == BOMBERS)
            scr50_BomberRange(id, 0);
        
        goal = scr50_GetUnit(x - rMax, y - rMax, x + rMax, y + rMax, enemyTeam, -1, true, false);
        
        if (!instance_exists(goal))
            goal = scr50_GetUnit(o50_Game.COMBAT_LEFT + o50_Game.terrainX, o50_Game.COMBAT_TOP, o50_Game.COMBAT_RIGHT + o50_Game.terrainX, o50_Game.COMBAT_BOTTOM, enemyTeam, -1, true, false);
    }
    else
    {
        if (x <= goal.x)
            faceDirection = 1;
        else
            faceDirection = -1;
        
        var goalDist = point_distance(x, (y - 4) + flightY, goal.x, goal.y + goal.flightY);
        
        if (type == ARCHERS)
            scr50_ArcherRange(id, goal.height, goal.flightY);
        
        if (type == PRIESTS)
            scr50_PriestRange(id, goal.height);
        
        if (type == BOMBERS)
            scr50_BomberRange(id, goal.height);
        
        if (((timer + 1) % updateFreq) == 0)
        {
            var shotBlocked = false;
            var aimAngle = point_direction(x, (y - 4) + flightY, goal.x, goal.y + goal.flightY);
            
            if (height <= 1 && goal.height <= 1)
            {
                for (var i = 0; i <= goalDist; i += 4)
                {
                    var elev = scr50_GetElevation(floor(x + (i * dcos(aimAngle))), floor(((y - 4) + flightY) - (i * dsin(aimAngle))));
                    
                    if (elev >= 2)
                        shotBlocked = true;
                }
            }
            
            if (goalDist > rMax || shotBlocked)
            {
                targetX = goal.x;
                targetY = goal.y;
                
                if (type != BOMBERS)
                    goal = -4;
            }
            else if (goalDist < rMin)
            {
                backupAngle = point_direction(goal.x, goal.y + goal.flightY, x, y);
                targetX = x + floor(16 * dcos(backupAngle));
                targetY = y - floor(16 * dsin(backupAngle));
            }
            else
            {
                targetX = x;
                targetY = y;
            }
            
            moveToTarget = true;
        }
        
        if (goalDist <= rMax && goalDist >= rMin && (timer % attackFreq) == 0)
            script_execute(attackScript, goal, 0);
    }
}
else if (orders == ORDER_FLEE)
{
    if (goal != true)
    {
        goal = true;
        
        if (team == 1)
            targetX = o50_Game.COMBAT_LEFT + o50_Game.terrainX;
        else
            targetX = (o50_Game.COMBAT_RIGHT + o50_Game.terrainX) - 1;
        
        targetY = y + scrChoose(-40, -32, -24, -16, -8, 0, 8, 16, 24, 32, 40);
    }
    else
    {
        moveToTarget = true;
        
        if (abs(x - targetX) <= 2 && abs(y - targetY) <= 2)
        {
            scrSfx(o50_Game.soundUnitRetreat, 45);
            
            if (role == ATTACKER)
                o50_Game.attackRunners[type]++;
            
            if (role == DEFENDER)
                o50_Game.defendRunners[type]++;
            
            instance_destroy();
        }
    }
}
else if (orders == ORDER_HOLD && attackStyle == MELEE)
{
    moveToTarget = false;
    deltaX = 0;
    deltaY = 0;
    remX = 0;
    remY = 0;
    targetX = x;
    targetY = y;
    
    if ((timer % attackFreq) == 0)
    {
        var inFront = scr50_GetUnit(x, y - rangeVert, x + (rangeMax * faceDirection), y + rangeVert, enemyTeam, -1, false, avoidFlying);
        var inBack = scr50_GetUnit(x, y - rangeVert, x - (rangeMax * faceDirection), y + rangeVert, enemyTeam, -1, false, avoidFlying);
        
        if (instance_exists(inFront))
        {
            if (abs(x - inFront.x) >= rangeHardMin)
                script_execute(attackScript, inFront, 0);
        }
        else if (instance_exists(inBack))
        {
            if (abs(x - inBack.x) >= rangeHardMin)
                script_execute(attackScript, inBack, 0);
        }
    }
}
else if (orders == ORDER_HOLD && attackStyle == RANGE)
{
    moveToTarget = false;
    deltaX = 0;
    deltaY = 0;
    remX = 0;
    remY = 0;
    targetX = x;
    targetY = y;
    
    if ((timer % attackFreq) == 0)
    {
        var foundVictim = -4;
        
        with (o50__Unit)
        {
            if (team == other.enemyTeam)
            {
                var dist = point_distance(x, y + flightY, other.x, other.y);
                
                if (other.type == ARCHERS)
                    scr50_ArcherRange(other.id, height, flightY);
                
                if (other.type == PRIESTS)
                    scr50_PriestRange(other.id, height);
                
                if (other.type == BOMBERS)
                    scr50_BomberRange(other.id, height);
                
                if (dist <= other.rMax && dist >= other.rMin)
                    foundVictim = id;
            }
        }
        
        if (instance_exists(foundVictim))
            script_execute(attackScript, foundVictim, 0);
    }
}
else if (orders == ORDER_RAZE && attackStyle == MELEE)
{
    if (!instance_exists(goal))
    {
        goal = instance_find(o50_Building, scrIRandom(instance_number(o50_Building) - 1));
        
        if (instance_exists(goal))
        {
            if (o50_Game.defendPlayer == 1)
                targetX = goal.x + 40;
            else
                targetX = goal.x - 8;
            
            targetY = goal.y + scrChoose(0, 8, 16, 24);
            moveToTarget = true;
        }
    }
    else
    {
        with (o50_Building)
        {
            if ((x - 8 - other.x) <= other.rangeMax && abs((y + 16) - other.y) <= (other.rangeVert * 2))
            {
                other.goal = id;
                
                if (o50_Game.defendPlayer == 1)
                    other.targetX = x + 40;
                else
                    other.targetX = x - 8;
                
                other.targetY = other.y;
            }
        }
        
        if (abs(targetX - x) <= rangeMax && abs(targetY - y) <= rangeVert && (timer % attackFreq) == 0)
            script_execute(attackScript, goal, 1);
    }
}
else if (orders == ORDER_RAZE && attackStyle == RANGE)
{
    if (!instance_exists(goal))
    {
        goal = instance_find(o50_Building, scrIRandom(instance_number(o50_Building) - 1));
    }
    else
    {
        var goalX;
        
        if (o50_Game.defendPlayer == 2)
            goalX = goal.x - 8;
        else
            goalX = goal.x + 40;
        
        var goalY = goal.y + 16;
        
        if (x <= goalX)
            faceDirection = 1;
        else
            faceDirection = -1;
        
        var goalDist = point_distance(x, (y - 4) + flightY, goalX, goalY);
        
        if (type == ARCHERS)
            scr50_ArcherRange(id, 0);
        
        if (type == PRIESTS)
            scr50_PriestRange(id, 0);
        
        if (type == BOMBERS)
            scr50_BomberRange(id, 0);
        
        if (((timer + 1) % 24) == 0)
        {
            var shotBlocked = false;
            var aimAngle = point_direction(x, (y - 4) + flightY, goal.x, goal.y);
            
            if (height <= 1)
            {
                for (var i = 0; i <= goalDist; i += 8)
                {
                    var elev = scr50_GetElevation(floor(x + (i * dcos(aimAngle))), floor(((y - 4) + flightY) - (i * dsin(aimAngle))));
                    
                    if (elev >= 2)
                        shotBlocked = true;
                }
            }
            
            if (goalDist > rMax || shotBlocked)
            {
                targetX = goalX;
                targetY = goalY;
            }
            else
            {
                targetX = x;
                targetY = y;
            }
            
            moveToTarget = true;
        }
        
        if (goalDist <= rMax && (timer % attackFreq) == 0)
            script_execute(attackScript, goal, 1);
    }
}
