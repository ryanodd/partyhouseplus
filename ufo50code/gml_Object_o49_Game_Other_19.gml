if (subState == 0)
{
    subState = 1;
    soundList = false;
    soundTimes = false;
    soundIndex = 0;
    BOARD_WIDTH = floor(360 / TILE_DIM) + 1;
    event_user(13);
    
    if (!foundScene)
    {
        scrTransition(-1, 4, 0, -100, true);
        futureState = STATE_LEVEL_GEN;
        
        if (scene == 5 && subScene == 2)
            futureState = STATE_GAME_COMPLETE;
        
        exit;
    }
    
    set_view(384 * (subScene + 1), 216 * scene);
    
    if (transIn)
        scrTransition(transIn, 32, 0, -100, true);
}

if (subState == 1)
{
    stateTimer++;
    var leftX = 384 * (subScene + 1);
    var topY = 216 * scene;
    
    if (is_array(soundList))
    {
        for (var i = 0; i < array_length(soundList); i++)
        {
            if (soundTimes[i] == stateTimer && soundList[i] != -1)
            {
                scrSfx(soundList[i], 70);
                
                if (soundList[i] == soundAngry)
                {
                    with (o49_Racer)
                    {
                        if (myColor == BLUE)
                            scrFX(s49_Angry, 0.01, round(x / 12) * 12, round((y - 24) / 12) * 12);
                    }
                }
            }
        }
    }
    
    if (stateTimer >= timeLength)
    {
        if ((scene == 0 && subScene == 2) || (scene == 1 && subScene == 0) || (scene == 2 && subScene == 1) || (scene == 3 && subScene == 1) || (scene == 4 && subScene == 0))
            muteBGM();
        
        stateTimer = 0;
        subState++;
        subScene++;
        scr49_ClearObjects();
        
        if (transOut)
            scrTransition(transOut, 32, 0, -100, false);
    }
    
    if (fire2pressed && scene != 5)
    {
        muteBGM();
        scr49_ClearObjects();
        scrTransition(-1, 4, 0, -100, true);
        futureState = STATE_LEVEL_GEN;
        exit;
    }
    
    if (scene == 0 && subScene == 0)
    {
        if (stateTimer == soundTimes[1])
        {
            with (o49_Racer)
                SPEED_DEFAULT = 3;
        }
    }
    
    if (scene == 5 && subScene == 0)
    {
        if (stateTimer == soundTimes[1])
        {
            var bot = instance_create(leftX + 168 + 12, topY + 72 + 12, o49___Bot);
            
            with (bot)
            {
                puppetMode = true;
                willPaint = false;
                stopMovement = false;
                sprite_index = s49_Medal;
                
                if (o49_Game.totalScore >= o49_Game.CHERRY_GOAL)
                    sprite_index = s49_MedalCherry;
            }
        }
        
        if (stateTimer == soundTimes[2])
        {
            with (o49_Racer)
            {
                if (myColor == BLUE)
                    SPEED_DEFAULT = 3;
            }
            
            with (o49___Bot)
            {
                for (var i = 0; i < 360; i += 45)
                {
                    var fx = scrFX(sFX_StarRotate, 0.2, x, y);
                    
                    with (fx)
                    {
                        direction = i;
                        speed = 0.5;
                    }
                }
                
                scrFFrame(12);
                SPEED_DEFAULT = 3;
                cmdIndex = 0;
                var n = 0;
                
                repeat (4)
                {
                    cmdList[n] = RIGHT;
                    n++;
                }
                
                repeat (2)
                {
                    cmdList[n] = DOWN;
                    n++;
                }
                
                repeat (7)
                {
                    cmdList[n] = LEFT;
                    n++;
                }
                
                repeat (1)
                {
                    cmdList[n] = UP;
                    n++;
                }
            }
        }
        
        if (stateTimer == 528)
        {
            scrSfx(soundAngry, 71);
            
            with (o49_Racer)
            {
                if (myColor == RED)
                    scrFX(s49_Angry, 0.01, x, y - 24);
            }
        }
    }
}

if (subState == 2)
{
    if (scrTransitionDone())
    {
        depth = 0;
        set_view(0, 0);
        subState = 0;
    }
}
