function scrSaveSpeedRun(arg0)
{
    if (!scrInGame())
        return false;
    
    if (global.currFile < 1 || global.currFile > global.NUM_PROFILES)
        return false;
    
    var milsNew = scrCurrentTime() - global.timeStampSpeedRun;
    var milsPrev = global.speedRunPrevious;
    var speedRunTime = milsPrev + milsNew;
    
    if (arg0 == global.GOLD_WIN)
    {
        var prevTime = scrReadRealManual(0, "goldTime" + string(global.currGameID), -1);
        
        if (prevTime == -1 || speedRunTime < prevTime)
        {
            if (speedRunTime < prevTime)
                scrSaveNotification(global.GOLD_WIN_FAST);
            
            scrWriteRealManual(0, "goldTime" + string(global.currGameID), speedRunTime);
        }
    }
    else if (arg0 == global.CHERRY_WIN)
    {
        var prevTime = scrReadRealManual(0, "cherryTime" + string(global.currGameID), -1);
        
        if (prevTime == -1 || speedRunTime < prevTime)
        {
            if (speedRunTime < prevTime)
                scrSaveNotification(global.CHERRY_WIN_FAST);
            
            scrWriteRealManual(0, "cherryTime" + string(global.currGameID), speedRunTime);
        }
    }
    else if (arg0 == global.GARDEN_WIN)
    {
        var prevTime = scrReadRealManual(0, "gardenTime" + string(global.currGameID), -1);
        
        if (prevTime == -1 || speedRunTime < prevTime)
        {
            if (speedRunTime < prevTime)
                scrSaveNotification(global.GARDEN_WIN_FAST);
            
            scrWriteRealManual(0, "gardenTime" + string(global.currGameID), speedRunTime);
        }
    }
}
