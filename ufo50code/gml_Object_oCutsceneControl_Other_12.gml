if (!musicPersists)
    muteBGM();

if (exitToTitleScreen || nextRoom == rmTitleScreens)
{
    scrExitToTitleScreen(!musicPersists);
}
else
{
    if (global.currGameID == 6)
        global.g06_inCutscene = false;
    
    if (nextRoom == room)
    {
        with (oCutsceneCredits)
            instance_destroy();
        
        with (oCutsceneText)
            instance_destroy();
        
        with (oCutsceneImage)
            instance_destroy();
        
        with (oTextBox)
            instance_destroy();
        
        instance_destroy();
    }
    else
    {
        with (oTextBox)
            instance_destroy();
        
        room_goto(nextRoom);
    }
}
