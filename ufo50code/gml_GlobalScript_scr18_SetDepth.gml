function scr18_SetDepth()
{
    var _yview = argument0;
    var _updateStatic = argument1;
    var _y = _yview + 216;
    var _levelsCompleted = 0;
    
    with (o18__Game)
        _levelsCompleted = levelsCompleted;
    
    with (o18__Gate)
    {
        if (_levelsCompleted >= val)
            depth = 9999;
        else
            depth = (_y - y) + 1;
    }
    
    with (o18_GateEdit)
    {
        if (open)
            depth = 9999;
        else
            depth = (_y - y) + 1;
    }
    
    with (o18_Door)
    {
        if (open)
            depth = 9999;
        else
            depth = _y - y;
    }
    
    with (o18__Block)
        depth = _y - y;
    
    with (o18_TileStar)
        depth = (_y - y) + 15;
    
    with (o18_Player)
        depth = _y - y;
    
    with (o18_PlayerEdit)
        depth = _y - y;
    
    with (o18_Frog)
        depth = _y - y;
    
    if (_updateStatic)
    {
        with (o18__Belt)
            depth = (_y - y) + 1;
        
        with (o18_Worm)
            depth = _y - y;
        
        with (o18_Bush)
            depth = _y - y;
        
        with (o18_Flowers)
            depth = _y - y;
        
        with (o18_Fountain)
            depth = _y - y;
    }
}
