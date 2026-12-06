function scrLoadGame()
{
    if (global.currFile < 1 || global.currFile > global.NUM_PROFILES)
        return false;
    
    if (!scrInGame())
        return false;
    
    scrOpenCurrFile();
    
    if (script_exists(global.mGameSaveScript[global.currGame]))
        script_execute(global.mGameSaveScript[global.currGame], 1);
    
    scrCloseCurrFile();
    return true;
}
