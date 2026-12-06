function scrPlayGame(arg0)
{
    if (arg0 < 1 || arg0 > global.NUM_GAMES)
        return false;
    
    if (!room_exists(global.mGameRoom[arg0]))
        return false;
    
    global.currGame = arg0;
    global.currGameID = global.mGameID[arg0];
    global.solutionState = false;
    global.memoryMessage = scrGetMemoryMessage(global.currGameID);
    unload_datagroup(0, true, false);
    scrOpenCurrFile();
    var playCount = scrReadRealManual(0, "gameRunCount" + string(global.currGameID), 0);
    scrWriteRealManual(0, "gameRunCount" + string(global.currGameID), playCount + 1);
    global.speedRunPrevious = scrReadRealManual(0, "speedRunTime" + string(global.currGameID), 0);
    global.currWin = scrReadRealManual(0, "gameWin" + string(global.currGameID), 0);
    global.currGardenWin = scrReadRealManual(0, "gardenWin" + string(global.currGameID), 0);
    scrCloseCurrFile();
    global.roomPrev = room;
    room_goto(rmTitleScreens);
    return true;
}
