function scr49_SaveGame(arg0)
{
    if (arg0 == 0 || arg0 == 99)
    {
        with (o49_Game)
        {
            if (level > highestLevel)
                highestLevel = level;
            
            scrWriteReal("highestLevel", highestLevel);
            
            if (totalScore > highestScore)
                highestScore = totalScore;
            
            scrWriteReal("highestScore", highestScore);
            scrSetRecord(false, highestScore);
            
            if (highestLevel > LAST_LEVEL)
            {
                if (numLives > livesLeft)
                {
                    livesLeft = numLives;
                    scrWriteReal("livesLeft", livesLeft);
                }
            }
            
            scrSetRecord(true, highestScore);
            scrSetDetail(1, min(highestLevel, LAST_LEVEL));
            scrSetDetail(2, livesLeft);
            scrSetGoal(global.GOLD_WIN, LAST_LEVEL - 1);
            scrSetGoal(global.CHERRY_WIN, CHERRY_GOAL);
            scrSetGoal(global.GARDEN_WIN, GARDEN_GOAL);
            return false;
        }
    }
    else if (arg0 == 1)
    {
        with (o49_Game)
        {
            highestLevel = scrReadReal("highestLevel", 0);
            highestScore = scrReadReal("highestScore", 0);
            livesLeft = scrReadReal("livesLeft", 0);
        }
    }
    
    return false;
}
