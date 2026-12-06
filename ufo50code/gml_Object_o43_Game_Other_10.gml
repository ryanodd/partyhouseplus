if (subState == 0)
{
    if (numPlayers == 1)
    {
        playMode = VS;
        subState = 3;
        scrTransition(12, 16, global.palette[31], -1, false);
    }
    else if (numPlayers == 2)
    {
        playMode = VS;
        subState = 3;
        scrTransition(12, 16, global.palette[31], -1, false);
    }
    else if (numPlayers == 4)
    {
        playMode = COOP;
        subState = 3;
        numPlayers = 2;
        scrTransition(12, 16, global.palette[31], -1, false);
    }
    else if (numPlayers == 0)
    {
        subState = 7;
        
        with (o43_Coach)
            visible = false;
    }
}

if (subState == 1)
{
    if (scrTransitionDone())
        subState++;
}

if (subState == 2)
{
    if (pressUp || pressDown)
    {
        scrSfx(soundNaviA, 50);
        titleY = !titleY;
    }
    
    if (fire2pressed)
    {
        scrSfx(soundSelectA, 60);
        
        if (titleY == 1)
            playMode = VS;
        else if (titleY == 0)
            playMode = COOP;
        
        titleY = 0;
        subState = 3;
        scrTransition(12, 16, global.palette[31], -1, false);
    }
}

if (subState == 3)
{
    if (scrTransitionDone())
        subState++;
}

if (subState == 4)
{
    if (pressUp || pressDown)
    {
        scrSfx(soundNaviA, 50);
        titleY = !titleY;
    }
    
    if (fire2pressed)
    {
        scrSfx(soundSelectA, 60);
        
        if (titleY == 0)
            useDraft = true;
        else if (titleY == 1)
            useDraft = false;
        
        subState = 5;
        scrTransition(-1, 24, 0, -2, false);
    }
}

if (subState == 5)
{
    if (scrTransitionDone())
    {
        if (useDraft)
            futureState = STATE_DRAFT;
        else
            futureState = STATE_FREE_PICK;
    }
}

if (subState == 7)
{
    if (pressUp)
    {
        scrSfx(soundNaviA, 50);
        titleY--;
        
        if (titleY < 0)
            titleY = 5;
    }
    else if (pressDown)
    {
        scrSfx(soundNaviA, 50);
        titleY++;
        
        if (titleY > 5)
            titleY = 0;
    }
    
    if (titleY == 0)
    {
        if (fire2pressed || pressRight)
        {
            scrSfx(soundSelectA, 60);
            POINT_GOAL++;
            
            if (POINT_GOAL > 30)
                POINT_GOAL = 5;
        }
        else if (fire1pressed || pressLeft)
        {
            scrSfx(soundSelectA, 60);
            POINT_GOAL--;
            
            if (POINT_GOAL < 5)
                POINT_GOAL = 30;
        }
    }
    else if (titleY == 1)
    {
        if (fire2pressed || pressRight)
        {
            scrSfx(soundSelectA, 60);
            MAX_BAGS++;
            
            if (MAX_BAGS > 7)
                MAX_BAGS = 1;
        }
        else if (fire1pressed || pressLeft)
        {
            scrSfx(soundSelectA, 60);
            MAX_BAGS--;
            
            if (MAX_BAGS < 1)
                MAX_BAGS = 7;
        }
    }
    else if (titleY == 2)
    {
        if (fire2pressed || pressRight)
        {
            scrSfx(soundSelectA, 60);
            SPECIAL_COST++;
            
            if (SPECIAL_COST > 2)
                SPECIAL_COST = 1;
        }
        else if (fire1pressed || pressLeft)
        {
            scrSfx(soundSelectA, 60);
            SPECIAL_COST--;
            
            if (SPECIAL_COST < 1)
                SPECIAL_COST = 2;
        }
    }
    else if (titleY == 3)
    {
        if (fire2pressed || pressRight)
        {
            scrSfx(soundSelectA, 60);
            TM_AI++;
            
            if (TM_AI > 2)
                TM_AI = 1;
            
            if (TM_AI == 1)
                TM_JUMP_SYNC = true;
            else
                TM_JUMP_SYNC = false;
        }
        else if (fire1pressed || pressLeft)
        {
            scrSfx(soundSelectA, 60);
            TM_AI--;
            
            if (TM_AI < 1)
                TM_AI = 2;
            
            if (TM_AI == 1)
                TM_JUMP_SYNC = true;
            else
                TM_JUMP_SYNC = false;
        }
    }
    else if (titleY == 4)
    {
        if (fire2pressed || pressRight || fire1pressed || pressLeft)
        {
            scrSfx(soundSelectA, 60);
            TM_JUMP_SYNC = !TM_JUMP_SYNC;
        }
    }
    else if (titleY == 5)
    {
        if (fire2pressed)
        {
            scrSfx(soundSelectA, 60);
            subState = 8;
            scrTransition(-1, 24, 0, -2, false);
        }
    }
}

if (subState == 8)
{
    if (scrTransitionDone())
    {
        subState = 0;
        titleY = 0;
    }
}
