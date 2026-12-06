var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));

with (o18_Player)
{
    if (x > _xv && x < (_xv + 384) && y > _yv && y < (_yv + 216))
        instance_destroy();
}

with (o18_PlayerEdit)
{
    if (x > _xv && x < (_xv + 384) && y > _yv && y < (_yv + 216))
        instance_destroy();
}

with (o18__Block)
{
    if (x > _xv && x < (_xv + 384) && y > _yv && y < (_yv + 216))
        instance_destroy();
}

with (o18_Frog)
{
    if (x > _xv && x < (_xv + 384) && y > _yv && y < (_yv + 216))
        instance_destroy();
}

if (state == GAMESTATE_EXIT_LEVEL || prevState == GAMESTATE_VICTORY)
{
    with (o18_KoalaDad)
        instance_destroy();
    
    with (o18_KoalaMom)
        instance_destroy();
    
    with (o18_KoalaBaby)
        instance_destroy();
}

if (mode == MODE_CUSTOM)
{
    with (obj_floor)
    {
        if (x > _xv && x < (_xv + 384) && y > _yv && y < (_yv + 216))
            instance_destroy();
    }
    
    with (o18_Rocks)
    {
        if (x > _xv && x < (_xv + 384) && y > _yv && y < (_yv + 216))
            instance_destroy();
    }
    
    with (o18__OneWay)
    {
        if (x > _xv && x < (_xv + 384) && y > _yv && y < (_yv + 216))
            instance_destroy();
    }
    
    with (o18_Door)
    {
        if (x > _xv && x < (_xv + 384) && y > _yv && y < (_yv + 216))
            instance_destroy();
    }
    
    with (o18_TileSwitch)
    {
        if (x > _xv && x < (_xv + 384) && y > _yv && y < (_yv + 216))
            instance_destroy();
    }
    
    with (o18_TileStar)
    {
        if (x > _xv && x < (_xv + 384) && y > _yv && y < (_yv + 216))
            instance_destroy();
    }
}
