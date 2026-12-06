if (!instance_exists(o09__Game))
    exit;

if (o09__Game.sector == 18)
{
    hspeed = -1;
    var _xv = camera_get_view_x(view_get_camera(0));
    
    if (x <= (_xv - sprite_width))
    {
        instance_create(_xv + 384, y, o09_bgStars);
        instance_destroy();
    }
}
else
{
    speed = 0;
}
