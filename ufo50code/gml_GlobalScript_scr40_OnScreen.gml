function scr40_OnScreen()
{
    var _xv = camera_get_view_x(view_get_camera(0));
    
    if (x < (_xv + 64))
        return false;
    
    if (x >= ((_xv + 384) - 64))
        return false;
    
    var _yv = camera_get_view_y(view_get_camera(0));
    
    if (y < (_yv + 16))
        return false;
    
    if (y >= ((_yv + 216) - 16))
        return false;
    
    return true;
}
