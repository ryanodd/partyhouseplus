if (subState == 0)
{
    stateTimer++;
    var pauseAmount;
    
    if (prevState == STATE_PLACE_TREASURES)
        pauseAmount = 120;
    else
        pauseAmount = 30;
    
    if (stateTimer >= pauseAmount)
    {
        scr20_InvincibilityUpdate();
        subState = 2;
        stateTimer = 0;
    }
}

if (subState == 1)
{
    stateTimer++;
    
    if (stateTimer >= 30)
    {
        scr20_InvincibilityUpdate();
        subState = 2;
        stateTimer = 0;
    }
}

if (subState == 2)
{
    chainExplosions = false;
    chainCount = 0;
    
    if (is_array(explosions))
    {
        for (var i = 0; i < array_length(explosions); i++)
        {
            var explodingObj = explosions[i];
            
            if (verify(explodingObj))
            {
                scrSfx(soundExplode, 81);
                var onWall = scr20_GetBoardCount(PIECE_WALL, explodingObj.xPos, explodingObj.yPos);
                var eX = explodingObj.xPos - 1;
                
                while (eX <= (explodingObj.xPos + 1))
                {
                    var eY = explodingObj.yPos - 1;
                    
                    while (eY <= (explodingObj.yPos + 1))
                    {
                        if (scr20_OnBoard(eX, eY))
                        {
                            if (onWall == scr20_GetBoardCount(PIECE_WALL, eX, eY))
                            {
                                var enemyID = scr20_GetBoardID(PIECE_ENEMY, eX, eY);
                                
                                if (verify(enemyID))
                                {
                                    if (!superShot[cp])
                                        enemyID.hp--;
                                    
                                    if (superShot[cp] && !enemyID.invincible)
                                    {
                                        chainExplosions[chainCount] = enemyID;
                                        chainCount++;
                                        enemyID.willBlowUp = true;
                                    }
                                }
                                
                                var antiID = scr20_GetBoardID(PIECE_ANTI_TREASURE, eX, eY);
                                
                                if (verify(antiID))
                                    scr20_CreateBoard(PIECE_ANTI_TREASURE, eX, eY);
                                
                                instance_create((eX * DELTA_X) + LEFT_X, (eY * DELTA_Y) + TOP_Y, o20_Explosion);
                                var playerHere = scr20_GetBoardID(PIECE_PLAYER, eX, eY);
                                
                                with (playerHere)
                                    hp = 0;
                                
                                var chainID = scr20_GetBoardID(PIECE_TREASURE, eX, eY);
                                
                                if (verify(chainID))
                                {
                                    chainExplosions[chainCount] = chainID;
                                    chainCount++;
                                }
                            }
                        }
                        
                        eY++;
                    }
                    
                    eX++;
                }
                
                with (explodingObj)
                {
                    if (object_index == o20_Enemy)
                    {
                        hp = 0;
                    }
                    else
                    {
                        if (object_index == o20_Treasure && count >= ENERGY_THRESHOLD)
                            scr20_CreateBoard(PIECE_HOLE, xPos, yPos);
                        
                        instance_destroy();
                    }
                }
            }
        }
    }
    
    if (is_array(chainExplosions))
    {
        explosions = chainExplosions;
        subState = 1;
        stateTimer = 0;
        exit;
    }
    else
    {
        explosions = false;
        explodeCount = 0;
        
        if (prevState == STATE_PLACE_TREASURES)
        {
            if (instance_number(o20_Hunter) == 0 && numPlayers == 1)
            {
                futureState = STATE_GAME_OVER;
                exit;
            }
            else if (points[cp] >= POINT_GOAL && numPlayers == 1)
            {
                futureState = STATE_GAME_OVER;
                exit;
            }
            else
            {
                state = prevState;
                subState = prevSubState;
                stateTimer = 0;
                futureState = state;
                exit;
            }
        }
        else
        {
            futureState = STATE_CARD_COMPLETE;
            exit;
        }
    }
}
