if (state == 0)
{
    if (x < ((camera_get_view_x(view_get_camera(0)) + 384) - 32))
    {
        var p = scr34_playerfind(x, y);
        
        if (p != -1)
        {
            if (abs((x + 8) - p.x) < 128)
            {
                scrSfx(sfx_warn00, 50);
                y = 176;
                state++;
            }
        }
    }
}
else if (state == 1)
{
    if (t++ >= 60)
    {
        t = 0;
        y = 512;
        state++;
    }
}
else if (state == 2)
{
    if (t++ == 30)
    {
        t = 0;
        y = 176;
        image_index = 1;
        ySpeed = -4;
        state++;
    }
}
else if (state == 3)
{
    if (global.halfTime == 0)
        x += face;
    
    ySpeed += 0.05;
    y += ySpeed;
    
    if (ySpeed > 0)
        image_index = 2;
    
    if (y > (camera_get_view_y(view_get_camera(0)) + 216))
        instance_destroy();
}
