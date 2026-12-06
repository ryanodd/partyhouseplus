if (ds_list_empty(global.attractModePlaylist))
{
    global.attractModeLibraryTimer = 0;
    exit;
}

var _nextGame = ds_list_find_value(global.attractModePlaylist, global.attractModeIndex);
var _gameID = global.mGameID[_nextGame];

if (attractModeInitState == 0)
{
    load_datagroup(_gameID, true, false);
    attractModeInitState = 1;
}

if (attractModeInitState == 1)
{
    if (texturegroup_get_status(global.TEXTUREGROUP[_gameID]) != 3)
        exit;
    
    global.attractModeIndex++;
    
    if (global.attractModeIndex == ds_list_size(global.attractModePlaylist))
        global.attractModeIndex = 0;
    
    global.attractMode = true;
    global.numPlayers = 1;
    global.attractModeLibrary = true;
    global.currGame = _nextGame;
    global.currGameID = _gameID;
    scrGameInit();
    room_goto(global.mGameRoom[global.currGame]);
}
