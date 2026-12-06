if (activeState == STATE_INACTIVE)
    exit;

if (state == 0)
{
    if (verify(oPlayer))
    {
        if (oPlayer.x < x)
            face = -1;
        else
            face = 1;
    }
    
    var p = collision_rectangle(x - 160, y + 64, x + 160, y + 96, o24_Player, 0, 0);
    
    if (verify(p))
    {
        if (p.state != 2)
        {
            with (o24_Mas)
                scrSfx(soundBatTrigger, 50, false, false);
            
            image_index = 1;
            depth = -10;
            ysp = 3.6;
            state = 1;
        }
    }
}
else if (state == 1)
{
    t += max(1, ysp);
    
    if (t >= 12)
    {
        t = 0;
        
        if (image_index == 1)
            image_index = 2;
        else
            image_index = 1;
    }
    
    if (xsp < 1.3)
        xsp += 0.04;
    
    xx += (face * xsp);
    
    if (ysp > -0.2)
        ysp -= 0.08;
    
    yy += ysp;
    
    if (sscale < 1)
        sscale += 0.01;
    
    ysin -= 8;
    ysin = scrWrap(ysin, 360);
    ys = dsin(ysin) * 5 * sscale;
    
    if (face == -1)
        x = ceil(xx);
    else
        x = floor(xx);
    
    y = floor(yy + ys);
    
    if (face == -1)
    {
        if (x < (camera_get_view_x(view_get_camera(0)) - 32))
            instance_destroy();
    }
    else if (x > (camera_get_view_x(view_get_camera(0)) + 384 + 32))
    {
        instance_destroy();
    }
}
