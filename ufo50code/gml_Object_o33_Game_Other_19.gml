if (subState == 0)
{
    player = 1;
    subState++;
    set_view(0, 0);
    midScenario = false;
    
    if (numPlayers == 1 && metaMode == META_STORY && campaignWinner == 2)
    {
        scrBGM(bgm33_stingLose, false);
        scenarioFails++;
        scrSaveGame(0);
    }
    else
    {
        scrBGM(bgm33_stingWin, false);
    }
    
    if (numPlayers == 1 && metaMode == META_STORY && campaignWinner == 1)
    {
        if (lvl == GARDEN_GOAL)
            scrWin(global.GARDEN_WIN);
        
        lvl++;
        
        if (titleY < (NUM_LEVELS - 1))
            titleY++;
        
        if (lvl > NUM_LEVELS)
            scrWin(global.GOLD_WIN);
        
        scrSaveGame(0);
    }
    
    if (numPlayers == 1 && metaMode == META_STREAK)
    {
        midStreak = false;
        
        if (campaignWinner == 1)
            currStreak++;
        else if (campaignWinner == 2)
            currStreak = 0;
        
        if (currStreak >= CHERRY_GOAL)
            scrWin(global.CHERRY_WIN);
        
        scrSaveGame(0);
    }
}

if (subState == 1)
{
    stateTimer++;
    
    if (stateTimer >= 240)
    {
        scrTransition(15, 32, 0, -1, false);
        subState++;
    }
}

if (subState == 2)
{
    if (scrTransitionDone())
    {
        if (metaMode == META_STORY && lvl > NUM_LEVELS)
            futureState = STATE_MESSAGE;
        else
            futureState = STATE_MODE_SELECT;
    }
}
