if (image_speed != 0)
{
    if (image_index < 1 || image_index >= 3)
        image_index = 1;
}

if (state == 0)
{
    if (auto)
    {
        if (t++ >= 180)
        {
            t = 0;
            
            if (instance_exists(oPlayer) && instance_number(o31_eFirel) < 4 && scr31_OnScreen(8, x + xCenter, y + yCenter))
                state = 1;
        }
    }
}
else if (state == 1)
{
    if (t++ >= 30)
    {
        t = scrChoose(0, 0, 30, 150);
        var p = scr31_pFind(x + xCenter, y + yCenter, 1);
        
        if (p != -1)
        {
            if (track)
            {
                fdir = point_direction(x + xCenter, y + yCenter, p.x, p.y);
                fdir += scrChoose(-30, -15, 0, 15, 30);
            }
            else
            {
                fdir = point_direction(x + xCenter, y + yCenter, camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 108);
                fdir += scrIRandomRange(-45, 45);
            }
            
            var fdir = scrQuantize(fdir, 15);
            fdir = scrWrap(fdir, 360);
            var f = instance_create(x + xCenter, y + yCenter, o31_eFirel);
            f.direction = fdir;
            f.speed = 2/3;
        }
        
        state = 0;
    }
}
