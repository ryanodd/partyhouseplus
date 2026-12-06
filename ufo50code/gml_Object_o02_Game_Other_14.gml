SUB_INIT = 0;
SUB_PAUSE = 1;
SUB_MESSAGE = 2;
SUB_BUFFER = 3;
SUB_RETURN = 4;

if (substate == SUB_INIT)
{
    timer = 0;
    scrSwitchSub(SUB_PAUSE);
}
else if (substate == SUB_PAUSE)
{
    if (stateCounter++ >= 30)
    {
        scrBGM(bgm02_stingWin, false);
        stateBGM = 2;
        scrSwitchSub(SUB_MESSAGE);
        
        if (mode == MODE_ENDLESS)
        {
            if (points > highScore)
            {
                highScore = points;
                newHighScore = true;
            }
            else
            {
                newHighScore = false;
            }
        }
    }
}
else if (substate == SUB_MESSAGE)
{
    if (stateCounter++ > 120 && fire2pressed)
        scrSwitchSub(SUB_BUFFER);
}
else if (substate == SUB_BUFFER)
{
    if (lvl != TOTAL_LEVELS)
        scrTransition(-1, 30, 0, -1000, false);
    
    scrSwitchSub(SUB_RETURN);
}
else if (substate == SUB_RETURN)
{
    if (scrTransitionDone())
    {
        with (o02___Unit)
            instance_destroy();
        
        with (o02_Hourglass)
            instance_destroy();
        
        with (o02_Flag)
            instance_destroy();
        
        if (PUZZLE_MODE)
        {
            scrSwitchState(STATE_PUZZLE_SETUP);
        }
        else if (mode == MODE_RANKED)
        {
            if (winner == DRAW)
            {
                rankDelta = 0;
            }
            else if (winner == RED)
            {
                if (castleRedHP == 3)
                    rankDelta = 10;
                else if (castleRedHP == 2)
                    rankDelta = 4;
                else
                    rankDelta = 2;
            }
            else if (castleBlueHP == 1)
            {
                rankDelta = -1;
            }
            else if (castleBlueHP == 2 || turnCounter >= TURNS_TIL_SPEED_UP)
            {
                rankDelta = -3;
            }
            else
            {
                rankDelta = -5;
            }
            
            lvl = SINGLE_PLAYER_LEVELS + 1;
            
            if ((rank + rankDelta) > highestRank)
                highestRank = rank + rankDelta;
            
            if (beatCampaign && highestRank >= CHERRY_GOAL)
                scrWin(2);
            
            scrSaveGame(0);
            scrSwitchState(STATE_RANKED);
        }
        else if (mode == MODE_ENDLESS)
        {
            scrSaveGame(0);
            menuY = 3;
            scrSwitchState(STATE_MENU);
        }
        else if (mode == MODE_CAMPAIGN)
        {
            if (players == 1)
            {
                if (winner == RED)
                {
                    var beatLevelFirstTime = false;
                    
                    if (!levelsComplete[lvl])
                    {
                        levelsComplete[lvl] = true;
                        beatLevelFirstTime = true;
                        
                        if (lvl == GARDEN_GOAL)
                            scrWin(global.GARDEN_WIN);
                    }
                    
                    lvl++;
                    
                    if (lvl > TOTAL_LEVELS)
                    {
                        scrWin(1);
                        scrSwitchState(STATE_CREDITS);
                        beatCampaign = true;
                        
                        if (beatCampaign && highestRank >= CHERRY_GOAL)
                            scrWin(2);
                    }
                    else
                    {
                        scrSwitchState(STATE_LEVEL_SELECT);
                    }
                    
                    scrSaveGame(0);
                }
                else
                {
                    campaignLosses++;
                    scrSaveGame(2);
                    scrSwitchState(STATE_LEVEL_SELECT);
                }
            }
            else
            {
                scrSwitchState(STATE_LEVEL_SELECT);
            }
        }
    }
}
