function scr32_GamestateSet()
{
    var _nextState = argument[0];
    var _insertBuffer = false;
    
    if (argument_count > 1)
        _insertBuffer = argument[1];
    
    stateInit = false;
    
    if (!_insertBuffer)
    {
        blackout = false;
        state = _nextState;
        exit;
    }
    
    if (_insertBuffer)
    {
        blackout = true;
        stateBuffered = _nextState;
        state = GAMESTATE_BUFFER;
        exit;
    }
}
