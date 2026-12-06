if (triggered && !verify(oTextBox))
{
    if (saveState[0] == 1)
    {
        with (o51_Game)
            scrSfx(soundLXOn, 50);
        
        saveState[0] = 2;
    }
    
    if (saveState[0] == 3 || saveState[0] == 6)
    {
        saveState[0] = 4;
        var _game = 4;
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

if (saveState[0] >= 2)
    image_index = 1;
