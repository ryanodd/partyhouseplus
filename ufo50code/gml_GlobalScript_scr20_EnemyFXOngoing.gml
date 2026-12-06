function scr20_EnemyFXOngoing()
{
    with (o20_Treasure)
    {
        var enemyGenerator = false;
        var g = xPos - 1;
        
        while (g <= (xPos + 1))
        {
            var h = yPos - 1;
            
            while (h <= (yPos + 1))
            {
                var enemyHere = scr20_GetBoardID(PIECE_ENEMY, g, h);
                
                if (verify(enemyHere))
                {
                    var fam = enemyHere.family;
                    
                    if (other.enemyPowers[fam] == POWER_ANTI_TREASURE && enemyHere.level >= ENEMY_ADULT && enemyHere.level <= ENEMY_QUEEN)
                        enemyGenerator = true;
                }
                
                h++;
            }
            
            g++;
        }
        
        if (enemyGenerator)
        {
            instance_destroy();
            
            repeat (count)
                scr20_CreateBoard(PIECE_ANTI_TREASURE, xPos, yPos);
        }
    }
    
    with (o20_AntiTreasure)
    {
        if (!antiVortex)
        {
            var enemyGenerator = false;
            var g = xPos - 1;
            
            while (g <= (xPos + 1))
            {
                var h = yPos - 1;
                
                while (h <= (yPos + 1))
                {
                    var enemyHere = scr20_GetBoardID(PIECE_ENEMY, g, h);
                    
                    if (verify(enemyHere))
                    {
                        var fam = enemyHere.family;
                        
                        if (other.enemyPowers[fam] == POWER_ANTI_TREASURE && enemyHere.level >= ENEMY_ADULT && enemyHere.level <= ENEMY_QUEEN)
                            enemyGenerator = true;
                    }
                    
                    h++;
                }
                
                g++;
            }
            
            if (!enemyGenerator)
            {
                instance_destroy();
                
                repeat (count)
                    scr20_CreateBoard(PIECE_TREASURE, xPos, yPos);
            }
        }
    }
    
    scr20_InvincibilityUpdate();
    
    with (o20_Enemy)
    {
        var hasMaster = false;
        
        if (level == ENEMY_BODYGUARD)
        {
            var g = xPos - 1;
            
            while (g <= (xPos + 1))
            {
                var h = yPos - 1;
                
                while (h <= (yPos + 1))
                {
                    var possibleMaster = scr20_GetBoardID(PIECE_ENEMY, g, h);
                    
                    if (verify(possibleMaster))
                    {
                        if (other.enemyPowers[possibleMaster.family] == POWER_BODYGUARDS && possibleMaster.level >= ENEMY_ADULT && possibleMaster.level <= ENEMY_QUEEN)
                            hasMaster = true;
                    }
                    
                    h++;
                }
                
                g++;
            }
            
            if (!hasMaster)
            {
                if (other.state == STATE_ENEMY_SPAWN || other.state == STATE_ENEMY_EVOLVE || other.state == STATE_ENEMY_HATCH)
                    instance_destroy();
                else
                    hp = 0;
            }
        }
    }
    
    return true;
}
