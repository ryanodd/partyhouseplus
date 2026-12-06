function scrExitToLibrary()
{
    if (false && global.QUICK_PLAY)
    {
        game_end();
        return true;
    }
    
    var _unloadTextureAndAudio = true;
    
    if (argument_count > 0)
        _unloadTextureAndAudio = argument[0];
    
    muteAll();
    
    if (_unloadTextureAndAudio)
    {
        unload_datagroup(global.currGameID, true, true);
        load_datagroup(0, true, false);
    }
    
    if (global.paused)
        scrUnpause();
    
    if (room == rmLibrary)
        exit;
    
    if (!inRecordOrPlayback() && !global.crashToTerminal)
    {
        if (global.currGameID == 37 && room != rmTitleScreens)
        {
            global.timeStampIncremental = scrCurrentTime();
            global.timeSumIncremental = 0;
        }
        
        scrSaveTimePlayed();
        scrSaveGame(99);
        global.lastGamePlayed = global.currGame;
    }
    
    scrCleanup();
    global.currGame = 0;
    global.currGameID = 0;
    global.solutionState = false;
    global.memoryMessage = "";
    global.memoryMessagePage = 1;
    global.attractMode = false;
    global.textboxExists = false;
    global.roomPrev = room;
    room_goto(rmLibrary);
}
