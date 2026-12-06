function scr47_SaveGame(arg0)
{
    if (arg0 == 0 || arg0 == 99)
    {
        with (o47_Control)
        {
            if (verify(o47_Player) && o47_Player.pscore > highestScore)
                highestScore = o47_Player.pscore;
            
            scrWriteReal("highestScore", highestScore);
            var currStage = level + 1;
            
            if (currStage > highestStage)
                highestStage = currStage;
            
            scrWriteReal("highestStage", highestStage);
            scrWriteReal("mostLives", mostLives);
            scrSetRecord(false, highestStage);
            scrSetRecord(true, highestScore);
            scrSetDetail(1, mostLives);
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, CHERRY_GOAL);
            scrSetGoal(global.GARDEN_WIN, -1);
            return false;
        }
    }
    else if (arg0 == 1)
    {
        with (o47_Control)
        {
            highestScore = scrReadReal("highestScore", 0);
            highestStage = scrReadReal("highestStage", 1);
            mostLives = scrReadReal("mostLives", 3);
        }
    }
    
    return false;
}
