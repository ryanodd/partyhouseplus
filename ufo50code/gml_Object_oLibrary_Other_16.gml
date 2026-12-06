SUB_INIT = 0;
SUB_WAIT = 1;

if (substate == SUB_INIT)
{
    if (!audio_group_is_loaded(global.AUDIOGROUP_BGM[0]))
        exit;
    
    if (global.attractModeLibraryTimer >= global.AM_LIB_TIME)
    {
        var _nextGame = ds_list_find_value(global.attractModePlaylist, global.attractModeIndex);
        var _gameID = global.mGameID[_nextGame];
        load_datagroup(_gameID, true, false);
        preloadedGameTexture = _gameID;
    }
    
    scrSwitchSub(SUB_WAIT);
}

if (substate == SUB_WAIT)
{
    stateCounter++;
    
    if (global.crashToTerminal)
    {
        if (stateCounter == 60)
            scrPause(0);
    }
    else if (stateCounter >= 30)
    {
        scrSwitchState(STATE_GAMES);
    }
}
