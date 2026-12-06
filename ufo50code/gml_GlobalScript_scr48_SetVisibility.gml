function scr48_SetVisibility()
{
    var _xv = camera_get_view_x(view_get_camera(0));
    var _yv = camera_get_view_y(view_get_camera(0));
    
    with (o48__Drop)
    {
        if (scrOnScreenDefined(_xv, _yv, 64))
            visible = true;
    }
    
    with (o48__Enemy)
    {
        if (scrOnScreenDefined(_xv, _yv, 64))
            visible = true;
    }
    
    with (o48__Obstacle)
    {
        if (scrOnScreenDefined(_xv, _yv, 64))
            visible = true;
    }
    
    with (o48__Friendly)
    {
        if (scrOnScreenDefined(_xv, _yv, 64))
            visible = true;
    }
    
    with (o48__Pickup)
    {
        if (scrOnScreenDefined(_xv, _yv, 64))
            visible = true;
    }
    
    with (o48_CrystalShards)
    {
        if (scrOnScreenDefined(_xv, _yv, 64))
            visible = true;
    }
    
    with (o48_Explosion)
    {
        if (scrOnScreenDefined(_xv, _yv, 64))
            visible = true;
    }
    
    with (o48_Hazard)
    {
        if (scrOnScreenDefined(_xv, _yv, 64))
            visible = true;
    }
    
    with (o48_Hole)
    {
        if (scrOnScreenDefined(_xv, _yv, 64))
            visible = true;
    }
    
    with (o48_HoleNotObstacle)
    {
        if (scrOnScreenDefined(_xv, _yv, 64))
            visible = true;
    }
    
    with (o48_LogVertical)
    {
        if (scrOnScreenDefined(_xv, _yv, 64))
            visible = true;
    }
    
    with (o48_LogVerticalObstacle)
    {
        if (scrOnScreenDefined(_xv, _yv, 64))
            visible = true;
    }
    
    with (o48_Shell)
    {
        if (scrOnScreenDefined(_xv, _yv, 64))
            visible = true;
    }
    
    with (o48_UFO)
    {
        if (scrOnScreenDefined(_xv, _yv, 64))
            visible = true;
    }
}
