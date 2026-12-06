function scr32_DeltaWrap(arg0, arg1)
{
    var _deltaNonWrap = arg1 - arg0;
    var _deltaWrap;
    
    if (arg0 < arg1)
        _deltaWrap = arg1 - 5120 - arg0;
    else
        _deltaWrap = (arg1 + 5120) - arg0;
    
    if (abs(_deltaNonWrap) <= abs(_deltaWrap))
        return _deltaNonWrap;
    else
        return _deltaWrap;
}
