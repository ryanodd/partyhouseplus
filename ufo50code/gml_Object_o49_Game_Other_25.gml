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
    if (verify(o49_Racer) && o49_Racer.crashTimer > 0)
        o49_Racer.crashTimer = 2000;
    
    if (bluePercent >= INSTANT_WIN_THRESHOLD_1P)
    {
        global.crashToTerminal = 1;
        scrClearCheats();
        scrExitToLibrary();
    }
    
    if (stateTimer++ >= 30 && fire2pressed)
    {
        if (verify(o49_Racer) && o49_Racer.crashTimer > 0)
            futureState = STATE_LEVEL_GEN;
        else if (matchTimer <= 0)
            futureState = STATE_LEVEL_GEN;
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
        if (abs(bluePercent - paintGoal) <= 20)
            closeGame = true;
        else
            closeGame = false;
    }
    else if (numPlayers == 2)
    {
        if (abs(bluePercent - redPercent) <= 20)
            closeGame = true;
        else
            closeGame = false;
    }
    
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
        else if (stateTimer >= paintGoal)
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
        if (matchResult == 1)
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
