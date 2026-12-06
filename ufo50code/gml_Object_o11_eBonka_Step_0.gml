if (!active)
    exit;

if (state == 0)
{
    if (instance_exists(oPlayer))
    {
        if (scrOnScreenEx(8))
        {
            var pCount = instance_number(oPlayer);
            
            for (var i = 0; i < pCount; i++)
            {
                var p = instance_find(oPlayer, i);
                
                if (trig == true)
                {
                    if (p.state == 1)
                        trig = false;
                }
                else if (p.state == 2)
                {
                    t = 0;
                    trig = true;
                    image_index = 1;
                    state++;
                    break;
                }
            }
        }
        else
        {
            trig = true;
        }
    }
}
else if (state == 1)
{
    if (t++ == 10)
    {
        t = 0;
        groundType = false;
        image_index = 0;
        grav = 0.15;
        ysp = -3.75;
        state++;
    }
}
else if (state == 2)
{
    if (ysp > -1)
    {
        image_index = 2;
        
        if (grav > 0.002)
            grav *= 0.97;
        else
            grav = 0.002;
    }
    
    ysp += grav;
    ysp = min(ysp, 0.5);
    
    if (ysp < 0)
        y += ysp;
    else
        state++;
}
else if (state == 3)
{
    if (t++ >= 5)
    {
        t = 0;
        state++;
    }
}
else if (state == 4)
{
    if (ysp > -1)
    {
        image_index = 2;
        
        if (grav > 0.002)
            grav *= 0.97;
        else
            grav = 0.002;
    }
    
    ysp += grav;
    ysp = min(ysp, 0.5);
    var ground = instance_place(x, y + ysp, oBlockPar);
    
    if (!ground)
        ground = collision_rectangle(x - 8, y + 16, x + 8, y + 16 + ysp, oCliff, 0, 0);
    
    if (!ground)
    {
        y += ysp;
    }
    else
    {
        y = ground.y - 16;
        image_index = 0;
        groundType = true;
        state = 0;
    }
}
