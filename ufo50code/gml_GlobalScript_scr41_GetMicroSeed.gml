function scr41_GetMicroSeed()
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
    
    var roomID;
    
    if (o41_Game.interior)
        roomID = o41_Game.interior;
    else
        roomID = rm41_Small;
    
    var microSeed;
    
    if (!o41_Game.microInterior)
    {
        if (!global.mmObjUnder.on)
            microSeed = _xVal * _yVal * o41_Game.ROOM_ID[roomID];
        else
            microSeed = global.mmObjUnder.seed;
    }
    else if (!global.mmObjUnder.on)
    {
        microSeed = -1 * _xVal * _yVal * o41_Game.ROOM_ID[roomID];
    }
    else
    {
        microSeed = -1 * global.mmObjUnder.seed;
    }
    
    microSeed *= argument[0];
    return microSeed;
}
