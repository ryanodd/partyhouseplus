function scrSaveTimePlayed()
{
    if (global.currFile < 1 || global.currFile > global.NUM_PROFILES)
        return false;
    
    scrOpenCurrFile();
    var milsNew = scrCurrentTime() - global.timeStamp;
    var milsPrev = scrReadRealManual(0, "timeSum", 0);
    scrWriteRealManual(0, "timeSum", milsPrev + milsNew);
    global.timeStamp = scrCurrentTime();
    
    if (scrInGame() && room != rmTitleScreens)
    {
        milsNew = scrCurrentTime() - global.timeStampGame;
        milsPrev = scrReadRealManual(0, "gameTimeSum" + string(global.currGameID), 0);
        scrWriteRealManual(0, "gameTimeSum" + string(global.currGameID), milsPrev + milsNew);
        global.timeStampGame = scrCurrentTime();
        milsNew = scrCurrentTime() - global.timeStampSpeedRun;
        milsPrev = global.speedRunPrevious;
        scrWriteRealManual(0, "speedRunTime" + string(global.currGameID), milsPrev + milsNew);
        global.speedRunPrevious = milsPrev + milsNew;
        global.timeStampSpeedRun = scrCurrentTime();
    }
    
    if (global.currGameID != 37 && scrReadSaveStatusManual(37) && global.timeStampIncremental != -1)
    {
        milsNew = scrCurrentTime() - global.timeStampIncremental;
        global.timeSumIncremental += milsNew;
        scrWriteRealManual(0, "timeSumIncremental", global.timeSumIncremental);
        global.timeStampIncremental = scrCurrentTime();
    }
    
    scrCloseCurrFile();
    return true;
}
