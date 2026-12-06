if (subState == 0)
{
    subState = 1;
    card = deck[cp][selectorX[cp]];
    
    if (!verify(card))
    {
        futureState = STATE_CARD_SELECT;
        exit;
    }
    
    if (numPlayers == 1)
        cardUsed[card.cardID] = true;
    
    onWall = scr20_GetBoardCount(PIECE_WALL, playerX[cp], playerY[cp]);
    scrMessageSet("");
    msgInputs = false;
    access = false;
    a = 0;
    effect = 0;
    e = 0;
    blast = 0;
    b = 0;
    
    if (useNumber == 1)
    {
        changedElevation = false;
        killThisTurn = false;
    }
}

if (subState == 1)
{
    if (card.subCategory == CARD_SELECT_NONE)
    {
        if (card.name == "REST")
        {
            for (var i = 0; i <= 6; i++)
                deck[cp][i].active = true;
            
            poweredUp[cp] = false;
            superShot[cp] = false;
            traversing[cp] = false;
            aiming[cp] = false;
        }
        else if (card.name == "BARRAGE")
        {
            for (var i = 0; i <= 6; i++)
            {
                if (deck[cp][i].category == CARD_ATTACK || deck[cp][i].category == CARD_SPECIAL_ATTACK)
                    deck[cp][i].active = true;
            }
        }
        else if (card.name == "ACCELERATE")
        {
            for (var i = 0; i <= 6; i++)
            {
                if (deck[cp][i].category == CARD_MOVEMENT || deck[cp][i].category == CARD_SPECIAL_MOVEMENT)
                    deck[cp][i].active = true;
            }
        }
        else if (card.name == "MAXIMIZE")
        {
            scrSfx(soundPowerUp, 70);
            
            for (var i = 0; i <= 6; i++)
            {
                if (deck[cp][i] != card && verify(deck[cp][i]))
                {
                    var tmpName = deck[cp][i].name;
                    var tmpActive = deck[cp][i].active;
                    
                    if (tmpName == "RUN" || tmpName == "DASH" || tmpName == "SPRINT")
                    {
                        var upgradedCard = scr20_CreateCard("ZOOM");
                        
                        with (upgradedCard)
                        {
                            downgrade = other.deck[other.cp][i];
                            active = tmpActive;
                        }
                        
                        deck[cp][i] = upgradedCard;
                    }
                    else if (tmpName == "SHOOT" || tmpName == "SNIPE" || tmpName == "BLAST")
                    {
                        var upgradedCard = scr20_CreateCard("ANNIHILATE");
                        
                        with (upgradedCard)
                        {
                            downgrade = other.deck[other.cp][i];
                            active = tmpActive;
                        }
                        
                        deck[cp][i] = upgradedCard;
                    }
                    else if (tmpName == "HOP" || tmpName == "JUMP")
                    {
                        var upgradedCard = scr20_CreateCard("VAULT");
                        
                        with (upgradedCard)
                        {
                            downgrade = other.deck[other.cp][i];
                            active = tmpActive;
                        }
                        
                        deck[cp][i] = upgradedCard;
                    }
                    else if (tmpName == "LOB" || tmpName == "THROW")
                    {
                        var upgradedCard = scr20_CreateCard("LAUNCH");
                        
                        with (upgradedCard)
                        {
                            downgrade = other.deck[other.cp][i];
                            active = tmpActive;
                        }
                        
                        deck[cp][i] = upgradedCard;
                    }
                    else if (tmpName == "ENGAGE")
                    {
                        var upgradedCard = scr20_CreateCard("ENGAGE+");
                        
                        with (upgradedCard)
                        {
                            downgrade = other.deck[other.cp][i];
                            active = tmpActive;
                        }
                        
                        deck[cp][i] = upgradedCard;
                    }
                    else if (tmpName == "MANEUVER")
                    {
                        var upgradedCard = scr20_CreateCard("MANEUVER+");
                        
                        with (upgradedCard)
                        {
                            downgrade = other.deck[other.cp][i];
                            active = tmpActive;
                        }
                        
                        deck[cp][i] = upgradedCard;
                    }
                }
            }
        }
        else if (card.name == "INTENSIFY")
        {
            superShot[cp] = true;
            scrSfx(soundPowerUp, 70);
        }
        else if (card.name == "POWER UP")
        {
            poweredUp[cp] = true;
            scrSfx(soundPowerUp, 70);
        }
        else if (card.name == "TRAVERSE")
        {
            traversing[cp] = true;
            scrSfx(soundPowerUp, 70);
        }
        else if (card.name == "AIM")
        {
            aiming[cp] = true;
            scrSfx(soundPowerUp, 70);
        }
        else if (card.name == "REPLENISH")
        {
            replenishing = true;
            futureState = STATE_PLACE_TREASURES;
            mute(soundSelectA);
            exit;
        }
        else if (card.name == "RECHARGE")
        {
            var left = selectorX[cp] - 1;
            
            if (left < 0)
                left = 6;
            
            var right = selectorX[cp] + 1;
            
            if (right > 6)
                right = 0;
            
            deck[cp][left].active = true;
            deck[cp][right].active = true;
        }
        else if (card.name == "INVERT")
        {
            changedElevation = true;
            scrSfx(soundWallRaiseLower, 70);
            
            for (var g = 0; g <= 5; g++)
            {
                for (var h = 0; h <= 4; h++)
                {
                    if (scr20_GetBoardCount(PIECE_WALL, g, h))
                        scr20_DeleteBoard(PIECE_WALL, g, h);
                    else if (!scr20_GetBoardCount(PIECE_HOLE, g, h))
                        scr20_CreateBoard(PIECE_WALL, g, h);
                }
            }
        }
        else if (card.name == "SCATTER")
        {
            futureState = STATE_SCATTER;
            exit;
        }
        
        futureState = STATE_CARD_COMPLETE;
        exit;
    }
    else
    {
        subState = 2;
    }
}

