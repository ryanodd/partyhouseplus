if (state < -1)
    exit;

if (state > 3)
    exit;

var _update_visibility = false;
var _yv = camera_get_view_y(view_get_camera(0));

if (_yv != yview_previous)
{
    yview_previous = _yv;
    _update_visibility = true;
}
else
{
    var _platform_count = instance_number(o15__Platform);
    var _jumpthru_count = instance_number(o15__JumpThru);
    
    if (_platform_count != platform_count_previous || _jumpthru_count != jumpthru_count_previous)
    {
        platform_count_previous = _platform_count;
        jumpthru_count_previous = _jumpthru_count;
        _update_visibility = true;
    }
}

if (_update_visibility)
{
    var _xv = camera_get_view_x(view_get_camera(0));
    
    with (o15__Platform)
    {
        if (y <= (_yv - 16))
            continue;
        
        if (x < _xv)
            continue;
        
        if (x >= (_xv + 384))
            continue;
        
        visible = true;
        drawShadow = !instance_position(x + xShadowCheck, y + yShadowCheck, obj_floor);
    }
    
    with (o15__JumpThru)
    {
        if (y <= (_yv - 16))
            continue;
        
        if (x < _xv)
            continue;
        
        if (x >= (_xv + 384))
            continue;
        
        visible = true;
        drawShadow = !instance_position(x + xShadowCheck, y + yShadowCheck, obj_floor);
    }
    
    with (o15_Sign)
        visible = y > (_yv - 16) && y < (_yv + 216);
}
