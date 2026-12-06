if (hp > 0)
{
    var n;
    
    if (y < (camera_get_view_y(view_get_camera(0)) + 128))
        n = 192;
    else
        n = 64;
    
    for (var i = 0; i < 6; i++)
    {
        with (instance_create(camera_get_view_x(view_get_camera(0)) + o45__Game.screenWidth + 64 + (64 * i), camera_get_view_y(view_get_camera(0)) + n, o45_eRoller))
        {
            worth = 0;
            
            if (n == 64)
                mode = 1;
            else
                mode = 2;
        }
    }
    
    alarm[0] = 640;
}
