function scr51_UpdateCamera()
{
    var _xview = camera_get_view_x(view_get_camera(0));
    var _yview = camera_get_view_y(view_get_camera(0));
    
    if (pX < (_xview + SCROLL_X_THRESHOLD))
        _xview = pX - SCROLL_X_THRESHOLD;
    else if (pX > ((_xview + 384) - SCROLL_X_THRESHOLD))
        _xview = (pX - 384) + SCROLL_X_THRESHOLD;
    
    if (pY < (_yview + SCROLL_Y_THRESHOLD))
        _yview = pY - SCROLL_Y_THRESHOLD;
    else if (pY > ((_yview + 216) - SCROLL_Y_THRESHOLD))
        _yview = (pY - 216) + SCROLL_Y_THRESHOLD;
    
    _xview = clamp(_xview, areaX, (areaX + areaWidth) - SCREEN_WIDTH);
    _yview = clamp(_yview, areaY, (areaY + areaHeight) - SCREEN_HEIGHT);
    set_view(_xview, _yview);
}
