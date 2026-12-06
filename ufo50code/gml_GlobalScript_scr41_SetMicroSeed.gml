function scr41_SetMicroSeed()
{
    if (!verify(o41_Game))
        exit;
    
    var _xVal;
    
    if (argument_count > 1)
        _xVal = argument[1];
    else
        _xVal = o41_Game.smallX;
    
    var _yVal;
    
    if (argument_count > 2)
        _yVal = argument[2];
    else
        _yVal = o41_Game.smallY;
    
    var newSeed = scr41_GetMicroSeed(argument[0], _xVal, _yVal);
    rng_seed(newSeed);
    return newSeed;
}
