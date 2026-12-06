if (!active)
    exit;

if (state == 0)
{
    if (instance_exists(oPlayer))
    {
        if (oPlayer.x >= (camera_get_view_x(view_get_camera(0)) + 144))
            state++;
    }
}
else if (state == 1)
{
    t++;
    
    if (t == 1)
    {
        with (o38_Mas)
            scrSfx(soundGwormSpawn, 52);
    }
    
    if (t == 15)
    {
        t = 0;
        var _x = camera_get_view_x(view_get_camera(0)) + (scrIRandomRange(3, 20) * 16) + 8;
        var _y = camera_get_view_y(view_get_camera(0)) + (scrIRandomRange(2, 10) * 16) + 8;
        instance_create(_x, _y, o38_eeGworm);
        
        if (step++ >= 7)
        {
            step = 0;
            state = 2;
        }
    }
}
else if (state == 2)
{
    if (t++ >= 60)
    {
        t = 0;
        
        if (instance_number(o38_eeGworm) == 0)
            state++;
    }
}
else if (state == 3)
{
    if (t++ >= 3)
    {
        t = 0;
        var _x = camera_get_view_x(view_get_camera(0)) + 192 + scrIRandomRange(-96, 96);
        var _y = camera_get_view_y(view_get_camera(0)) + 24;
        instance_create(_x, _y, o38_Coin);
        
        if (step++ >= 29)
            state++;
    }
}
