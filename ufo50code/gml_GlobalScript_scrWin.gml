function scrWin(arg0)
{
    if (global.cheatedNoSave || inRecordOrPlayback())
        return false;
    
    if (!scrInGame())
        return false;
    
    if (global.currFile < 1 || global.currFile > global.NUM_PROFILES)
        return false;
    
    if (arg0 == global.GARDEN_WIN && global.currGardenWin == 1)
        return false;
    
    scrOpenCurrFile();
    
    if (arg0 == global.CHERRY_WIN)
    {
        if (global.currWin < global.CHERRY_WIN)
        {
            var _prevGoldWins = global.goldWins;
            var _prevCherryWins = global.cherryWins;
            
            if (global.currWin < global.GOLD_WIN)
                global.goldWins++;
            
            global.cherryWins++;
            var milsNew = scrCurrentTime() - global.timeStamp;
            var milsPrev = scrReadRealManual(0, "timeSum", 0);
            
            if (global.cherryWins == 50 && _prevCherryWins < 50)
            {
                global.all50 = 2;
                global.cherryTimeAll = milsPrev + milsNew;
                scrWriteRealManual(0, "cherryTimeAll", global.cherryTimeAll);
            }
            else if (global.goldWins == 50 && _prevGoldWins < 50)
            {
                global.all50 = 1;
                global.goldTimeAll = milsPrev + milsNew;
                scrWriteRealManual(0, "goldTimeAll", global.goldTimeAll);
            }
            
            trace("2 GOLD/CHERRY WINS:", global.goldWins, global.cherryWins);
            scrWriteRealManual(0, "gameWin" + string(global.currGameID), 2);
            scrSaveNotification(global.CHERRY_WIN);
            scrSaveSpeedRun(global.CHERRY_WIN);
            scrSaveSpeedRun(global.GOLD_WIN);
        }
        else
        {
            scrSaveSpeedRun(global.CHERRY_WIN);
            scrSaveSpeedRun(global.GOLD_WIN);
        }
    }
    else if (arg0 == global.GOLD_WIN)
    {
        if (global.currWin < global.GOLD_WIN)
        {
            var _prevGoldWins = global.goldWins;
            global.goldWins++;
            var milsNew = scrCurrentTime() - global.timeStamp;
            var milsPrev = scrReadRealManual(0, "timeSum", 0);
            
            if (global.goldWins == 50 && _prevGoldWins < 50)
            {
                global.all50 = 1;
                global.goldTimeAll = milsPrev + milsNew;
                scrWriteRealManual(0, "goldTimeAll", global.goldTimeAll);
            }
            
            trace("GOLD/CHERRY WINS:", global.goldWins, global.cherryWins);
            scrWriteRealManual(0, "gameWin" + string(global.currGameID), 1);
            scrSaveNotification(global.GOLD_WIN);
            scrSaveSpeedRun(global.GOLD_WIN);
        }
        else
        {
            scrSaveSpeedRun(global.GOLD_WIN);
        }
    }
    else if (arg0 == global.GARDEN_WIN)
    {
        if (global.currGardenWin == 0)
        {
            scrWriteRealManual(0, "gardenWin" + string(global.currGameID), 1);
            scrSaveNotification(global.GARDEN_WIN);
            scrSaveSpeedRun(global.GARDEN_WIN);
        }
        else
        {
        }
    }
    
    global.currWin = scrReadRealManual(0, "gameWin" + string(global.currGameID), 0);
    global.currGardenWin = scrReadRealManual(0, "gardenWin" + string(global.currGameID), 0);
    scrCloseCurrFile();
}
