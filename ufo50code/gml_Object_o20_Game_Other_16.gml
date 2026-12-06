if (subState == 0)
{
    subState = 1;
    
    if (card.category == CARD_MOVEMENT)
        scrSfx(soundMove, 45);
    
    if (card.category == CARD_ATTACK || card.category == CARD_SPECIAL_ATTACK)
        scrSfx(soundExplode, 50);
    
    moveX = 0;
    moveY = 0;
    directionX = 0;
    directionY = 0;
    wasWallHere = scr20_GetBoardCount(PIECE_WALL, playerX[cp], playerY[cp]);
}

if (card.category == CARD_MOVEMENT)
{
    if (card.subCategory == CARD_DISCRETE)
    {
        playerX[cp] = bSelectorX;
        playerY[cp] = bSelectorY;
        var wallHere = scr20_GetBoardCount(PIECE_WALL, playerX[cp], playerY[cp]);
        
        if (wallHere != wasWallHere)
            changedElevation = true;
        
        var enemyVictim = scr20_GetBoardID(PIECE_ENEMY, playerX[cp], playerY[cp]);
        
        if (verify(enemyVictim))
        {
            enemyVictim.squish = true;
            enemyVictim.hp = 0;
        }
        
        scr20_CollectTreasure(playerX[cp], playerY[cp]);
        futureState = STATE_CARD_COMPLETE;
    }
    
    if (card.subCategory == CARD_CONTINUOUS && directionX == 0 && directionY == 0)
    {
        if (playerX[cp] < bSelectorX)
            directionX = 1;
        
        if (playerX[cp] > bSelectorX)
            directionX = -1;
        
        if (playerY[cp] < bSelectorY)
            directionY = 1;
        
        if (playerY[cp] > bSelectorY)
            directionY = -1;
        
        if (directionX != 0 || directionY != 0)
            stateTimer = 8;
        
        scr20_EnemyFXOngoing();
        var wallHere = scr20_GetBoardCount(PIECE_WALL, playerX[cp], playerY[cp]);
        
        if (wallHere != wasWallHere)
            changedElevation = true;
        
        wasWallHere = wallHere;
        var wallAhead = scr20_GetBoardCount(PIECE_WALL, playerX[cp] + directionX, playerY[cp] + directionY);
        var moveAttack = false;
        
        if (wallHere && !wallAhead)
            moveAttack = true;
        
        if (poweredUp[cp])
            moveAttack = true;
        
        var enemyHere = scr20_GetBoardID(PIECE_ENEMY, playerX[cp] + directionX, playerY[cp] + directionY);
        
        if (verify(enemyHere))
        {
            if (moveAttack)
            {
                enemyHere.squish = true;
                enemyHere.hp = 0;
            }
            else
            {
                enemyHere.pushTimer = 8;
                enemyHere.pushDirX = directionX;
                enemyHere.pushDirY = directionY;
            }
        }
        
        scr20_CollectTreasure(playerX[cp], playerY[cp]);
        
        if (playerX[cp] == bSelectorX && playerY[cp] == bSelectorY)
            futureState = STATE_CARD_COMPLETE;
    }
    else if (card.subCategory == CARD_CONTINUOUS)
    {
        moveX += (directionX * 4);
        moveY += (directionY * 4);
        stateTimer--;
        
        if (stateTimer == 0)
        {
            playerX[cp] += directionX;
            playerY[cp] += directionY;
            directionX = 0;
            directionY = 0;
            moveX = 0;
            moveY = 0;
        }
    }
}

if (card.category == CARD_ATTACK || card.category == CARD_SPECIAL_ATTACK)
{
    for (var i = 0; i < array_length(effect); i++)
    {
        cX = effect[i][0];
        cY = effect[i][1];
        var treasureID = scr20_GetBoardID(PIECE_TREASURE, cX, cY);
        
        if (verify(treasureID))
        {
            explosions[explodeCount] = treasureID;
            explodeCount++;
        }
        
        var antiID = scr20_GetBoardID(PIECE_ANTI_TREASURE, cX, cY);
        
        if (verify(antiID))
            scr20_CreateBoard(PIECE_ANTI_TREASURE, cX, cY);
        
        var enemyID = scr20_GetBoardID(PIECE_ENEMY, cX, cY);
        
        if (verify(enemyID))
        {
            if (superShot[cp] && !enemyID.invincible)
            {
                explosions[explodeCount] = enemyID;
                explodeCount++;
                enemyID.willBlowUp = true;
            }
            else if (enemyID.level == ENEMY_EGG && card.name == "BURST")
            {
                explosions[explodeCount] = enemyID;
                explodeCount++;
            }
            else
            {
                enemyID.hp--;
            }
        }
        
        var playerHere = scr20_GetBoardID(PIECE_PLAYER, cX, cY);
        
        with (playerHere)
            hp = 0;
        
        instance_create((cX * DELTA_X) + LEFT_X, (cY * DELTA_Y) + TOP_Y, o20_Explosion);
    }
    
    if (is_array(explosions))
        futureState = STATE_EXPLODING;
    else
        futureState = STATE_CARD_COMPLETE;
}

