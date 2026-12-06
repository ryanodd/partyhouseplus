if (!active)
    exit;

if (passiveStomp)
{
    passiveStomp = false;
    
    if (state == 0)
    {
        image_index = 0;
        image_speed = 0.2;
        yref = y;
        ysp = -0.8;
        state = 10;
    }
}

if (state == 0)
{
    if (instance_exists(oPlayer))
    {
        var pCount = instance_number(oPlayer);
        
        for (var i = 0; i < pCount; i++)
        {
            var p = instance_find(oPlayer, i);
            
            if (scrOnScreenEx(0) && ((mode == 0 && p.x > (x + (112 * face))) || (mode == 1 && y >= (camera_get_view_y(view_get_camera(0)) + 32) && abs(x - p.x) < 156)) && (p.y - 8) >= y)
            {
                if (p.state == 0)
                {
                    scrSfx(sfx_flap00, 50);
                    image_index = 0;
                    image_speed = 0.2;
                    yAim = p.yplat - 8;
                    xsp = 0;
                    ysp = 0;
                    trig = 0;
                    state++;
                    break;
                }
            }
        }
    }
}
else if (state == 1)
{
    if (trig > 0)
    {
        if (image_speed > 0.1)
            image_speed = max(image_speed * 0.95, 0.1);
    }
    
    if (trig == 0)
    {
        if (ysp > -0.6)
            ysp -= 0.03;
        else
            trig++;
    }
    else if (trig == 1)
    {
        if (ysp < 1.5)
            ysp += 0.03;
        
        if (ysp > 1)
        {
            if (abs(y - yAim) < 40)
                trig++;
        }
    }
    else if (trig == 2)
    {
        if (xsp < 2)
            xsp += 0.02;
        
        if (ysp > 0.2)
            ysp *= 0.98;
        else
            ysp = 0.2;
    }
    
    x += (xsp * face);
    y += ysp;
    
    if (y >= yAim)
    {
        ysp = 0;
        y = yAim;
        state++;
    }
}
else if (state == 2)
{
    if (xsp < 2)
        xsp += 0.02;
    
    x += (xsp * face);
    
    if (t++ >= 60)
    {
        t = 0;
        state++;
    }
}
else if (state == 3)
{
    xsp *= 0.99;
    ysp -= 0.03;
    x += (xsp * face);
    y += ysp;
    
    if (y < camera_get_view_y(view_get_camera(0)))
    {
        instance_destroy();
        exit;
    }
}
else if (state == 10)
{
    ysp += 0.05;
    y += ysp;
    
    if (y >= yref)
    {
        y = yref;
        image_index = 2;
        image_speed = 0;
        state = 0;
    }
}

if (state > 0)
{
    if (image_index >= 2)
        image_index -= 2;
}
