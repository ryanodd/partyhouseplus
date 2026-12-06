function scr27_SaveGame(arg0)
{
    if (arg0 == 0 || arg0 == 99)
    {
        with (o27__Game)
        {
            if (savedTotal > mostSaved)
            {
                mostSaved = savedTotal;
                scrWriteReal("mostSaved", mostSaved);
            }
            
            if (savedTotal >= GOLD_GOAL && myScore > bestWinningScore)
            {
                bestWinningScore = myScore;
                scrWriteReal("bestWinningScore", bestWinningScore);
            }
            
            scrWriteReal("biggestDropoff", biggestDropoff);
            scrWriteReal("mostEaten", mostEaten);
            scrWriteReal("mostEatenTotal", mostEatenTotal);
            scrSetRecord(false, mostSaved);
            scrSetRecord(true, bestWinningScore);
            scrSetDetail(1, biggestDropoff);
            scrSetDetail(2, mostEaten);
            scrSetDetail(3, mostEatenTotal);
            scrSetGoal(global.GOLD_WIN, GOLD_GOAL);
            scrSetGoal(global.CHERRY_WIN, CHERRY_GOAL);
            scrSetGoal(global.GARDEN_WIN, GARDEN_GOAL);
            return false;
        }
    }
    else if (arg0 == 1)
    {
        with (o27__Game)
        {
            mostSaved = scrReadReal("mostSaved", 0);
            bestWinningScore = scrReadReal("bestWinningScore", 0);
            biggestDropoff = scrReadReal("biggestDropoff", 0);
            mostEaten = scrReadReal("mostEaten", 0);
            mostEatenTotal = scrReadReal("mostEatenTotal", 0);
        }
    }
    
    return false;
}
