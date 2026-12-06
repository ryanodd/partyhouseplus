if (global.attractMode)
{
    scrExitToTitleScreen();
    exit;
}

with (o49_Racer)
    stopMovement = true;

with (o49___Bot)
    stopMovement = true;

with (o49_Spawn)
    counter = -1;

with (o49_Projectile)
    instance_destroy();

with (o49_Spike)
    instance_destroy();

if (subState == 0)
{
    subState = 1;
    
    if (numPlayers == 1)
    {
        if (metaCounter >= 240)
        {
            matchResult = 1;
            redPercent = 0;
            bluePercent = paintGoal;
            matchString = scrStringManual("game_meta_message_49", 0);
        }
        else if (bluePercent >= INSTANT_WIN_THRESHOLD_1P)
        {
            matchResult = 1;
            matchString = scrStringExt("instant_win", "*", 32, 4);
        }
        else if (bluePercent >= paintGoal)
        {
            matchResult = 1;
            matchString = scrStringExt("you_win", "*", 32, 4);
        }
        else if (redPercent >= INSTANT_LOSS_THRESHOLD_1P)
        {
            matchResult = 2;
            matchString = scrStringExt("instant_loss", "*", 32, 4);
        }
        else
        {
            matchResult = 2;
            matchString = scrStringExt("you_lose", "*", 32, 4);
        }
    }
    else if (numPlayers == 2)
    {
        if (bluePercent > redPercent)
        {
            matchResult = 21;
            
            if (bluePercent >= INSTANT_WIN_THRESHOLD_2P)
                matchString = scrStringExt("blue_wins_instantly", "*", 32, 4);
            else
                matchString = scrStringExt("blue_wins", "*", 32, 4);
        }
        else if (redPercent > bluePercent)
        {
            matchResult = 22;
            
            if (redPercent >= INSTANT_WIN_THRESHOLD_2P)
                matchString = scrStringExt("red_wins_instantly", "*", 32, 4);
            else
                matchString = scrStringExt("red_wins", "*", 32, 4);
        }
        else
        {
            matchResult = 20;
            matchString = scrStringExt("draw", "*", 32, 4);
        }
    }
    
    with (o49_SwitchWallUp)
    {
        if (image_index == 4)
        {
            xPos = floor(x / TILE_DIM);
            yPos = floor(y / TILE_DIM);
            
            if (o49_Game.board[xPos][yPos] == o49_Game.SWITCH_WALL)
                o49_Game.board[xPos][yPos] = 0;
            else
                o49_Game.board[xPos][yPos] = abs(o49_Game.board[xPos][yPos]);
            
            var newSwitch = instance_create(x, y, o49_SwitchWallDown);
            
            with (newSwitch)
                image_speed /= 2;
            
            instance_destroy();
        }
    }
}

if (subState == 1)
{
    stillAnimating = false;
    
    with (o49_SwitchWallDown)
    {
        if (image_speed != 0)
            stillAnimating = true;
    }
    
    if (!stillAnimating)
    {
        stateTimer++;
        
        if (stateTimer >= 96)
        {
            subState++;
            stateTimer = 0;
        }
    }
}

if (subState == 2)
{
    if (numPlayers == 1)
        resultsPoint = paintGoal;
    else if (numPlayers == 2)
        resultsPoint = min(bluePercent, redPercent);
    
    if (numPlayers == 1)
    {
        if (abs(bluePercent - paintGoal) <= 12)
            closeGame = true;
        else
            closeGame = false;
    }
    else if (numPlayers == 2)
    {
        if (abs(bluePercent - redPercent) <= 12)
            closeGame = true;
        else
            closeGame = false;
    }
    
    countSpeed = 0.5;
    
    if (numPlayers == 1 && redPercent >= INSTANT_LOSS_THRESHOLD_1P)
    {
        countSpeed = 1;
    }
    else if (closeGame)
    {
        if (stateTimer >= resultsPoint)
            countSpeed = 0.5;
        else if (stateTimer >= (0.6 * resultsPoint))
            countSpeed = lerp(0.5, 0.1, (stateTimer - (0.6 * resultsPoint)) / (0.4 * resultsPoint));
    }
    
    if (stateTimer == 0)
        scrSfxLoop(sfx_generate_loop01, 80);
    
    if (stateTimer < 100)
        stateTimer += countSpeed;
    
    if (numPlayers == 1)
    {
        if (bluePercent >= INSTANT_WIN_THRESHOLD_1P)
        {
            if (stateTimer >= bluePercent)
                subState = 3;
        }
        else if (redPercent >= INSTANT_LOSS_THRESHOLD_1P)
        {
            if (stateTimer > redPercent)
                subState = 3;
        }
        else if (stateTimer >= bluePercent)
        {
            subState = 3;
        }
    }
    else if (numPlayers == 2)
    {
        if (stateTimer > bluePercent && stateTimer > redPercent)
            subState = 3;
    }
}

if (subState == 3)
{
    mute(sfx_generate_loop01);
    
    if (matchResult == 2)
        scrSfx(soundLoseMatch, 50);
    else
        scrSfx(soundWinMatch, 50);
    
    subState = 4;
    flicker8 = true;
    timer = 0;
}

if (subState == 4)
{
    if (stateTimer < 100)
    {
        if (numPlayers == 1 && redPercent >= INSTANT_LOSS_THRESHOLD_1P)
            countSpeed = 1;
        else if (!closeGame)
            countSpeed = 0.5;
        else if (stateTimer >= resultsPoint)
            countSpeed = 0.5;
        else if (stateTimer >= (0.6 * resultsPoint))
            countSpeed = lerp(0.5, 0.1, (stateTimer - (0.6 * resultsPoint)) / (resultsPoint - (0.6 * resultsPoint)));
        else
            countSpeed = 0.5;
        
        stateTimer += countSpeed;
    }
    
    if (fire2pressed)
    {
        if (global.cheatID == 1)
        {
            futureState = STATE_LEVEL_SELECT;
        }
        else if (matchResult == 1)
        {
            totalScore += (bluePercent - paintGoal);
            levelScore[level] = bluePercent - paintGoal;
            
            if (level == 6 || level == 12 || level == 18 || level == 25 || level == 26)
            {
                if (level == 6)
                    scene = 1;
                
                if (level == 12)
                    scene = 2;
                
                if (level == 18)
                    scene = 3;
                
                if (level == 25)
                    scene = 4;
                
                if (level == 26)
                    scene = 5;
                
                subScene = 0;
                futureState = STATE_CUTSCENES_INTRO;
                level++;
                
                if (level > GARDEN_GOAL)
                    scrWin(global.GARDEN_WIN);
            }
            else
            {
                level++;
                futureState = STATE_LEVEL_GEN;
            }
        }
        else if (matchResult == 2)
        {
            numLives--;
            
            if (numLives <= 0)
                futureState = STATE_GAME_OVER;
            else
                futureState = STATE_LEVEL_GEN;
        }
        else if (matchResult == 21)
        {
            blueWins++;
            blueTotalPercent += bluePercent;
            futureState = STATE_LEVEL_GEN;
        }
        else if (matchResult == 22)
        {
            redWins++;
            redTotalPercent += redPercent;
            futureState = STATE_LEVEL_GEN;
        }
        else
        {
            blueTotalPercent += bluePercent;
            redTotalPercent += redPercent;
            futureState = STATE_LEVEL_GEN;
        }
    }
}
