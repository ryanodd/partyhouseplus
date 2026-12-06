if (!active)
{
    if (scr40_OnScreen())
        active = true;
    
    exit;
}
else if (!scr40_OnScreen())
{
    active = false;
}

if (state == 0)
{
    if (instance_exists(oPlayer))
    {
        var _xv = camera_get_view_x(view_get_camera(0));
        
        if (oPlayer.x > (_xv + 112) && oPlayer.x < (_xv + 288) && oPlayer.xMov == 0)
        {
            if (t < 180)
            {
                t++;
            }
            else
            {
                t = 0;
                var xSpike = round((oPlayer.x - 8) / 16) * 16;
                xSpike = clamp(xSpike, _xv + 128, _xv + 256);
                
                for (var i = 0; i < 3; i++)
                {
                    spike[i] = instance_create((xSpike + (16 * i)) - 16, camera_get_view_y(view_get_camera(0)) + 128, o40_Spikes);
                    spike[i].visible = true;
                }
                
                state = 1;
            }
        }
        else
        {
            t = 0;
        }
    }
    else
    {
        t = 0;
    }
}
else if (state == 1)
{
    if (t < 8)
    {
        t++;
        
        for (var i = 0; i < 3; i++)
            spike[i].y -= 2;
    }
    else
    {
        t = 0;
        state = 2;
    }
}
else if (state == 2)
{
    if (t < 180)
    {
        t++;
    }
    else
    {
        t = 0;
        state = 3;
    }
}
else if (state == 3)
{
    if (t < 8)
    {
        t++;
        
        for (var i = 0; i < 3; i++)
            spike[i].y += 2;
    }
    else
    {
        for (var i = 0; i < 3; i++)
        {
            with (spike[i])
                instance_destroy();
        }
        
        t = 0;
        state = 0;
    }
}
