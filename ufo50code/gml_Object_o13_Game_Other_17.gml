if (subState == 0)
{
    if (numPlayers == 1)
    {
        if (winner == 1)
            scrBGM(bgm13_stingWin, false);
        else
            scrBGM(bgm13_stingLose, false);
    }
    
    subState++;
    player = 1;
    
    if (currLevel.horse != false && winner == 1 && numPlayers == 1)
    {
        with (o13_Officer)
            depth = 5000;
        
        with (o13_GatlingGun)
            depth = 5000;
        
        with (o13_Cow)
            depth = 5000;
        
        blackScreen = true;
    }
    
    messageTimer = 0;
    messageContent = "";
}

if (subState == 1)
{
    stateTimer++;
    
    with (o13__Character)
    {
        disableMovement = true;
        onWatch = false;
        active = false;
    }
    
    if (endCondition == END_TIME_OUT)
    {
        if (stateTimer < 47)
            instance_create(camera_get_view_x(view_get_camera(0)) + 384, 0, o13_Town);
        
        stateTimer = 47;
        trainSpeed = max(0, trainSpeed - 0.0687);
        
        with (o13_WheelsLeft)
            image_speed = max(0, image_speed - 0.0041);
        
        with (o13_WheelsRight)
            image_speed = max(0, image_speed - 0.0041);
        
        if (trainSpeed <= 0)
        {
            stateTimer = 48;
            
            with (o13_WheelsLeft)
                image_speed = 0;
            
            with (o13_WheelsRight)
                image_speed = 0;
        }
    }
    
    if (stateTimer >= 48)
    {
        if (global.attractMode)
        {
            scrExitToTitleScreen();
            exit;
        }
        
        timer = 0;
        subState++;
        selY = 0;
        player = 1;
        newRecord = false;
        newStar = false;
        newLevel = false;
        angelAward = false;
        devilAward = false;
        
        if (numPlayers == 1 && winner == 1)
        {
            var finalTime = floor(matchTimer / 60);
            
            if (finalTime < bestTimes[lvl])
            {
                bestTimes[lvl] = finalTime;
                newRecord = true;
            }
            
            if (!levelsStarred[lvl] && finalTime <= currLevel.starGoal)
            {
                levelsStarred[lvl] = true;
                newStar = true;
            }
            
            if (!levelsAngel[lvl] && totalOfficers == instance_number(o13_Officer))
            {
                levelsAngel[lvl] = true;
                angelAward = true;
            }
            
            if (!levelsDevil[lvl] && instance_number(o13_Officer) == 0)
            {
                levelsDevil[lvl] = true;
                devilAward = true;
            }
            
            if (lvl == highestLevel)
            {
                if (lvl == GARDEN_GOAL)
                    scrWin(global.GARDEN_WIN);
                
                newLevel = true;
                lvl++;
                
                if (lvl > highestLevel)
                    highestLevel = lvl;
            }
            
            if (newLevel || newRecord || newStar || angelAward || devilAward)
                scrSaveGame(0);
            
            if (lvl > NUM_LEVELS)
                scrWin(global.GOLD_WIN);
            
            if (highestLevel > NUM_LEVELS)
            {
                var numStars = 0;
                
                for (var i = 1; i <= NUM_LEVELS; i++)
                {
                    numStars += levelsStarred[i];
                    numStars += levelsAngel[i];
                    numStars += levelsDevil[i];
                }
                
                if (numStars >= CHERRY_GOAL)
                    scrWin(global.CHERRY_WIN);
            }
        }
        
        if (numPlayers == 2 && (winner == 1 || winner == 2))
        {
            scrBGM(bgm13_stingWin, false);
            
            if (!switchSides)
                wins[winner]++;
            else if (winner == 1)
                wins[2]++;
            else if (winner == 2)
                wins[1]++;
        }
    }
}

if (subState == 2)
{
    if (!newRecord && !newLevel && !newStar && !angelAward && !devilAward)
    {
        if (pressUp || pressDown)
        {
            scrSfx(soundNaviB, 30);
            selY = !selY;
        }
        
        if (fire2pressed)
        {
            if (selY == 0)
            {
                scrSfx(soundSelect, 30);
                subState = 5;
                scrTransition(-1, 24, 0, -100, false);
                exit;
            }
            else if (selY == 1)
            {
                scrSfx(soundFadeOut, 30);
                scrTransition(7, 32, 0, -1, false);
                subState = 3;
            }
        }
    }
    else if (fire2pressed)
    {
        scrTransition(-1, 30, 0, -100, false);
        subState = 4;
    }
}

if (subState == 3)
{
    if (scrTransitionDone())
    {
        scrTransition(-1, 30, 0, -100, false);
        subState = 4;
    }
}

if (subState == 4)
{
    if (scrTransitionDone())
    {
        blackScreen = false;
        
        if (numPlayers == 1)
        {
            if (lvl >= NUM_LEVELS && winner == 1 && selY == 1 && !newLevel && !newStar && !newRecord && !angelAward && !devilAward)
            {
                futureState = STATE_ENDING;
            }
            else if (newLevel && lvl == (CLIMAX_LEVEL + 1))
            {
                futureState = STATE_CLIMAX;
                selX = highestLevel - 1;
                newLevel = false;
                newRecord = false;
                newStar = false;
                angelAward = false;
                devilAward = false;
            }
            else
            {
                futureState = STATE_LEVEL_SELECT;
            }
            
            blackScreen = false;
            scr13_ClearLevel();
            exit;
        }
        
        if (numPlayers == 2)
        {
            switchSides = !switchSides;
            blackScreen = false;
            futureState = STATE_LEVEL_GEN;
            scr13_ClearLevel();
        }
    }
}

if (subState == 5)
{
    if (scrTransitionDone())
    {
        blackScreen = false;
        futureState = STATE_LEVEL_GEN;
        scr13_ClearLevel();
    }
}
