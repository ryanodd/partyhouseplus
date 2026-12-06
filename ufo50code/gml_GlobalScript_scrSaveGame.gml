function scrSaveGame(arg0)
{
    if (global.currFile < 1 || global.currFile > global.NUM_PROFILES)
        return false;
    
    if (!scrInGame() || room == rmTitleScreens)
        return false;
    
    if (global.cheatedNoSave || inRecordOrPlayback() || global.arcadeCabinetMode)
        return false;
    
    scrOpenCurrFile();
    var saveSuccess = false;
    
    if (script_exists(global.mGameSaveScript[global.currGame]))
        saveSuccess = script_execute(global.mGameSaveScript[global.currGame], arg0);
    
    if (saveSuccess == true)
        scrSaveNotification(0);
    
    if (!global.playIntro)
    {
        if (global.numPlayers == 1)
            scrWriteReal("newGame", true);
        
        if (global.numPlayers == 2)
            scrWriteReal("newGame2P", true);
    }
    
    var _makeBackup = false;
    
    if (global.backupTimer >= global.BACKUP_MINIMUM_TIME && global.currFile >= 1 && global.currFile <= global.NUM_PROFILES_ACCESSIBLE)
    {
        global.backupSaveNum[global.currFile]++;
        
        if (global.backupSaveNum[global.currFile] > global.NUM_BACKUPS)
            global.backupSaveNum[global.currFile] = 1;
        
        scrWriteRealManual(0, "backupSaveNum", global.backupSaveNum[global.currFile]);
        _makeBackup = true;
    }
    
    scrCloseCurrFile();
    
    if (_makeBackup)
    {
        global.backupTimer = 0;
        var _fileFrom = string_replace(global.SAVE_FILE, "*", string(global.currFile));
        var _fileTo = string_copy(_fileFrom, 1, string_length(_fileFrom) - 4);
        _fileTo += ("_" + string(global.backupSaveNum[global.currFile]) + ".bak");
        _fileTo = "backup\\" + _fileTo;
        file_copy(_fileFrom, _fileTo);
    }
    
    return true;
}
