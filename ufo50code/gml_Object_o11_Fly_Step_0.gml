if (!init)
{
    init = true;
    
    if (global.g11_transition == 1)
        instance_destroy();
}

if (state == 0)
{
    if (instance_exists(oPlayer))
    {
        if (point_distance(x, y, oPlayer.x, oPlayer.y) < 96)
        {
            scrSfx(sfx_flap01, 45);
            
            with (o11_Fly)
            {
                if (scrOnScreenEx(0))
                    state = 1;
                else
                    instance_destroy();
            }
        }
    }
}

if (state == 1)
{
    if (t-- <= 0)
    {
        image_index = 1;
        t = 0;
        state++;
    }
}
else if (state == 2)
{
    if (tt++ >= iSpeed)
    {
        tt = 0;
        
        if (image_index == 1)
            image_index = 2;
        else
            image_index = 1;
        
        if (iSpeed < 7)
            iSpeed += 0.2;
    }
    
    t++;
    
    if (t < 60)
    {
        xsp += (0.02 * face);
        xsp = clamp(xsp, -1.5, 1.5);
    }
    else
    {
        xsp *= 0.98;
    }
    
    xx += xsp;
    
    if (ysp > -3)
        ysp -= 0.025;
    
    ysp = max(ysp, -3);
    yy += ysp;
    sine += 10;
    
    if (sine >= 360)
        sine -= 360;
    
    ysin += (dsin(sine) * 0.1);
    x = ceil(xx);
    y = ceil(yy + ysin);
    
    if (y <= (camera_get_view_y(view_get_camera(0)) + 4))
        instance_destroy();
}
