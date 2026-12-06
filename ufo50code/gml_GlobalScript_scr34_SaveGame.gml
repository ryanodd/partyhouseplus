function scr34_SaveGame(arg0)
{
    if (arg0 == 0 || arg0 == 99)
    {
        with (o34_Mas)
        {
            if (arg0 == 0)
            {
                if (points[0] > highestScore)
                {
                    highestScore = points[0];
                    scrWriteReal("highestScore", highestScore);
                }
                
                if (points[1] > highestScore)
                {
                    highestScore = points[1];
                    scrWriteReal("highestScore", highestScore);
                }
            }
            else
            {
                scrWriteReal("highestScore", highestScore);
            }
            
            if (global.g34_totalKills > mostKills)
            {
                mostKills = global.g34_totalKills;
                scrWriteReal("mostKills", mostKills);
            }
            
            if (global.g34_sandwichesEaten > mostSandwiches)
            {
                mostSandwiches = global.g34_sandwichesEaten;
                scrWriteReal("mostSandwiches", mostSandwiches);
            }
            
            scrSetRecord(false, highestScore);
            scrSetRecord(true, highestScore);
            scrSetDetail(1, mostKills);
            scrSetDetail(2, mostSandwiches);
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, -1);
            scrSetGoal(global.GARDEN_WIN, global.g34_gardenGoal);
        }
        
        return false;
    }
    else if (arg0 == 1)
    {
        with (o34_Mas)
        {
            highestScore = scrReadReal("highestScore", 0);
            mostKills = scrReadReal("mostKills", 0);
            mostSandwiches = scrReadReal("mostSandwiches", 0);
        }
    }
    
    return false;
}
