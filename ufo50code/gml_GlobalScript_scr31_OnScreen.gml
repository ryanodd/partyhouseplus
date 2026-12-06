function scr31_OnScreen()
{
    var _margin = 0;
    var _x = x;
    var _y = y;
    
    if (argument_count > 0)
        _margin = argument[0];
    
    if (argument_count > 1)
        _x = argument[1];
    
    if (argument_count > 2)
        _y = argument[2];
    
    var _xview;
    
    if (argument_count > 3)
        _xview = argument[3];
    else
        _xview = camera_get_view_x(view_get_camera(0));
    
    if (_x < ((_xview + 48) - _margin))
        return false;
    
    if (_x >= (((_xview + 384) - 48) + _margin))
        return false;
    
    var _yview;
    
    if (argument_count > 4)
        _yview = argument[4];
    else
        _yview = camera_get_view_y(view_get_camera(0));
    
    if (_y < (_yview - _margin))
        return false;
    
    if (_y >= (_yview + 216 + _margin))
        return false;
    
    return true;
}
