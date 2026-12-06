if (subState == 0)
{
    scrTransition(15, 32, 0, -1, true);
    set_view(0, 0);
    campaignWinner = false;
    
    if (numPlayers == 1)
    {
        if (prevState == STATE_MODE_SELECT)
        {
            titleY = 0;
            metaMode = META_STORY;
            mode = MODE_WAR;
            subState = 1;
        }
        else if (prevState == STATE_ENDING)
        {
            titleY = 2;
            metaMode = META_STORY;
            mode = MODE_WAR;
            subState = 1;
        }
        else if (prevState == STATE_MATCH_OVER || prevState == STATE_WAR_OVER)
        {
            if (metaMode == META_STORY)
                subState = 5;
            
            if (metaMode == META_MATCH)
                subState = 7;
            
            if (metaMode == META_STREAK)
                subState = 1;
        }
    }
    else if (numPlayers == 2)
    {
        if (prevState == STATE_MODE_SELECT)
        {
            titleY = 0;
            metaMode = META_MATCH;
            mode = MODE_WAR;
            subState = 3;
        }
        else if (prevState == STATE_MATCH_OVER || prevState == STATE_WAR_OVER)
        {
            if (mode == MODE_WAR)
                titleY = 0;
            
            if (mode == MODE_SKIRMISH)
                titleY = 1;
            
            subState = 3;
        }
    }
}

if (subState == 1)
{
    if (pressUp || pressDown)
    {
        scrSfx(soundMenuNavi, 50);
        
        if (pressUp)
            titleY--;
        
        if (pressDown)
            titleY++;
        
        var limit;
        
        if (highestLevel > NUM_LEVELS)
            limit = 2;
        else
            limit = 1;
        
        if (titleY < 0)
            titleY = limit;
        else if (titleY > limit)
            titleY = 0;
    }
    else if (fire2pressed)
    {
        scrSfx(soundMenuSelect, 50);
        subState++;
        
        with (oTransition)
            instance_destroy();
        
        if (titleY < 2)
            scrTransition(12, 16, global.palette[29], -1, false);
        else
            scrTransition(15, 32, 0, -1, false);
    }
}

if (subState == 2)
{
    if (scrTransitionDone())
    {
        if (titleY == 0)
        {
            metaMode = META_STORY;
            mode = MODE_WAR;
            subState = 5;
            titleY = 0;
        }
        else if (titleY == 1)
        {
            metaMode = META_MATCH;
            subState = 3;
            titleY = 0;
        }
        else if (titleY == 2)
        {
            metaMode = META_STREAK;
            mode = MODE_WAR;
            
            if (currStreak == 0)
                futureState = STATE_MESSAGE;
            else
                futureState = STATE_WAR_SETUP;
            
            difficulty = DIFF_HARD;
            scr33_LoadLevel(-2);
            midStreak = true;
            scrSaveGame(0);
        }
    }
}

if (subState == 3)
{
    if (pressUp || pressDown)
    {
        scrSfx(soundMenuNavi, 50);
        
        if (pressUp)
            titleY--;
        
        if (pressDown)
            titleY++;
        
        if (titleY < 0)
            titleY = 1;
        else if (titleY > 1)
            titleY = 0;
    }
    else if (fire2pressed)
    {
        scrSfx(soundMenuSelect, 50);
        subState++;
        
        if (numPlayers == 1)
            scrTransition(12, 16, global.palette[30], -1, false);
        
        if (numPlayers == 2)
            scrTransition(15, 32, 0, -1, false);
    }
    else if (fire1pressed && numPlayers == 1)
    {
        scrSfx(soundMenuBack, 50);
        scrTransition(11, 16, global.palette[25], -1, false);
        subState = 3.5;
    }
}

