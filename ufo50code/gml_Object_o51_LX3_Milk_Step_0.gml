if (saveState[1] >= 5 && !instance_exists(oTextBox))
    image_index = 2;

if (triggered && !instance_exists(oTextBox))
{
    if (saveState[0] == 0)
    {
        saveState[0] = 1;
        instance_create(3248, 2624, o51_Lancelot2);
        
        with (o51_Game)
            scr51_PlayBGM(areaID);
    }
    else if (saveState[1] == 4)
    {
        saveState[1] = 5;
        
        with (o51_Game)
            scrSfx(soundLXOn, 50);
    }
    else if (saveState[1] == 5 || saveState[1] == 8)
    {
        saveState[1] = 6;
        var _game = 37;
        var _gameID = global.mGameID[_game];
        scrSaveGame(0);
        global.cheatID = 3;
        global.cheatedNoSave = true;
        global.cheatedNoLoad = true;
        global.cheatedBypassTitle = true;
        global.cheatedNumPlayers = 1;
        scrExitToLibrary();
        load_datagroup(_gameID, true, true);
        scrPlayGame(_game);
    }
    
    triggered = false;
    
    with (o51_Game)
        waiting = false;
}
