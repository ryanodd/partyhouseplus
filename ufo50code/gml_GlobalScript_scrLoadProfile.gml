function scrLoadProfile(arg0)
{
    if (arg0 < 1 || arg0 > global.NUM_PROFILES)
        return false;
    
    global.currFile = arg0;
    global.timeStamp = scrCurrentTime();
    scrOpenCurrFile();
    
    if (scrReadSaveStatusManual(37))
    {
        global.timeStampIncremental = scrCurrentTime();
        global.timeSumIncremental = scrReadRealManual(0, "timeSumIncremental", 0);
    }
    else
    {
        global.timeStampIncremental = -1;
        global.timeSumIncremental = 0;
    }
    
    global.currFileName = scrReadString("profileName", scrStringVal("prof_name_default", global.currFile));
    global.sortDefault = scrReadReal("sortDefault", 0);
    global.randSortLocked = scrReadReal("randSortLocked", false);
    
    for (var i = 0; i < global.NUM_LIBRARY_GAMES; i++)
        global.randSortOrder[i] = scrReadReal("randSortOrder" + string(i), -1);
    
    global.libraryBG = scrReadReal("libraryBG", 0);
    var _saveID = scrReadReal("profileLanguage", global.LANG_SAVE_ID[global.defaultLanguage]);
    
    for (var i = 0; i < global.NUM_LANG; i++)
    {
        if (global.LANG_SAVE_ID[i] == _saveID)
            global.profileLanguage = i;
    }
    
    global.goldTimeAll = scrReadReal("goldTimeAll", 0);
    global.cherryTimeAll = scrReadReal("cherryTimeAll", 0);
    global.backupSaveNum[arg0] = scrReadReal("backupSaveNum", 0);
    global.backupTimer = global.BACKUP_MINIMUM_TIME;
    scrCloseCurrFile();
    scrUpdateLanguage(global.profileLanguage);
    return true;
}
