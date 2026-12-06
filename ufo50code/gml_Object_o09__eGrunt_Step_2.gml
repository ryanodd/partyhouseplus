if (o09__Game.bossDied && hp > 0)
{
    var _xv = camera_get_view_x(view_get_camera(0));
    
    if (x > (_xv - 32) && x < (_xv + 384))
    {
        var _yv = camera_get_view_y(view_get_camera(0));
        
        if (y > _yv && y < (_yv + 216))
        {
            if (animState == UnknownEnum.Value_16 || animState == UnknownEnum.Value_13 || animState == UnknownEnum.Value_15)
            {
                hp = 0;
            }
            else if (state == -2 || state > -1)
            {
                event_user(0);
                instance_destroy();
            }
        }
    }
}

if (state == ESTATE_WAIT_FOR_PLAYER_UNIQUE)
{
    if (hp < hpStart || z != 0)
    {
        state = 0;
        sprite_index = spriteOrig;
    }
}

if (grabbed)
{
    if (instance_exists(grabber))
    {
        if (grabber.pileCharge > -2)
            depth = o09__Player.depth - 1;
    }
}
else
{
    depth = room_height - y;
}

if (destroyMe)
    instance_destroy();

enum UnknownEnum
{
    Value_13 = 13,
    Value_15 = 15,
    Value_16
}
