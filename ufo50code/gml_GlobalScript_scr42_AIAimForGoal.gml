function scr42_AIAimForGoal()
{
    var ringJustAppeared = false;
    
    if (verify(closestRing))
    {
        if (closestRing.timer == 12)
            ringJustAppeared = true;
        
        if (closestRing.state == closestRing.STATE_READY)
        {
            destX = closestRing.x;
            destY = closestRing.y;
        }
        else
        {
            var ringAng = point_direction(closestRing.x, closestRing.y, x, y);
            destX = closestRing.x + (80 * dcos(ringAng));
            destY = closestRing.y - (80 * dsin(ringAng));
        }
    }
    else if (verify(o42_SpawnPlayer))
    {
        var spawnQuadX;
        
        if (o42_SpawnPlayer.x < 192)
            spawnQuadX = 0;
        else
            spawnQuadX = 1;
        
        var spawnQuadY;
        
        if (o42_SpawnPlayer.y < 100)
            spawnQuadY = 0;
        else
            spawnQuadY = 1;
        
        if (spawnQuadX == 0 && destX < 192)
            destX = scrIRandomRange(224, 320);
        else if (spawnQuadX == 1 && destX >= 192)
            destX = scrIRandomRange(64, 160);
        
        if (spawnQuadY == 0 && destY < 100)
            destY = scrIRandomRange(132, 160);
        else if (spawnQuadY == 1 && destY >= 100)
            destY = scrIRandomRange(40, 68);
    }
    else if (verify(opp))
    {
        if (opp.hp > hp && o42_Game.objective == o42_Game.OBJECTIVE_KO && o42_Game.matchTimer <= 500)
        {
            destX = opp.x;
            destY = opp.y;
            
            if (object_index == o42_GravFlipper || object_index == o42_Elevator)
            {
                if (opp.x > 192)
                    destX = opp.x - 100;
                else
                    destX = opp.x + 100;
                
                if (destX < 48)
                    destX = 48;
                
                if (destX > 336)
                    destX = 346;
            }
        }
        else if (opp.rings > rings)
        {
            destX = opp.x;
            destY = opp.y;
            
            if (object_index == o42_GravFlipper || object_index == o42_Elevator)
            {
                if (opp.x > 192)
                    destX = opp.x - 100;
                else
                    destX = opp.x + 100;
                
                if (destX < 48)
                    destX = 48;
                
                if (destX > 336)
                    destX = 346;
            }
        }
        else if (opp.rings < rings)
        {
            if (oppQuadX == 0 && destX < 192)
                destX = scrIRandomRange(224, 320);
            else if (oppQuadX == 1 && destX >= 192)
                destX = scrIRandomRange(64, 160);
            
            if (oppQuadY == 0 && destY < 100)
                destY = scrIRandomRange(132, 160);
            else if (oppQuadY == 1 && destY >= 100)
                destY = scrIRandomRange(40, 68);
        }
        else if (opp.hurt || opp.invincible)
        {
            if (oppQuadX == 0 && destX < 192)
                destX = scrIRandomRange(224, 320);
            else if (oppQuadX == 1 && destX >= 192)
                destX = scrIRandomRange(64, 160);
            
            if (oppQuadY == 0 && destY < 100)
                destY = scrIRandomRange(132, 160);
            else if (oppQuadY == 1 && destY >= 100)
                destY = scrIRandomRange(40, 68);
        }
        else
        {
            destX = -1;
            destY = -1;
        }
    }
    else
    {
        destX = -1;
        destY = -1;
    }
    
    if (destX == -1)
    {
        vertDirection = 0;
        
        if (aiDirection == 0 && scrRandom(100) <= 5)
            faceDirection = faceOpponent;
        
        if (onGround && scrRandom(100) <= 1 && !stopTimer)
        {
            if (aiDirection == 0)
                aiDirection = scrChoose(LEFT, RIGHT);
            else
                aiDirection *= -1;
        }
        
        if (touchLeft)
            aiDirection = RIGHT;
        
        if (touchRight)
            aiDirection = LEFT;
    }
    else
    {
        if ((object_index != s42_Hoverer || !jumping) && (scrRandom(100) <= aimForGoalOdds[d] || ringJustAppeared))
        {
            if (abs(x - destX) <= 8 && abs(y - destY) <= 64)
            {
                aiDirection = 0;
                stopTimer = 16;
            }
            else if (x < destX)
            {
                aiDirection = RIGHT;
            }
            else
            {
                aiDirection = LEFT;
            }
            
            if (y < destY)
                vertDirection = AIM_DOWN;
            else
                vertDirection = AIM_UP;
        }
        
        if (touchLeft)
            aiDirection = RIGHT;
        
        if (touchRight)
            aiDirection = LEFT;
    }
}
