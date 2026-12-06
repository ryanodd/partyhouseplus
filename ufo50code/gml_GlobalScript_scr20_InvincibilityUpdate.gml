function scr20_InvincibilityUpdate()
{
    with (o20_Enemy)
    {
        if (o20_Game.enemyPowers[family] == POWER_BODYGUARDS && level >= ENEMY_ADULT && level <= ENEMY_QUEEN)
        {
            var hasBodyguard = false;
            var g = xPos - 1;
            
            while (g <= (xPos + 1))
            {
                var h = yPos - 1;
                
                while (h <= (yPos + 1))
                {
                    var enemyHere = scr20_GetBoardID(PIECE_ENEMY, g, h);
                    
                    if (verify(enemyHere))
                    {
                        if (enemyHere.level == ENEMY_BODYGUARD && !enemyHere.willBlowUp)
                            hasBodyguard = true;
                    }
                    
                    h++;
                }
                
                g++;
            }
            
            if (hasBodyguard)
                invincible = true;
            else
                invincible = false;
        }
    }
}
