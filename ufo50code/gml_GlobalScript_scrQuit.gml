function scrQuit()
{
    muteAll();
    
    if (global.paused)
        scrUnpause();
    
    scrSaveTimePlayed();
    scrSaveGame(99);
    scrSaveConfig();
    scrSaveAch();
    scrSaveProfile();
    
    if (file_exists(global.CONFIG_FILE))
        file_copy(global.CONFIG_FILE, global.CONFIG_BACKUP);
}
