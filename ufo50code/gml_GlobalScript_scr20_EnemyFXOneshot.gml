function scr20_EnemyFXOneshot(arg0)
{
    if (!verify(arg0))
        return false;
    
    with (arg0)
    {
        if (o20_Game.enemyPowers[family] == POWER_ARMOR && level >= ENEMY_ADULT && level <= ENEMY_QUEEN)
            hp = 2;
        
        if (o20_Game.enemyPowers[family] == POWER_PLATFORMS && level >= ENEMY_ADULT && level <= ENEMY_QUEEN)
        {
            var enemyHere = scr20_GetBoardID(PIECE_ENEMY, xPos - 1, yPos);
            var felorisHere = false;
            
            with (enemyHere)
            {
                if (myPower == POWER_PLATFORMS)
                    felorisHere = true;
            }
            
            var playerHere = scr20_GetBoardCount(PIECE_PLAYER, xPos - 1, yPos);
            
            if (!felorisHere && !playerHere)
                scr20_DeleteBoard(PIECE_WALL, xPos - 1, yPos);
            
            enemyHere = scr20_GetBoardID(PIECE_ENEMY, xPos + 1, yPos);
            felorisHere = false;
            
            with (enemyHere)
            {
                if (myPower == POWER_PLATFORMS)
                    felorisHere = true;
            }
            
            playerHere = scr20_GetBoardCount(PIECE_PLAYER, xPos + 1, yPos);
            
            if (!felorisHere && !playerHere)
                scr20_DeleteBoard(PIECE_WALL, xPos + 1, yPos);
            
            enemyHere = scr20_GetBoardID(PIECE_ENEMY, xPos, yPos - 1);
            felorisHere = false;
            
            with (enemyHere)
            {
                if (myPower == POWER_PLATFORMS)
                    felorisHere = true;
            }
            
            playerHere = scr20_GetBoardCount(PIECE_PLAYER, xPos, yPos - 1);
            
            if (!felorisHere && !playerHere)
                scr20_DeleteBoard(PIECE_WALL, xPos, yPos - 1);
            
            enemyHere = scr20_GetBoardID(PIECE_ENEMY, xPos, yPos + 1);
            felorisHere = false;
            
            with (enemyHere)
            {
                if (myPower == POWER_PLATFORMS)
                    felorisHere = true;
            }
            
            playerHere = scr20_GetBoardCount(PIECE_PLAYER, xPos, yPos + 1);
            
            if (!felorisHere && !playerHere)
                scr20_DeleteBoard(PIECE_WALL, xPos, yPos + 1);
            
            scr20_CreateBoard(PIECE_WALL, xPos, yPos);
        }
        
        if (o20_Game.enemyPowers[family] == POWER_BODYGUARDS && level >= ENEMY_ADULT && level <= ENEMY_QUEEN)
        {
            var _existingBodyguards = 0;
            var g = xPos - 1;
            
            while (g <= (xPos + 1))
            {
                var h = yPos - 1;
                
                while (h <= (yPos + 1))
                {
                    var enemyHere = scr20_GetBoardID(PIECE_ENEMY, g, h);
                    
                    if (verify(enemyHere))
                    {
                        if (enemyHere.level == ENEMY_BODYGUARD)
                            _existingBodyguards++;
                    }
                    
                    h++;
                }
                
                g++;
            }
            
            if (_existingBodyguards < 1)
            {
                var bodyguard = -4;
                var loopEscape = 0;
                
                do
                {
                    xShift = scrIRandomRange(-1, 1);
                    yShift = scrIRandomRange(-1, 1);
                    wallHere = scr20_GetBoardCount(PIECE_WALL, xPos + xShift, yPos + yShift);
                    onWall = scr20_GetBoardCount(PIECE_WALL, xPos, yPos);
                    
                    if (!wallHere || (onWall && wallHere))
                        bodyguard = scr20_CreateBoard(PIECE_ENEMY_FLYING, xPos + xShift, yPos + yShift);
                    
                    loopEscape++;
                    
                    if (loopEscape > 30)
                        break;
                }
                until (verify(bodyguard));
                
                with (bodyguard)
                {
                    family = other.family;
                    level = ENEMY_BODYGUARD;
                    myPower = POWER_BODYGUARDS;
                    flying = true;
                }
                
                invincible = true;
            }
        }
    }
    
    return true;
}
