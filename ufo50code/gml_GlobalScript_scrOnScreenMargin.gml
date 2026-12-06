function scrOnScreenMargin(arg0, arg1)
{
    var _xv = camera_get_view_x(view_get_camera(0));
    
    if (x <= (_xv - arg0))
        return false;
    
    if (x >= (_xv + 384 + arg0))
        return false;
    
    var _yv = camera_get_view_y(view_get_camera(0));
    
    if (y <= (_yv - arg1))
        return false;
    
    if (y >= (_yv + 216 + arg1))
        return false;
    
    return true;
}
