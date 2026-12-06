function scrCleanup()
{
    if (!scrInGame() || room == rmTitleScreens)
        return false;
    
    if (script_exists(global.mGameCleanupScript[global.currGame]))
        script_execute(global.mGameCleanupScript[global.currGame]);
    
    return true;
}
