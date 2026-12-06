function scrOnScreen()
{
    var _xv = camera_get_view_x(view_get_camera(0));
    
    if (x <= _xv)
        return false;
    
    if (x >= (_xv + 384))
        return false;
    
    var _yv = camera_get_view_y(view_get_camera(0));
    
    if (y <= _yv)
        return false;
    
    if (y >= (_yv + 216))
        return false;
    
    return true;
}
