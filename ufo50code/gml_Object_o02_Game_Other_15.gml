SUB_UPDATE_RANK = 0;
SUB_PAUSE = 1;
SUB_INPUT = 2;
SUB_PRE_GAME_BUFFER = 3;
SUB_START_GAME = 4;
SUB_EXIT_BUFFER = 5;
SUB_EXIT = 6;

if (substate == SUB_UPDATE_RANK)
{
    menuY = 0;
    
    if (rankDelta != 0)
    {
        stateCounter++;
        var rate;
        
        if (rankDelta > 5)
            rate = 4;
        else
            rate = 12;
        
        if ((stateCounter % rate) == 0)
        {
            scrSfx(soundMenuRankChange, 30);
            
            if (rankDelta > 0)
            {
                rank += 0.5;
                rankDelta -= 0.5;
                
                if (rank > 999)
                {
                    rank = 999;
                    rankDelta = 0;
                }
            }
            else if (rankDelta < 0)
            {
                rank -= 0.5;
                rankDelta += 0.5;
                
                if (rank < 0)
                {
                    rank = 0;
                    rankDelta = 0;
                }
            }
        }
        
        if (rankDelta == 0)
            scrSfx(soundMenuRankLockIn, 30);
    }
    else
    {
        scrSwitchSub(SUB_PAUSE);
    }
}
else if (substate == SUB_PAUSE)
{
    stateCounter++;
    
    if (stateCounter >= 60)
        scrSwitchSub(SUB_INPUT);
}
else if (substate == SUB_INPUT)
{
    if (statePrev != STATE_MENU && (pressUp || pressDown))
    {
        scrSfx(soundMenuNavi, 20);
        menuY = !menuY;
    }
    
    if (fire1pressed)
    {
        scrSfx(soundMenuBackout, 30);
        scrSwitchSub(SUB_EXIT_BUFFER);
        menuY = 2;
        exit;
    }
    
    if (fire2pressed)
        scrSwitchSub(SUB_PRE_GAME_BUFFER);
}
else if (substate == SUB_PRE_GAME_BUFFER)
{
    scrTransition(-1, 30, 0, -1000, false);
    scrSwitchSub(SUB_START_GAME);
}
else if (substate == SUB_START_GAME)
{
    if (scrTransitionDone())
    {
        if (menuY == 0)
        {
            rankDelta = -5;
            scrSaveGame(0);
            scrSwitchState(STATE_LEVEL_GEN);
        }
        else
        {
            menuY = 2;
            rank += rankDelta;
            rankDelta = 0;
            scrSaveGame(0);
            scrSwitchState(STATE_MENU);
        }
    }
}
else if (substate == SUB_EXIT_BUFFER)
{
    scrTransition(-1, 30, 0, -1000, false);
    scrSwitchSub(SUB_EXIT);
}
else if (substate == SUB_EXIT)
{
    if (scrTransitionDone())
    {
        menuY = 2;
        scrSwitchState(STATE_MENU);
    }
}
