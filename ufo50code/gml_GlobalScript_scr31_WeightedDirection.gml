function scr31_WeightedDirection(arg0)
{
    var _direction = arg0;
    
    if (_direction < 35)
        return 0;
    
    if (_direction < 145)
        return 1;
    
    if (_direction < 215)
        return 2;
    
    if (_direction < 325)
        return 3;
    
    return 0;
}
