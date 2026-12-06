function scrCloseProfile()
{
    if (global.currFile < 1 || global.currFile > global.NUM_PROFILES)
        return false;
    
    scrSaveTimePlayed();
    scrSaveGame(99);
    scrUpdateLanguage(global.defaultLanguage);
    global.currFile = 0;
    global.currFileName = "";
    global.backupTimer = global.BACKUP_MINIMUM_TIME;
    global.all50 = 0;
    scrPetMakeVisible(false);
    return true;
}
