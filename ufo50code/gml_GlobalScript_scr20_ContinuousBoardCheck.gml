function scr20_ContinuousBoardCheck(arg0, arg1)
{
    var cX = playerX[cp];
    var cY = playerY[cp];
    var pushingAnEnemy = false;
    var enemyToPush = -4;
    var distanceCompleted = 0;
    var canCrossWalls = false;
    
    if (card.category == CARD_MOVEMENT && traversing[cp])
        canCrossWalls = true;
    
    if (card.category == CARD_ATTACK && aiming[cp])
        canCrossWalls = true;
    
    var _onWall = onWall;
    var _startedOnWall = onWall;
    
    while (true)
    {
        var moveAttack = false;
        var pushStomp = false;
        var pushSpray = false;
        cX += arg0;
        cY += arg1;
        
        if (!scr20_OnBoard(cX, cY))
            break;
        
        if (distanceCompleted == card.range)
            break;
        
        if (pushingAnEnemy && scr20_GetBoardCount(PIECE_TREASURE, cX, cY))
            break;
        
        if (card.category == CARD_MOVEMENT && !scr20_GetBoardCount(PIECE_WALL, cX, cY) && _onWall)
            moveAttack = true;
        
        if (pushingAnEnemy && _onWall && moveAttack)
        {
            if (verify(enemyToPush))
            {
                if (enemyToPush.onWall)
                {
                    pushingAnEnemy = false;
                    pushStomp = true;
                }
            }
        }
        
        if (poweredUp[cp])
            moveAttack = true;
        
        if (pushingAnEnemy && scr20_GetBoardCount(PIECE_SPRAY, cX, cY))
        {
            pushingAnEnemy = false;
            pushSpray = true;
        }
        
        if (scr20_GetBoardCount(PIECE_WALL, cX, cY) && ((card.category == CARD_MOVEMENT && !_onWall) || (card.category == CARD_ATTACK && !_startedOnWall)) && !canCrossWalls)
            break;
        
        if (scr20_GetBoardCount(PIECE_OPPONENT, cX, cY) && card.category == CARD_MOVEMENT)
            break;
        
        if (scr20_GetBoardCount(PIECE_HOLE, cX, cY) && card.category == CARD_MOVEMENT)
            break;
        
        if (pushingAnEnemy && !scr20_OnBoard(cX + arg0, cY + arg1) && !pushStomp && !pushSpray)
            break;
        
        if (pushingAnEnemy && !pushStomp && !pushSpray)
        {
            if (verify(enemyToPush))
            {
                if (!enemyToPush.onWall && scr20_GetBoardCount(PIECE_WALL, cX + arg0, cY + arg1))
                    break;
            }
        }
        
        if (pushingAnEnemy && scr20_GetBoardCount(PIECE_OPPONENT, cX + arg0, cY + arg1) && !pushStomp && !pushSpray)
            break;
        
        if (pushingAnEnemy && scr20_GetBoardCount(PIECE_ENEMY, cX + arg0, cY + arg1) && !pushStomp && !pushSpray)
            break;
        
        var enemyHere = scr20_GetBoardID(PIECE_ENEMY, cX, cY);
        
        if (verify(enemyHere) && card.category == CARD_MOVEMENT && !moveAttack)
        {
            enemyToPush = scr20_GetBoardID(PIECE_ENEMY, cX, cY);
            var offBoard = !scr20_OnBoard(cX + arg0, cY + arg1);
            var enemyInWay = scr20_GetBoardCount(PIECE_ENEMY, cX + arg0, cY + arg1);
            var wallInWay = scr20_GetBoardCount(PIECE_WALL, cX + arg0, cY + arg1);
            var opponentInWay = scr20_GetBoardCount(PIECE_OPPONENT, cX + arg0, cY + arg1);
            
            if (verify(enemyToPush))
            {
                if (enemyToPush.onWall)
                    wallInWay = false;
            }
            
            if (enemyInWay || wallInWay || opponentInWay || offBoard)
                break;
            else
                pushingAnEnemy = true;
        }
        
        if (verify(enemyHere) && card.category == CARD_MOVEMENT && moveAttack)
        {
            if (enemyHere.invincible)
                break;
        }
        
        if (pushStomp && card.category == CARD_MOVEMENT)
        {
            if (verify(enemyToPush))
            {
                var _invincible = false;
                var eX = cX;
                var eY = cY;
                
                with (enemyToPush)
                {
                    if (o20_Game.enemyPowers[family] == POWER_BODYGUARDS && level >= ENEMY_ADULT && level <= ENEMY_QUEEN)
                    {
                        var hasBodyguard = false;
                        var g = eX - 1;
                        
                        while (g <= (eX + 1))
                        {
                            var h = eY - 1;
                            
                            while (h <= (eY + 1))
                            {
                                enemyHere = scr20_GetBoardID(PIECE_ENEMY, g, h);
                                
                                if (verify(enemyHere))
                                {
                                    if (enemyHere.level == ENEMY_BODYGUARD)
                                        hasBodyguard = true;
                                }
                                
                                h++;
                            }
                            
                            g++;
                        }
                        
                        if (hasBodyguard)
                            _invincible = true;
                        else
                            _invincible = false;
                    }
                }
                
                if (_invincible)
                    break;
            }
        }
        
        access[a][0] = cX;
        access[a][1] = cY;
        
        if (moveAttack && verify(enemyHere))
            access[a][2] = 1;
        else if (pushStomp)
            access[a][2] = 3;
        else if (pushSpray)
            access[a][2] = 3;
        else if (pushingAnEnemy)
            access[a][2] = 2;
        else
            access[a][2] = 0;
        
        a++;
        distanceCompleted++;
        
        if (scr20_GetBoardCount(PIECE_WALL, cX, cY))
            _onWall = true;
        else
            _onWall = false;
    }
    
    return true;
}
