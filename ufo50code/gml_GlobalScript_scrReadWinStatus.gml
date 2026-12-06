function scrReadWinStatus(arg0)
{
    if (!scrInGame())
        return false;
    
    if (global.currFile < 1 || global.currFile > global.NUM_PROFILES)
        return false;
    
    if (arg0 == global.GOLD_WIN && scrReadRealManual(0, "gameWin" + string(global.currGameID), 0) >= global.GOLD_WIN)
        return true;
    
    if (arg0 == global.CHERRY_WIN && scrReadRealManual(0, "gameWin" + string(global.currGameID), 0) == global.CHERRY_WIN)
        return true;
    
    if (arg0 == global.GARDEN_WIN && scrReadRealManual(0, "gardenWin" + string(global.currGameID), 0) == 1)
        return true;
    
    return false;
}
