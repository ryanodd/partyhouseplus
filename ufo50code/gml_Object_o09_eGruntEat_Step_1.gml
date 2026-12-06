if (state != ESTATE_WAIT_FOR_PLAYER_UNIQUE)
    exit;

var _getUp = false;
var obj = instance_nearest(x, y, o09__Player);

if (instance_exists(obj))
{
    if (abs(obj.x - x) < 64)
    {
        var _yv = camera_get_view_y(view_get_camera(0));
        
        if (y > _yv && y < (_yv + 216))
            _getUp = true;
    }
}

if (_getUp || speed > 0)
{
    with (o09__Game)
        scrSfx(soundZombieAlert, 50, false, false);
    
    with (o09_eGruntEat)
    {
        if (scrOnScreenEx(0))
            event_user(1);
    }
}
