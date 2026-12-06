event_inherited();

if (state < 0)
    exit;

if (state == 0)
{
    if (y < (camera_get_view_y(view_get_camera(0)) + 112))
        ydraw = camera_get_view_y(view_get_camera(0));
    else
        ydraw = camera_get_view_y(view_get_camera(0)) + 200;
    
    state++;
}
else if (state == 1)
{
    tImg += 0.25;
    
    if (tImg >= 2)
        tImg -= 2;
    
    if (t++ == 29)
    {
        var boink = instance_create(x, y, o46_eCart);
        boink.direction = direction;
        boink.x = xx + 8;
        
        if (y < (camera_get_view_y(view_get_camera(0)) + 112))
        {
            boink.y -= 8;
            ydraw = camera_get_view_y(view_get_camera(0));
        }
        else
        {
            boink.y += 8;
            ydraw = camera_get_view_y(view_get_camera(0)) + 200;
        }
        
        xdraw = xx;
        instance_destroy();
        exit;
    }
}
