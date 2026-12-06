function scr04_SaveGame(arg0)
{
    if (arg0 == 99)
    {
        with (o04_Game)
        {
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, -1);
            scrSetGoal(global.GARDEN_WIN, GARDEN_GOAL);
            return false;
        }
    }
    else if (arg0 == 0)
    {
        with (o04_Game)
        {
            for (var i = 1; i <= NUM_LEVELS; i++)
                scrWriteReal("percent_" + string(i), levelPercent[i]);
            
            var cherryPercent = 0;
            
            for (var i = 1; i <= NUM_LEVELS; i++)
                cherryPercent += levelPercent[i];
            
            cherryPercent = round((cherryPercent / (100 * NUM_LEVELS)) * 100);
            scrSetRecord(false, cherryPercent);
            scrSetRecord(true, cherryPercent);
            var totalLevelsTried = 0;
            var totalLevelsCleared = 0;
            var totalLevelsPerfected = 0;
            
            for (var i = 1; i <= NUM_LEVELS; i++)
            {
                totalLevelsTried += levelTried[i];
                scrWriteReal("tried_" + string(i), levelTried[i]);
                
                if (levelPercent[i] > 0)
                    totalLevelsCleared++;
                
                if (levelPercent[i] >= 100)
                    totalLevelsPerfected++;
            }
            
            scrWriteReal("mapX", mapX);
            scrWriteReal("mapY", mapY);
            scrWriteReal("deaths", deaths);
            scrSetDetail(4, deaths);
            return true;
        }
    }
    else if (arg0 == 1)
    {
        with (o04_Game)
        {
            for (var i = 1; i <= NUM_LEVELS; i++)
                levelPercent[i] = scrReadReal("percent_" + string(i), 0);
            
            for (var i = 1; i <= NUM_LEVELS; i++)
                levelTried[i] = scrReadReal("tried_" + string(i), 0);
            
            mapX = scrReadReal("mapX", 36);
            mapY = scrReadReal("mapY", 148);
            deaths = scrReadReal("deaths", 0);
            saveStatus = scrReadSaveStatus();
        }
    }
    
    return false;
}
