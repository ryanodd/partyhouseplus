function scrExitToTitleScreen(arg0 = true)
{
    if (global.attractModeLibrary)
    {
        if (scrInputAnyBoth())
            global.attractModeLibraryTimer = 0;
        else
            global.attractModeLibraryTimer = global.AM_LIB_TIME;
        
        global.attractModeLibrary = false;
        scrExitToLibrary();
        exit;
    }
    
    if (arg0)
        muteAll();
    
    if (global.paused)
        scrUnpause();
    
    if (global.currGameID == 37 && room != rmTitleScreens && !global.attractMode)
    {
        global.timeStampIncremental = scrCurrentTime();
        global.timeSumIncremental = 0;
    }
    
    if (!inRecordOrPlayback())
    {
        scrSaveTimePlayed();
        scrSaveGame(99);
    }
    
    global.solutionState = false;
    
    if (!global.playIntro && !global.attractMode)
        global.memoryMessage = "";
    
    global.memoryMessagePage = 1;
    global.textboxExists = false;
    global.attractMode = false;
    scrCleanup();
    global.roomPrev = room;
    room_goto(rmTitleScreens);
}
