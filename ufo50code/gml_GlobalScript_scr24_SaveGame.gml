function scr24_SaveGame(arg0)
{
    if (arg0 == 0 || arg0 == 99)
    {
        with (o24_Mas)
        {
            if (global.g24_score > highestScore)
            {
                highestScore = global.g24_score;
                scrWriteReal("highestScore", highestScore);
            }
            
            if (global.g24_deaths > mostDeaths)
            {
                mostDeaths = global.g24_deaths;
                scrWriteReal("mostDeaths", mostDeaths);
            }
            
            scrSetRecord(false, highestScore);
            scrSetRecord(true, highestScore);
            scrSetDetail(1, mostDeaths);
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, CHERRY_SCORE_TIER);
            scrSetGoal(global.GARDEN_WIN, GARDEN_GOAL);
        }
        
        return false;
    }
    else if (arg0 == 1)
    {
        with (o24_Mas)
        {
            highestScore = scrReadReal("highestScore", 0);
            mostDeaths = scrReadReal("mostDeaths", 0);
        }
    }
    
    return false;
}
