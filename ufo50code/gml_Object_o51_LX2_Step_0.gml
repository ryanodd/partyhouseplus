if (saveState[0] >= 1)
    image_index = 1;

if (triggered && !verify(oTextBox))
{
    if (saveState[0] == 1)
    {
        saveState[0] = 2;
    }
    else if (saveState[0] == 2 || saveState[0] == 5)
    {
        saveState[0] = 3;
        
        with (o51_HueBaker)
            saveState[0] = 4;
        
        with (o51_MeeshaDanry)
            saveState[2] = 1;
        
        var _game = 17;
        var _gameID = global.mGameID[_game];
        scrSaveGame(0);
        global.cheatID = 2;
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
