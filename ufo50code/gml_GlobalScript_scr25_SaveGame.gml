function scr25_SaveGame(arg0)
{
    if (arg0 == 99)
    {
        with (o25__Game)
        {
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, -1);
            scrSetGoal(global.GARDEN_WIN, -1);
        }
        
        return false;
    }
    else if (arg0 == 0)
    {
        with (o25__Game)
        {
            var numLevelsComplete = 0;
            
            for (var i = 0; i < (numLevels - 1); i++)
            {
                if (mapComplete[i])
                    numLevelsComplete++;
                
                scrWriteReal("mapComplete" + string(i), mapComplete[i]);
            }
            
            scrWriteReal("failedMissions", failedMissions);
            scrSetRecord(false, numLevelsComplete);
            scrSetRecord(true, numLevelsComplete);
            scrSetDetail(1, failedMissions);
        }
        
        return true;
    }
    else if (arg0 == 1)
    {
        with (o25__Game)
        {
            newGameStarted = scrReadNewGameStatus();
            
            for (var i = 0; i < numLevels; i++)
                mapComplete[i] = scrReadReal("mapComplete" + string(i), 0);
            
            failedMissions = scrReadReal("failedMissions", 0);
        }
    }
    
    return false;
}