if (subState == 2)
{
    subState = 3;
    
    if (card.category == CARD_MOVEMENT || card.category == CARD_ATTACK)
    {
        if (card.subCategory == CARD_CONTINUOUS)
        {
            scr20_ContinuousBoardCheck(0, -1);
            scr20_ContinuousBoardCheck(0, 1);
            scr20_ContinuousBoardCheck(-1, 0);
            scr20_ContinuousBoardCheck(1, 0);
            
            if (card.diagonal)
            {
                scr20_ContinuousBoardCheck(-1, -1);
                scr20_ContinuousBoardCheck(-1, 1);
                scr20_ContinuousBoardCheck(1, -1);
                scr20_ContinuousBoardCheck(1, 1);
            }
        }
        
        if (card.subCategory == CARD_DISCRETE)
        {
            for (var g = 0; g < 5; g++)
            {
                for (var h = 0; h < 5; h++)
                {
                    if (card.grid[g][h])
                    {
                        var tmpX = (g - 2) + playerX[cp];
                        var tmpY = (h - 2) + playerY[cp];
                        var wallHere = scr20_GetBoardCount(PIECE_WALL, tmpX, tmpY);
                        var enemyHere = scr20_GetBoardID(PIECE_ENEMY, tmpX, tmpY);
                        var holeHere = scr20_GetBoardCount(PIECE_HOLE, tmpX, tmpY);
                        var opponentHere = scr20_GetBoardCount(PIECE_OPPONENT, tmpX, tmpY);
                        
                        if (scr20_OnBoard(tmpX, tmpY))
                        {
                            if (card.category == CARD_MOVEMENT && !holeHere && !opponentHere)
                            {
                                if (verify(enemyHere))
                                {
                                    invincible = enemyHere.invincible;
                                    
                                    if (!invincible)
                                    {
                                        if (poweredUp[cp] || (onWall && !wallHere))
                                        {
                                            access[a][0] = tmpX;
                                            access[a][1] = tmpY;
                                            
                                            if (verify(enemyHere))
                                                access[a][2] = 1;
                                            else
                                                access[a][2] = 0;
                                            
                                            a++;
                                        }
                                    }
                                }
                                else
                                {
                                    access[a][0] = tmpX;
                                    access[a][1] = tmpY;
                                    
                                    if (verify(enemyHere))
                                        access[a][2] = 1;
                                    else
                                        access[a][2] = 0;
                                    
                                    a++;
                                }
                            }
                            
                            if (card.category == CARD_ATTACK)
                            {
                                if (verify(enemyHere))
                                {
                                    invincible = enemyHere.invincible;
                                    
                                    if (!invincible)
                                    {
                                        access[a][0] = tmpX;
                                        access[a][1] = tmpY;
                                        
                                        if (verify(enemyHere))
                                            access[a][2] = 1;
                                        else
                                            access[a][2] = 0;
                                        
                                        a++;
                                    }
                                }
                                else
                                {
                                    access[a][0] = tmpX;
                                    access[a][1] = tmpY;
                                    
                                    if (verify(enemyHere))
                                        access[a][2] = 1;
                                    else
                                        access[a][2] = 0;
                                    
                                    a++;
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    if (card.category == CARD_SPECIAL || card.category == CARD_SPECIAL_MOVEMENT || card.category == CARD_SPECIAL_ATTACK)
    {
        for (var g = 0; g < 6; g++)
        {
            for (var h = 0; h < 5; h++)
            {
                var playerHere = scr20_GetBoardCount(PIECE_PLAYER, g, h);
                var enemyHere = scr20_GetBoardID(PIECE_ENEMY, g, h);
                var invincibleEnemyHere = false;
                var eggHere = false;
                
                if (verify(enemyHere))
                {
                    invincibleEnemyHere = enemyHere.invincible;
                    
                    if (enemyHere.level == ENEMY_EGG)
                        eggHere = true;
                }
                
                var wallHere = scr20_GetBoardCount(PIECE_WALL, g, h);
                var holeHere = scr20_GetBoardCount(PIECE_HOLE, g, h);
                var treasureHere = scr20_GetBoardCount(PIECE_TREASURE, g, h);
                var antiHere = scr20_GetBoardCount(PIECE_ANTI_TREASURE, g, h);
                var sprayHere = scr20_GetBoardCount(PIECE_SPRAY, g, h);
                var holeNearby = false;
                
                if (scr20_GetBoardCount(PIECE_HOLE, g - 1, h))
                    holeNearby = true;
                
                if (scr20_GetBoardCount(PIECE_HOLE, g + 1, h))
                    holeNearby = true;
                
                if (scr20_GetBoardCount(PIECE_HOLE, g, h - 1))
                    holeNearby = true;
                
                if (scr20_GetBoardCount(PIECE_HOLE, g, h + 1))
                    holeNearby = true;
                
                if (scr20_GetBoardCount(PIECE_HOLE, g - 1, h - 1))
                    holeNearby = true;
                
                if (scr20_GetBoardCount(PIECE_HOLE, g + 1, h - 1))
                    holeNearby = true;
                
                if (scr20_GetBoardCount(PIECE_HOLE, g - 1, h + 1))
                    holeNearby = true;
                
                if (scr20_GetBoardCount(PIECE_HOLE, g + 1, h + 1))
                    holeNearby = true;
                
                var playerNearby = false;
                var pcheck = scr20_GetBoardID(PIECE_PLAYER, g - 1, h);
                
                with (pcheck)
                {
                    if (controller == other.cp)
                        playerNearby = true;
                }
                
                pcheck = scr20_GetBoardID(PIECE_PLAYER, g + 1, h);
                
                with (pcheck)
                {
                    if (controller == other.cp)
                        playerNearby = true;
                }
                
                pcheck = scr20_GetBoardID(PIECE_PLAYER, g, h - 1);
                
                with (pcheck)
                {
                    if (controller == other.cp)
                        playerNearby = true;
                }
                
                pcheck = scr20_GetBoardID(PIECE_PLAYER, g, h + 1);
                
                with (pcheck)
                {
                    if (controller == other.cp)
                        playerNearby = true;
                }
                
                pcheck = scr20_GetBoardID(PIECE_PLAYER, g - 1, h - 1);
                
                with (pcheck)
                {
                    if (controller == other.cp)
                        playerNearby = true;
                }
                
                pcheck = scr20_GetBoardID(PIECE_PLAYER, g + 1, h - 1);
                
                with (pcheck)
                {
                    if (controller == other.cp)
                        playerNearby = true;
                }
                
                pcheck = scr20_GetBoardID(PIECE_PLAYER, g - 1, h + 1);
                
                with (pcheck)
                {
                    if (controller == other.cp)
                        playerNearby = true;
                }
                
                pcheck = scr20_GetBoardID(PIECE_PLAYER, g + 1, h + 1);
                
                with (pcheck)
                {
                    if (controller == other.cp)
                        playerNearby = true;
                }
                
                if (card.subCategory == CARD_SELECT_OPEN && playerHere)
                    continue;
                
                if (card.subCategory == CARD_SELECT_OPEN && verify(enemyHere))
                    continue;
                
                if (card.subCategory == CARD_SELECT_OPEN && holeHere)
                    continue;
                
                if (card.subCategory == CARD_SELECT_SPRAY && verify(enemyHere))
                    continue;
                
                if (card.subCategory == CARD_SELECT_SPRAY && holeHere)
                    continue;
                
                if (card.subCategory == CARD_SELECT_SPRAY && sprayHere)
                    continue;
                
                if (card.subCategory == CARD_SELECT_WALL && holeHere)
                    continue;
                
                if (card.subCategory == CARD_SELECT_WALL && !wallHere && useNumber == 1)
                    continue;
                
                if (card.subCategory == CARD_SELECT_WALL && wallHere && useNumber == 2)
                    continue;
                
                if (card.subCategory == CARD_SELECT_WALL && !wallHere && useNumber == 2 && prevSelectionX == g && prevSelectionY == h)
                    continue;
                
                if (card.subCategory == CARD_SELECT_WALL_UNOCCUPIED && !wallHere)
                    continue;
                
                if (card.subCategory == CARD_SELECT_WALL_UNOCCUPIED && wallHere && verify(enemyHere))
                {
                    if (!enemyHere.invincible && poweredUp[cp])
                    {
                        access[a][0] = g;
                        access[a][1] = h;
                        access[a][2] = 1;
                        a++;
                    }
                }
                else if (card.subCategory == CARD_SELECT_WALL_UNOCCUPIED && playerHere)
                {
                }
                else if (card.subCategory == CARD_SELECT_NEAR_HOLE && holeHere)
                {
                }
                else if (card.subCategory == CARD_SELECT_NEAR_HOLE && playerHere)
                {
                }
                else if (card.subCategory == CARD_SELECT_NEAR_HOLE && !holeNearby)
                {
                }
                else if (card.subCategory == CARD_SELECT_NEAR_PLAYER && !playerNearby)
                {
                }
                else if (card.subCategory == CARD_SELECT_TUNNEL && holeHere)
                {
                }
                else if (card.subCategory == CARD_SELECT_TUNNEL && playerHere)
                {
                }
                else if (card.subCategory == CARD_SELECT_TUNNEL && holeNearby && verify(enemyHere))
                {
                    if (!enemyHere.invincible && poweredUp[cp])
                    {
                        access[a][0] = g;
                        access[a][1] = h;
                        access[a][2] = 1;
                        a++;
                    }
                }
                else if (card.subCategory == CARD_SELECT_TUNNEL && !holeNearby)
                {
                }
                else if (card.subCategory == CARD_SELECT_ENEMY && !verify(enemyHere))
                {
                }
                else if (card.subCategory == CARD_SELECT_HOLE && !holeHere)
                {
                }
                else if (card.subCategory == CARD_SELECT_TREASURE && !treasureHere && !antiHere)
                {
                }
                else if (card.subCategory == CARD_SELECT_EGG && !eggHere)
                {
                }
                else if (card.subCategory == CARD_SELECT_PLAYER && !playerHere)
                {
                }
                else
                {
                    access[a][0] = g;
                    access[a][1] = h;
                    access[a][2] = 0;
                    a++;
                }
            }
        }
    }
}

if (subState == 3)
{
    subState = 4;
    
    if (is_array(access))
    {
        for (var i = 0; i <= (array_length(access) - 1); i++)
        {
            var drawX = (access[i][0] * DELTA_X) + LEFT_X;
            var drawY = (access[i][1] * DELTA_Y) + TOP_Y;
            
            if (card.category == CARD_MOVEMENT)
            {
                if (access[i][2] == 1)
                    instance_create(drawX, drawY, o20_AttackAccess);
                else if (access[i][2] == 3)
                    instance_create(drawX, drawY, o20_AttackAccess);
                else
                    instance_create(drawX, drawY, o20_MoveAccess);
            }
            else if (card.category == CARD_ATTACK)
            {
                instance_create(drawX, drawY, o20_AttackAccess);
            }
            else if (card.category == CARD_SPECIAL)
            {
                instance_create(drawX, drawY, o20_SpecialAccess);
            }
            else if (card.category == CARD_SPECIAL_MOVEMENT)
            {
                if (access[i][2] == 1)
                    instance_create(drawX, drawY, o20_AttackAccess);
                else
                    instance_create(drawX, drawY, o20_MoveAccess);
            }
            else if (card.category == CARD_SPECIAL_ATTACK)
            {
                instance_create(drawX, drawY, o20_AttackAccess);
            }
        }
    }
}

if (subState == 6)
{
    if (pressLeft || pressRight || pressUp || pressDown)
    {
        mute(soundSelectA);
        mute(soundInactive);
        mute(soundChainWarn);
        scrSfx(soundNaviB, 20);
    }
    
    if (pressLeft)
        bSelectorX--;
    
    if (pressRight)
        bSelectorX++;
    
    if (pressUp)
        bSelectorY--;
    
    if (pressDown)
        bSelectorY++;
    
    if (bSelectorX < 0)
        bSelectorX = 5;
    
    if (bSelectorX > 5)
        bSelectorX = 0;
    
    if (bSelectorY < 0)
        bSelectorY = 4;
    
    if (bSelectorY > 4)
        bSelectorY = 0;
    
    targetOnWall = scr20_GetBoardCount(PIECE_WALL, bSelectorX, bSelectorY);
    
    if (pressLeft || pressRight || pressUp || pressDown)
    {
        subState = 4;
    }
    else
    {
        if ((fire1pressed && useNumber == 1) || (fire2pressed && validSelect))
        {
            with (o20_MoveAccess)
                instance_destroy();
            
            with (o20_AttackAccess)
                instance_destroy();
            
            with (o20_SpecialAccess)
                instance_destroy();
            
            with (o20_MoveEffect)
                instance_destroy();
            
            with (o20_AttackEffect)
                instance_destroy();
            
            with (o20_SpecialEffect)
                instance_destroy();
            
            with (o20_PushEffect)
                instance_destroy();
            
            with (o20_PushStompEffect)
                instance_destroy();
            
            with (o20_EnemyShard)
                instance_destroy();
            
            with (o20_Enemy)
                scrFlickerInit(id);
            
            with (o20_Treasure)
                scrFlickerInit(id);
            
            with (o20_AntiTreasure)
                scrFlickerInit(id);
            
            with (o20_Hunter)
                scrFlickerInit(id);
        }
        
        if (fire2pressed)
        {
            if (validSelect)
            {
                futureState = STATE_CARD_EXECUTE;
                exit;
            }
            else
            {
                scrSfx(soundInactive, 35);
            }
        }
        
        if (fire1pressed && useNumber == 1)
        {
            mute(soundSelectA);
            scrSfx(soundDeselect, 40);
            futureState = STATE_CARD_SELECT;
            exit;
        }
    }
}

if (subState == 4)
{
    subState = 5;
    effect = false;
    e = 0;
    blast = false;
    b = 0;
    validSelect = false;
    
    for (var i = 0; i <= (array_length(access) - 1); i++)
    {
        if (access[i][0] == bSelectorX && access[i][1] == bSelectorY)
            validSelect = true;
    }
    
    if (validSelect)
    {
        if (card.category == CARD_SPECIAL || card.category == CARD_SPECIAL_MOVEMENT || card.category == CARD_SPECIAL_ATTACK)
        {
            if (card.name == "COLLECT" || card.name == "ERUPT" || card.name == "DEVOLVE")
            {
                var g = bSelectorX - 1;
                
                while (g <= (bSelectorX + 1))
                {
                    var h = bSelectorY - 1;
                    
                    while (h <= (bSelectorY + 1))
                    {
                        if (scr20_OnBoard(g, h))
                        {
                            effect[e][0] = g;
                            effect[e][1] = h;
                            effect[e][2] = false;
                            e++;
                        }
                        
                        h++;
                    }
                    
                    g++;
                }
            }
            else if (card.name == "BOMBARD")
            {
                for (var g = 0; g <= 5; g++)
                {
                    for (var h = 0; h <= 4; h++)
                    {
                        if (scr20_GetBoardCount(PIECE_WALL, g, h))
                        {
                            effect[e][0] = g;
                            effect[e][1] = h;
                            effect[e][2] = false;
                            e++;
                        }
                    }
                }
            }
            else if (card.name == "RADIATE")
            {
                var g = playerX[cp] - 1;
                
                while (g <= (playerX[cp] + 1))
                {
                    var h = playerY[cp] - 1;
                    
                    while (h <= (playerY[cp] + 1))
                    {
                        if (scr20_OnBoard(g, h) && (g != playerX[cp] || h != playerY[cp]))
                        {
                            effect[e][0] = g;
                            effect[e][1] = h;
                            effect[e][2] = false;
                            e++;
                        }
                        
                        h++;
                    }
                    
                    g++;
                }
            }
            else if (card.name == "TRANSPORT" || card.name == "TUNNEL")
            {
                effect[e][0] = bSelectorX;
                effect[e][1] = bSelectorY;
                effect[e][2] = false;
                
                if (scr20_GetBoardCount(PIECE_ENEMY, bSelectorX, bSelectorY))
                    effect[e][2] = 1;
                
                e++;
            }
            else
            {
                effect[e][0] = bSelectorX;
                effect[e][1] = bSelectorY;
                effect[e][2] = false;
                e++;
            }
        }
        
        if (card.category == CARD_MOVEMENT || card.category == CARD_ATTACK)
        {
            if (card.subCategory == CARD_DISCRETE || card.category == CARD_SPECIAL_ATTACK)
            {
                effect[e][0] = bSelectorX;
                effect[e][1] = bSelectorY;
                
                if (scr20_GetBoardID(PIECE_ENEMY, bSelectorX, bSelectorY))
                    effect[e][2] = 1;
                else
                    effect[e][2] = 0;
                
                e++;
            }
            
            if (card.subCategory == CARD_CONTINUOUS)
            {
                var tmpX = bSelectorX;
                var tmpY = bSelectorY;
                var foundWall = targetOnWall;
                var pushingAnEnemy = false;
                
                do
                {
                    if (card.category == CARD_MOVEMENT)
                    {
                        var moveAttack = false;
                        var pushStomp = false;
                        
                        for (var i = 0; i < array_length(access); i++)
                        {
                            if (access[i][0] == tmpX && access[i][1] == tmpY)
                            {
                                if (access[i][2] == 1)
                                    moveAttack = true;
                                
                                if (access[i][2] == 2)
                                    pushingAnEnemy = true;
                                
                                if (access[i][2] == 3)
                                    pushStomp = true;
                            }
                        }
                        
                        effect[e][0] = tmpX;
                        effect[e][1] = tmpY;
                        
                        if (moveAttack)
                            effect[e][2] = 1;
                        else if (pushStomp)
                            effect[e][2] = 3;
                        else
                            effect[e][2] = 0;
                        
                        if (tmpX == bSelectorX && tmpY == bSelectorY && pushingAnEnemy)
                            effect[e][2] = 2;
                        
                        e++;
                    }
                    
                    if (card.category == CARD_ATTACK)
                    {
                        var tmpOnWall = scr20_GetBoardID(PIECE_WALL, tmpX, tmpY);
                        
                        if (tmpOnWall)
                            foundWall = true;
                        
                        if (!onWall || !foundWall || tmpOnWall || aiming[cp])
                        {
                            effect[e][0] = tmpX;
                            effect[e][1] = tmpY;
                            effect[e][2] = false;
                            e++;
                        }
                    }
                    
                    if (tmpX < playerX[cp])
                        tmpX++;
                    
                    if (tmpX > playerX[cp])
                        tmpX--;
                    
                    if (tmpY < playerY[cp])
                        tmpY++;
                    
                    if (tmpY > playerY[cp])
                        tmpY--;
                }
                until (tmpX == playerX[cp] && tmpY == playerY[cp]);
            }
        }
        
        if (card.category == CARD_ATTACK || card.category == CARD_SPECIAL_ATTACK)
        {
            if (is_array(effect))
            {
                for (var i = 0; i <= (array_length(effect) - 1); i++)
                {
                    var tmpX = effect[i][0];
                    var tmpY = effect[i][1];
                    var treasureHere = scr20_GetBoardID(PIECE_TREASURE, tmpX, tmpY);
                    var enemyHere = scr20_GetBoardID(PIECE_ENEMY, tmpX, tmpY);
                    var eggHere = false;
                    
                    if (verify(enemyHere))
                    {
                        if (enemyHere.level == ENEMY_EGG)
                            eggHere = true;
                    }
                    
                    if (verify(treasureHere) || (verify(enemyHere) && superShot[cp] && !enemyHere.invincible) || (eggHere && card.name == "BURST"))
                    {
                        var eOnWall = scr20_GetBoardCount(PIECE_WALL, tmpX, tmpY);
                        var g = tmpX - 1;
                        
                        while (g <= (tmpX + 1))
                        {
                            var h = tmpY - 1;
                            
                            while (h <= (tmpY + 1))
                            {
                                if (scr20_OnBoard(g, h) && scr20_GetBoardCount(PIECE_WALL, g, h) == eOnWall && (g != tmpX || h != tmpY))
                                {
                                    blast[b][0] = g;
                                    blast[b][1] = h;
                                    b++;
                                }
                                
                                h++;
                            }
                            
                            g++;
                        }
                    }
                }
                
                if (is_array(blast))
                {
                    scrSfx(soundChainWarn, 35);
                    
                    for (var i = 0; i <= (array_length(blast) - 1); i++)
                    {
                        var tmpX = blast[i][0];
                        var tmpY = blast[i][1];
                        var treasureHere = scr20_GetBoardID(PIECE_TREASURE, tmpX, tmpY);
                        var enemyHere = scr20_GetBoardID(PIECE_ENEMY, tmpX, tmpY);
                        
                        if (superShot[cp] && !verify(treasureHere) && verify(enemyHere) && !enemyHere.invincible)
                            treasureHere = scr20_GetBoardID(PIECE_ENEMY, tmpX, tmpY);
                        
                        if (verify(treasureHere))
                        {
                            var eOnWall = scr20_GetBoardCount(PIECE_WALL, tmpX, tmpY);
                            var g = tmpX - 1;
                            
                            while (g <= (tmpX + 1))
                            {
                                var h = tmpY - 1;
                                
                                while (h <= (tmpY + 1))
                                {
                                    if (scr20_OnBoard(g, h) && scr20_GetBoardCount(PIECE_WALL, g, h) == eOnWall && (g != tmpX || h != tmpY))
                                    {
                                        var redundant = false;
                                        
                                        for (var k = 0; k <= (array_length(blast) - 1); k++)
                                        {
                                            if (blast[k][0] == g && blast[k][1] == h)
                                                redundant = true;
                                        }
                                        
                                        if (!redundant)
                                        {
                                            blast[b][0] = g;
                                            blast[b][1] = h;
                                            b++;
                                        }
                                    }
                                    
                                    h++;
                                }
                                
                                g++;
                            }
                        }
                    }
                }
            }
        }
    }
}

if (subState == 5)
{
    subState = 6;
    
    with (o20_MoveEffect)
        instance_destroy();
    
    with (o20_AttackEffect)
        instance_destroy();
    
    with (o20_SpecialEffect)
        instance_destroy();
    
    with (o20_PushEffect)
        instance_destroy();
    
    with (o20_PushStompEffect)
        instance_destroy();
    
    with (o20_EnemyShard)
        instance_destroy();
    
    with (o20_Enemy)
        scrFlickerInit(id);
    
    with (o20_Treasure)
        scrFlickerInit(id);
    
    with (o20_AntiTreasure)
        scrFlickerInit(id);
    
    with (o20_Hunter)
        scrFlickerInit(id);
    
    if (is_array(effect))
    {
        for (var i = 0; i <= (array_length(effect) - 1); i++)
        {
            if (scr20_OnBoard(effect[i][0], effect[i][1]))
            {
                var boardX = effect[i][0];
                var boardY = effect[i][1];
                var drawX = (boardX * DELTA_X) + LEFT_X;
                var drawY = (boardY * DELTA_Y) + TOP_Y;
                var enemyHere = scr20_GetBoardID(PIECE_ENEMY, boardX, boardY);
                var treasureHere = scr20_GetBoardID(PIECE_TREASURE, boardX, boardY);
                var antiHere = scr20_GetBoardID(PIECE_ANTI_TREASURE, boardX, boardY);
                var playerHere = scr20_GetBoardID(PIECE_PLAYER, boardX, boardY);
                
                if (card.category == CARD_MOVEMENT)
                {
                    var moveAttack;
                    
                    if (effect[i][2] == 1)
                        moveAttack = true;
                    else
                        moveAttack = false;
                    
                    var pushing;
                    
                    if (effect[i][2] == 2)
                        pushing = true;
                    else
                        pushing = false;
                    
                    var pushStomp;
                    
                    if (effect[i][2] == 3)
                        pushStomp = true;
                    else
                        pushStomp = false;
                    
                    var highlight;
                    
                    if (moveAttack)
                        instance_create(drawX, drawY, o20_AttackEffect);
                    else if (pushStomp)
                        highlight = instance_create(drawX, drawY, o20_PushStompEffect);
                    else
                        instance_create(drawX, drawY, o20_MoveEffect);
                    
                    if (pushing)
                    {
                        highlight = instance_create(drawX, drawY, o20_PushEffect);
                        
                        if (verify(highlight))
                        {
                            if (boardX > playerX[cp] && boardY == playerY[cp])
                            {
                                highlight.image_index = 0;
                                highlight.x += 32;
                            }
                            
                            if (boardX == playerX[cp] && boardY > playerY[cp])
                            {
                                highlight.image_index = 1;
                                highlight.y += 32;
                            }
                            
                            if (boardX < playerX[cp] && boardY == playerY[cp])
                            {
                                highlight.image_index = 2;
                                highlight.x -= 32;
                            }
                            
                            if (boardX == playerX[cp] && boardY < playerY[cp])
                            {
                                highlight.image_index = 3;
                                highlight.y -= 32;
                            }
                            
                            if (boardX > playerX[cp] && boardY < playerY[cp])
                            {
                                highlight.image_index = 4;
                                highlight.x += 32;
                                highlight.y -= 32;
                            }
                            
                            if (boardX > playerX[cp] && boardY > playerY[cp])
                            {
                                highlight.image_index = 5;
                                highlight.x += 32;
                                highlight.y += 32;
                            }
                            
                            if (boardX < playerX[cp] && boardY > playerY[cp])
                            {
                                highlight.image_index = 6;
                                highlight.x -= 32;
                                highlight.y += 32;
                            }
                            
                            if (boardX < playerX[cp] && boardY < playerY[cp])
                            {
                                highlight.image_index = 7;
                                highlight.x -= 32;
                                highlight.y -= 32;
                            }
                        }
                    }
                    
                    if (pushStomp)
                    {
                        if (verify(highlight))
                        {
                            if (boardX > playerX[cp] && boardY == playerY[cp])
                                highlight.image_index = 0;
                            
                            if (boardX == playerX[cp] && boardY > playerY[cp])
                                highlight.image_index = 1;
                            
                            if (boardX < playerX[cp] && boardY == playerY[cp])
                                highlight.image_index = 2;
                            
                            if (boardX == playerX[cp] && boardY < playerY[cp])
                                highlight.image_index = 3;
                            
                            if (boardX > playerX[cp] && boardY < playerY[cp])
                                highlight.image_index = 4;
                            
                            if (boardX > playerX[cp] && boardY > playerY[cp])
                                highlight.image_index = 5;
                            
                            if (boardX < playerX[cp] && boardY > playerY[cp])
                                highlight.image_index = 6;
                            
                            if (boardX < playerX[cp] && boardY < playerY[cp])
                                highlight.image_index = 7;
                        }
                    }
                    
                    with (enemyHere)
                    {
                        if (moveAttack)
                            isFlickering = true;
                    }
                    
                    with (treasureHere)
                        isFlickering = true;
                    
                    with (antiHere)
                        isFlickering = true;
                }
                
                if (card.category == CARD_ATTACK || card.category == CARD_SPECIAL_ATTACK)
                {
                    instance_create(drawX, drawY, o20_AttackEffect);
                    
                    with (enemyHere)
                        isFlickering = true;
                    
                    with (treasureHere)
                        isFlickering = true;
                    
                    with (playerHere)
                        isFlickering = true;
                    
                    with (antiHere)
                        isFlickering = true;
                }
                
                if (card.category == CARD_SPECIAL || card.category == CARD_SPECIAL_MOVEMENT)
                {
                    if (card.category == CARD_SPECIAL)
                        instance_create(drawX, drawY, o20_SpecialEffect);
                    
                    if (card.category == CARD_SPECIAL_MOVEMENT)
                    {
                        if (effect[i][2] == 1)
                        {
                            with (enemyHere)
                                isFlickering = true;
                            
                            instance_create(drawX, drawY, o20_AttackEffect);
                        }
                        else
                        {
                            instance_create(drawX, drawY, o20_MoveEffect);
                        }
                    }
                    
                    if (card.category == CARD_SPECIAL_ATTACK)
                        instance_create(drawX, drawY, o20_AttackEffect);
                    
                    if (card.subCategory == CARD_SELECT_TREASURE)
                    {
                        with (treasureHere)
                            isFlickering = true;
                        
                        with (antiHere)
                            isFlickering = true;
                    }
                    
                    if (card.subCategory == CARD_SELECT_PLAYER)
                    {
                        with (playerHere)
                            isFlickering = true;
                    }
                }
            }
        }
    }
    
    if (is_array(blast))
    {
        for (var i = 0; i <= (array_length(blast) - 1); i++)
        {
            var drawX = (blast[i][0] * DELTA_X) + LEFT_X;
            var drawY = (blast[i][1] * DELTA_Y) + TOP_Y;
            var enemyHere = scr20_GetBoardID(PIECE_ENEMY, blast[i][0], blast[i][1]);
            var treasureHere = scr20_GetBoardID(PIECE_TREASURE, blast[i][0], blast[i][1]);
            var antiHere = scr20_GetBoardID(PIECE_ANTI_TREASURE, blast[i][0], blast[i][1]);
            var playerHere = scr20_GetBoardID(PIECE_PLAYER, blast[i][0], blast[i][1]);
            
            if (card.category == CARD_ATTACK || card.category == CARD_SPECIAL_ATTACK)
            {
                var highlight = instance_create(drawX, drawY, o20_AttackEffect);
                
                with (highlight)
                    image_index = 4;
                
                with (enemyHere)
                    isFlickering = true;
                
                with (treasureHere)
                    isFlickering = true;
                
                with (antiHere)
                    isFlickering = true;
                
                with (playerHere)
                    isFlickering = true;
            }
        }
    }
    
    var pushedIntoTreasure = false;
    
    with (o20_Treasure)
    {
        if (instance_position(x + 16, y + 16, o20_PushEffect))
        {
            isFlickering = true;
            pushedIntoTreasure = true;
        }
    }
    
    with (o20_AntiTreasure)
    {
        if (instance_position(x + 16, y + 16, o20_PushEffect))
        {
            isFlickering = true;
            pushedIntoTreasure = true;
        }
    }
    
    if (pushedIntoTreasure)
    {
        with (o20_Enemy)
        {
            if (instance_position(x + 16, y + 16, o20_MoveEffect))
                isFlickering = true;
        }
    }
    
    var pushedIntoHole = false;
    
    with (o20_Hole)
    {
        if (instance_position(x + 16, y + 16, o20_PushEffect))
            pushedIntoHole = true;
    }
    
    if (pushedIntoHole)
    {
        with (o20_Enemy)
        {
            if (instance_position(x + 16, y + 16, o20_MoveEffect) && !flying)
                isFlickering = true;
        }
    }
    
    var pushedIntoSpray = false;
    
    with (o20_Spray)
    {
        if (instance_position(x + 16, y + 16, o20_PushEffect))
            pushedIntoSpray = true;
    }
    
    if (pushedIntoSpray)
    {
        with (o20_Enemy)
        {
            if (instance_position(x + 16, y + 16, o20_MoveEffect) && !flying)
                isFlickering = true;
        }
    }
    
    var pushStomped = -4;
    
    with (o20_PushStompEffect)
    {
        if (image_index == 0)
        {
            xAdjust = -32;
            yAdjust = 0;
        }
        
        if (image_index == 1)
        {
            xAdjust = 0;
            yAdjust = -32;
        }
        
        if (image_index == 2)
        {
            xAdjust = 32;
            yAdjust = 0;
        }
        
        if (image_index == 3)
        {
            xAdjust = 0;
            yAdjust = 32;
        }
        
        if (image_index == 4)
        {
            xAdjust = -32;
            yAdjust = 32;
        }
        
        if (image_index == 5)
        {
            xAdjust = -32;
            yAdjust = -32;
        }
        
        if (image_index == 6)
        {
            xAdjust = 32;
            yAdjust = -32;
        }
        
        if (image_index == 7)
        {
            xAdjust = 32;
            yAdjust = 32;
        }
        
        pushStomped = instance_position(x + 16 + xAdjust, y + 16 + yAdjust, o20_Enemy);
    }
    
    with (pushStomped)
        isFlickering = true;
}
