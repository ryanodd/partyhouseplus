function scrWrapRange(arg0, arg1, arg2)
{
    var _range = arg2 - arg1;
    
    if (_range <= 0)
        return 0;
    
    while (arg0 < arg1)
        arg0 += _range;
    
    while (arg0 >= arg2)
        arg0 -= _range;
    
    return arg0;
}
