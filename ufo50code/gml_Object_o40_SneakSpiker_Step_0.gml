if (state == 0)
{
    if (instance_exists(oPlayer))
    {
        if (oPlayer.state == 1)
        {
            var _xv = camera_get_view_x(view_get_camera(0));
            var _yv = camera_get_view_y(view_get_camera(0));
            
            if (x >= (_xv + 64) && x < ((_xv + 384) - 64) && y >= (_yv + 16) && y < ((_yv + 216) - 16))
            {
                scrSfx(sfx_switch00, 70);
                spike = instance_create(x, y, o40_Spikes);
                spike.sprite_index = s40_Spikes2;
                spike.visible = true;
                state = 1;
            }
        }
    }
}
else if (state == 1)
{
    if (t < 8)
    {
        t++;
        spike.y += 2;
    }
    else
    {
        t = 0;
        state = 2;
    }
}
else if (state == 2)
{
    if (t++ == 60)
    {
        t = 0;
        state++;
    }
}
else if (state == 3)
{
    if (t < 8)
    {
        t++;
        spike.y -= 2;
    }
    else
    {
        with (spike)
            instance_destroy();
        
        t = 0;
        state = 0;
    }
}
