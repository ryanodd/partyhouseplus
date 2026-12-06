function scr32_OnScreen(arg0, arg1, arg2, arg3, arg4)
{
    var _FIELD_WIDTH = 288 + (arg0 * 2);
    var _xLeft = (arg3 + 96) - arg0;
    var _xRight = _xLeft + _FIELD_WIDTH;
    var _xLeftWrapped = scrWrap(_xRight, 5120) - _FIELD_WIDTH;
    
    if (!(arg1 >= _xLeft || arg1 >= _xLeftWrapped))
        return false;
    
    var _xRightWrapped = scrWrap(_xLeft, 5120) + _FIELD_WIDTH;
    
    if (!(arg1 < _xRight || arg1 < _xRightWrapped))
        return false;
    
    var _FIELD_HEIGHT = 216 + (arg0 * 2);
    var _yTop = arg4 - arg0;
    var _yBottom = _yTop + _FIELD_HEIGHT;
    var _yTopWrapped = scrWrap(_yBottom, 5120) - _FIELD_HEIGHT;
    
    if (!(arg2 >= _yTop || arg2 >= _yTopWrapped))
        return false;
    
    var _yBottomWrapped = scrWrap(_yTop, 5120) + _FIELD_HEIGHT;
    
    if (!(arg2 < _yBottom || arg2 < _yBottomWrapped))
        return false;
    
    return true;
}