if (subState == 4)
{
    if (scrTransitionDone())
    {
        if (titleY == 0)
        {
            if (numPlayers == 1)
            {
                subState = 7;
                titleY = 0;
                scr33_LoadLevel(-2);
                mode = MODE_WAR;
            }
            
            if (numPlayers == 2)
            {
                futureState = STATE_WAR_SETUP;
                scr33_LoadLevel(-2);
                mode = MODE_WAR;
            }
        }
        else if (titleY == 1)
        {
            if (numPlayers == 1)
            {
                subState = 7;
                titleY = 0;
                scr33_LoadLevel(-1);
                mode = MODE_SKIRMISH;
            }
            
            if (numPlayers == 2)
            {
                futureState = STATE_LEVEL_GEN;
                scr33_LoadLevel(-1);
                mode = MODE_SKIRMISH;
                room_goto(rm33_DiscLordsBattle);
            }
        }
    }
}

if (subState == 3.5)
{
    if (scrTransitionDone())
    {
        if (metaMode == META_STORY)
            titleY = 0;
        
        if (metaMode == META_MATCH)
            titleY = 1;
        
        if (metaMode == META_STREAK)
            titleY = 2;
        
        subState = 1;
    }
}

if (subState == 5)
{
    if (pressUp || pressDown)
    {
        var prevTitleY = titleY;
        
        if (pressUp)
            titleY--;
        
        if (pressDown)
            titleY++;
        
        if (titleY < 0)
            titleY = min(NUM_LEVELS - 1, highestLevel - 1);
        else if (titleY > min(NUM_LEVELS - 1, highestLevel - 1))
            titleY = 0;
        
        if (titleY != prevTitleY)
            scrSfx(soundMenuNavi, 50);
    }
    else if (fire2pressed)
    {
        scrSfx(soundMenuGameStart, 50);
        subState++;
        scrTransition(15, 32, 0, -1, false);
    }
    else if (fire1pressed)
    {
        scrSfx(soundMenuBack, 50);
        scrTransition(11, 16, global.palette[25], -1, false);
        subState = 5.5;
    }
}

if (subState == 6)
{
    if (scrTransitionDone())
    {
        lvl = titleY + 1;
        futureState = STATE_MESSAGE;
        scr33_LoadLevel(lvl);
    }
}

if (subState == 5.5)
{
    if (scrTransitionDone())
    {
        if (metaMode == META_STORY)
            titleY = 0;
        
        if (metaMode == META_MATCH)
            titleY = 1;
        
        if (metaMode == META_STREAK)
            titleY = 2;
        
        subState = 1;
    }
}

if (subState == 7)
{
    if (pressUp || pressDown)
    {
        scrSfx(soundMenuNavi, 50);
        
        if (pressUp)
            titleY--;
        
        if (pressDown)
            titleY++;
        
        if (titleY < 0)
            titleY = 2;
        else if (titleY > 2)
            titleY = 0;
    }
    else if (fire2pressed)
    {
        scrSfx(soundMenuGameStart, 50);
        subState++;
        scrTransition(15, 32, 0, -1, false);
    }
    else if (fire1pressed)
    {
        scrSfx(soundMenuBack, 50);
        scrTransition(11, 16, global.palette[29], -1, false);
        subState = 7.5;
    }
}

if (subState == 8)
{
    if (scrTransitionDone())
    {
        if (titleY == 0)
            difficulty = DIFF_EASY;
        else if (titleY == 1)
            difficulty = DIFF_MEDIUM;
        else if (titleY == 2)
            difficulty = DIFF_HARD;
        
        if (mode == MODE_WAR)
            futureState = STATE_WAR_SETUP;
        
        if (mode == MODE_SKIRMISH)
        {
            futureState = STATE_LEVEL_GEN;
            room_goto(rm33_DiscLordsBattle);
        }
    }
}

if (subState == 7.5)
{
    if (scrTransitionDone())
    {
        if (mode == MODE_WAR)
            titleY = 0;
        
        if (mode == MODE_SKIRMISH)
            titleY = 1;
        
        subState = 3;
    }
}
