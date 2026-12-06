function scr02_SaveGame(arg0)
{
    if (arg0 == 99)
    {
        with (o02_Game)
        {
            scrSetGoal(global.GOLD_WIN, SINGLE_PLAYER_LEVELS);
            scrSetGoal(global.CHERRY_WIN, CHERRY_GOAL);
            scrSetGoal(global.GARDEN_WIN, GARDEN_GOAL);
            return false;
        }
    }
    else if (arg0 == 0 || arg0 == 2)
    {
        with (o02_Game)
        {
            scrWriteReal("rank", rank);
            scrWriteReal("rankDelta", rankDelta);
            scrWriteReal("highestRank", highestRank);
            
            for (var i = 1; i <= SINGLE_PLAYER_LEVELS; i++)
                scrWriteReal("level" + string(i), levelsComplete[i]);
            
            scrWriteReal("highScore", highScore);
            scrWriteReal("campaignLosses", campaignLosses);
            scrWriteReal("beatCampaign", beatCampaign);
            scrWriteReal("watchedTutorial", watchedTutorial);
            var highestLevel = 1;
            
            for (var i = 1; i <= SINGLE_PLAYER_LEVELS; i++)
            {
                if (levelsComplete[i])
                    highestLevel++;
            }
            
            scrSetRecord(false, highestLevel);
            scrSetRecord(true, highestRank);
            scrSetDetail(1, campaignLosses);
            
            if (arg0 == 0)
                return true;
            else
                return false;
        }
    }
    else if (arg0 == 1)
    {
        with (o02_Game)
        {
            rank = scrReadReal("rank", 0);
            rankDelta = scrReadReal("rankDelta", 10);
            highestRank = scrReadReal("highestRank", 10);
            
            for (var i = 1; i <= SINGLE_PLAYER_LEVELS; i++)
                levelsComplete[i] = scrReadReal("level" + string(i), 0);
            
            for (var i = 0; i <= 7; i++)
                highScore = scrReadReal("highScore", 0);
            
            campaignLosses = scrReadReal("campaignLosses", 0);
            saveStatus = scrReadSaveStatus();
            beatCampaign = scrReadReal("beatCampaign", false);
            watchedTutorial = scrReadReal("watchedTutorial", false);
        }
    }
    
    return false;
}
