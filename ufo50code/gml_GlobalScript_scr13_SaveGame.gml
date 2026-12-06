function scr13_SaveGame(arg0)
{
    if (arg0 == 99)
    {
        with (o13_Game)
        {
            scrSetGoal(global.GOLD_WIN, NUM_LEVELS);
            scrSetGoal(global.CHERRY_WIN, CHERRY_GOAL);
            scrSetGoal(global.GARDEN_WIN, GARDEN_GOAL);
            return false;
        }
    }
    else if (arg0 == 0)
    {
        with (o13_Game)
        {
            scrWriteReal("seenIntro", seenIntro);
            
            for (var i = 1; i <= NUM_LEVELS; i++)
            {
                scrWriteReal("bestTimes_" + string(i), bestTimes[i]);
                scrWriteReal("levelsStarred_" + string(i), levelsStarred[i]);
                scrWriteReal("levelsAngel_" + string(i), levelsAngel[i]);
                scrWriteReal("levelsDevil_" + string(i), levelsDevil[i]);
            }
            
            scrWriteReal("highestLevel", highestLevel);
            scrSetRecord(false, highestLevel - 1);
            var numStars = 0;
            
            for (var i = 1; i <= NUM_LEVELS; i++)
            {
                numStars += levelsStarred[i];
                numStars += levelsAngel[i];
                numStars += levelsDevil[i];
            }
            
            scrSetRecord(true, numStars);
            var totalTime = 0;
            var totalTimeStars = 0;
            var totalAngelStars = 0;
            var totalDevilStars = 0;
            
            for (var i = 1; i <= NUM_LEVELS; i++)
            {
                if (bestTimes[i] != 999999)
                    totalTime += bestTimes[i];
                
                totalTimeStars += levelsStarred[i];
                totalAngelStars += levelsAngel[i];
                totalDevilStars += levelsDevil[i];
            }
            
            scrWriteReal("highestStars", totalTimeStars + totalAngelStars + totalDevilStars);
            scrSetDetail(1, string(totalTimeStars) + "/" + string(NUM_LEVELS));
            scrSetDetail(2, string(totalAngelStars) + "/" + string(NUM_LEVELS));
            scrSetDetail(3, string(totalDevilStars) + "/" + string(NUM_LEVELS));
            
            if (highestLevel > NUM_LEVELS)
                scrSetDetail(4, totalTime);
            
            return true;
        }
    }
    else if (arg0 == 1)
    {
        with (o13_Game)
        {
            for (var i = 1; i <= NUM_LEVELS; i++)
            {
                bestTimes[i] = scrReadReal("bestTimes_" + string(i), 999999);
                levelsStarred[i] = scrReadReal("levelsStarred_" + string(i), false);
                levelsAngel[i] = scrReadReal("levelsAngel_" + string(i), false);
                levelsDevil[i] = scrReadReal("levelsDevil_" + string(i), false);
            }
            
            highestLevel = scrReadReal("highestLevel", 1);
            highestStars = 0;
            seenIntro = scrReadReal("seenIntro", false);
        }
    }
    
    return false;
}
