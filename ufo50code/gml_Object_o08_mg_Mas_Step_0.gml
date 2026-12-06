if (state == MGSTATE_INACTIVE)
{
    var _canInit = false;
    
    with (o08_Mas)
    {
        if (state != GAMESTATE_INTRO && state != GAMESTATE_BLACK_BUFFER && state != GAMESTATE_ENDING_1 && state != GAMESTATE_ENDING_2 && state != GAMESTATE_RESULTS)
            _canInit = true;
    }
    
    if (_canInit)
    {
        scrGetInput(1);
        
        if (fire2)
        {
            if (mgButtonHoldCount++ >= mgButtonHoldCountMax)
            {
                with (o08_Mas)
                {
                    scrSfx(soundHudMgInit, 80);
                    displayOn = false;
                }
                
                state = MGSTATE_SELECT_GAME;
            }
        }
        else
        {
            mgButtonHoldCount = 0;
        }
    }
    else
    {
        mgButtonHoldCount = 0;
    }
}

if (state == MGSTATE_SELECT_GAME)
{
    scrGetInput(1);
    
    if (!global.attractMode)
    {
        if (pressLeft)
            game = scrWrap(game - 1, 51);
        else if (pressRight)
            game = scrWrap(game + 1, 51);
    }
    
    if (fire2pressed)
    {
        if (game == 50)
            exit;
        
        state = MGSTATE_IN_GAME;
        scrInputClear();
        event_user(0);
    }
}
else if (state == MGSTATE_IN_GAME)
{
    if (scoreTimer > 0)
    {
        scoreTimer -= 1;
    }
    else
    {
        if (scoreType == SCORE_BY_TIME)
            event_user(2);
        
        scoreTimer = scoreTimerMax;
    }
    
    if (timer > 0)
    {
        timer -= 1;
    }
    else if (timer == 0)
    {
        levelCount += 1;
        
        if (levelCount == levelCountMax)
        {
            level += 1;
            levelCount = 0;
        }
        
        if (scoreType == SCORE_DECREMENT)
            currScore = max(0, currScore - 1);
        
        if (gameOverOnTimer)
        {
            timeRanOut = true;
            event_user(1);
        }
        else if (scoreType == SCORE_DECREMENT && !instance_exists(o08_mgEnemy))
        {
            event_user(1);
        }
        else
        {
            timer = timerMax;
            event_user(3);
        }
    }
}
else if (state == MGSTATE_GAME_OVER)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        with (o08_mgPlayer)
            instance_destroy();
        
        with (o08_mgPlayerShot)
            instance_destroy();
        
        with (o08_mgEnemy)
            instance_destroy();
        
        with (o08_mgSpawner)
            instance_destroy();
        
        with (o08_mgScene)
            instance_destroy();
        
        state = MGSTATE_SELECT_GAME;
    }
}
