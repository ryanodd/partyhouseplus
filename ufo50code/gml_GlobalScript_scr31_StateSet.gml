function scr31_StateSet()
{
    var _stateSet = argument[0];
    var _buffer = false;
    
    if (argument_count > 1)
        _buffer = argument[1];
    
    initState = false;
    subState = 0;
    t = 0;
    
    if (_buffer)
    {
        blackScreen = true;
        stateBuffered = _stateSet;
        state = STATE_BUFFER;
        exit;
    }
    
    if (!_buffer)
    {
        blackScreen = false;
        state = _stateSet;
        exit;
    }
}
