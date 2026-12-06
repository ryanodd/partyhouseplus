if (subState == 0)
{
    var hatch = false;
    
    with (o20_Enemy)
    {
        if (level == ENEMY_EGG)
        {
            level = ENEMY_EGG_HATCHED;
            hatch = family;
            isFlickering = true;
        }
    }
    
    if (hatch)
    {
        for (var g = 0; g < 6; g++)
        {
            for (var h = 0; h < 5; h++)
            {
                with (o20_Treasure)
                    instance_destroy();
                
                var playerHere = scr20_GetBoardCount(PIECE_PLAYER, g, h);
                var enemyHere = scr20_GetBoardCount(PIECE_ENEMY, g, h);
                
                if (!playerHere && !enemyHere)
                {
                    var newEnemy = scr20_CreateBoard(PIECE_ENEMY, g, h);
                    
                    with (newEnemy)
                    {
                        level = ENEMY_QUEEN;
                        family = hatch;
                        myPower = other.enemyPowers[hatch];
                    }
                }
            }
        }
        
        futureState = STATE_GAME_OVER;
        exit;
    }
    else
    {
        subState++;
    }
}

if (subState == 1)
{
    stateTimer++;
    
    if (stateTimer >= 32)
        futureState = STATE_PLACE_TREASURES;
}
