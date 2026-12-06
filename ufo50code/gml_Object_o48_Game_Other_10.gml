if (subState == 0)
{
    if (stateTimer == 0)
    {
        if (global.cheatID == 1)
            rng_seed(randSeed);
        
        event_user(10);
    }
    
    stateTimer++;
    
    if (stateTimer >= 5)
    {
        subState++;
        stateTimer = 0;
    }
}
else if (subState == 1)
{
    if (stateTimer == 0)
        event_user(11);
    
    stateTimer++;
    
    if (stateTimer >= 5)
    {
        subState++;
        stateTimer = 0;
    }
}
else if (subState == 2)
{
    if (stateTimer == 0)
        event_user(12);
    
    stateTimer++;
    
    if (stateTimer >= 5)
    {
        subState++;
        stateTimer = 0;
    }
}
else if (subState == 3)
{
    if (stateTimer == 0)
        event_user(13);
    
    stateTimer++;
    
    if (stateTimer >= 5)
    {
        subState++;
        stateTimer = 0;
    }
}
else if (subState == 4)
{
    if (stateTimer == 0)
        event_user(14);
    
    stateTimer++;
    
    if (stateTimer >= 5)
    {
        subState++;
        stateTimer = 0;
    }
}
else if (subState == 5)
{
    if (stateTimer == 0)
        event_user(15);
    
    stateTimer++;
    
    if (stateTimer >= 5)
    {
        subState++;
        stateTimer = 0;
    }
}
else if (subState == 6)
{
    for (var i = 0; i <= ATOM_COLS; i++)
    {
        for (var j = 0; j <= ATOM_ROWS; j++)
        {
            visited[i][j] = false;
            visitedRecent[i][j] = false;
        }
    }
    
    scr48_PositionScreen(pX, pY);
    futureState = STATE_INTRO;
}