if (card.category == CARD_SPECIAL || card.category == CARD_SPECIAL_MOVEMENT)
{
    if (card.name == "RESUPPLY")
    {
        var newTreasure = scr20_CreateBoard(PIECE_TREASURE, bSelectorX, bSelectorY);
        scrSfx(soundDrop, 50);
        
        if (verify(newTreasure))
        {
            if (newTreasure.count >= ENERGY_THRESHOLD && newTreasure.object_index == o20_Treasure)
            {
                scrSfx(soundEnergyOverflow, 60);
                explosions[explodeCount] = newTreasure;
                explodeCount++;
                futureState = STATE_EXPLODING;
                exit;
            }
        }
    }
    
    if (card.name == "COLLECT")
    {
        var g = bSelectorX - 1;
        
        while (g <= (bSelectorX + 1))
        {
            var h = bSelectorY - 1;
            
            while (h <= (bSelectorY + 1))
            {
                if (scr20_OnBoard(g, h))
                    scr20_CollectTreasure(g, h);
                
                h++;
            }
            
            g++;
        }
    }
    
    if (card.name == "SHIFT")
    {
        if (bSelectorX == playerX[cp] && bSelectorY == playerY)
            changedElevation = true;
        
        var wallHere = scr20_GetBoardID(PIECE_WALL, bSelectorX, bSelectorY);
        var playerHere = scr20_GetBoardCount(PIECE_PLAYER, bSelectorX, bSelectorY);
        
        if (playerHere)
            changedElevation = true;
        
        if (verify(wallHere))
        {
            scrSfx(soundWallRaiseLower, 70);
            scr20_DeleteBoard(PIECE_WALL, bSelectorX, bSelectorY);
        }
        else
        {
            scrSfx(soundWallRaiseLower, 70);
            scr20_CreateBoard(PIECE_WALL, bSelectorX, bSelectorY);
        }
    }
    
    if (card.name == "WARP" || card.name == "TRANSPORT" || card.name == "TUNNEL")
    {
        playerX[cp] = bSelectorX;
        playerY[cp] = bSelectorY;
        scr20_CollectTreasure(playerX[cp], playerY[cp]);
        scrSfx(soundMove, 45);
        var enemyVictim = scr20_GetBoardID(PIECE_ENEMY, playerX[cp], playerY[cp]);
        
        if (verify(enemyVictim))
        {
            enemyVictim.squish = true;
            enemyVictim.hp = 0;
        }
        
        var wallHere = scr20_GetBoardCount(PIECE_WALL, playerX[cp], playerY[cp]);
        
        if (wallHere != wasWallHere)
            changedElevation = true;
        
        wasWallHere = wallHere;
    }
    
    if (card.name == "DIG")
    {
        scr20_CreateBoard(PIECE_HOLE, bSelectorX, bSelectorY);
        scrSfx(soundWallRaiseLower, 50);
    }
    
    if (card.name == "DEVOLVE")
    {
        scrSfx(soundSquished, 50);
        var g = bSelectorX - 1;
        
        while (g <= (bSelectorX + 1))
        {
            var h = bSelectorY - 1;
            
            while (h <= (bSelectorY + 1))
            {
                if (scr20_OnBoard(g, h))
                {
                    var enemyHere = scr20_GetBoardID(PIECE_ENEMY, g, h);
                    
                    with (enemyHere)
                    {
                        if (level != ENEMY_BODYGUARD)
                        {
                            level = ENEMY_BABY;
                            hp = 1;
                            invincible = false;
                            devolved = true;
                        }
                    }
                }
                
                h++;
            }
            
            g++;
        }
    }
    
    if (card.name == "SPRAY")
    {
        scrSfx(soundPowerUp, 70);
        scr20_CreateBoard(PIECE_SPRAY, bSelectorX, bSelectorY);
    }
    
    futureState = STATE_CARD_COMPLETE;
}
