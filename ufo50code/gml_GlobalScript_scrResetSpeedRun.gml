function scrResetSpeedRun()
{
    if (global.currGame < 1 || global.currGame > global.NUM_GAMES)
        return false;
    
    if (global.currFile < 1 || global.currFile > global.NUM_PROFILES)
        return false;
    
    if (global.attractMode)
        return false;
    
    global.timeStampSpeedRun = scrCurrentTime();
    global.speedRunPrevious = 0;
    return true;
}
