event_inherited();

if (!active)
    exit;

if (state == 0)
{
    if (instance_exists(o38_Ufo))
    {
        if (point_distance(x, y, o38_Ufo.x, o38_Ufo.y) < 80)
            state++;
    }
}
else if (state == 1)
{
    if (t++ == 15)
    {
        with (o38_Mas)
            scrSfx(soundParasiteJump, 50, false, false);
        
        t = 0;
        xsp = 0;
        
        if (verify(o38_Ufo))
        {
            if (o38_Ufo.x < x)
                xsp -= 0.7;
            else
                xsp += 0.7;
        }
        
        ysp = -4;
        image_index = 1;
        state++;
    }
}
else if (state == 2)
{
    if (instance_exists(o38_Ufo))
    {
        if (abs(x - o38_Ufo.x) > 4 && y < o38_Ufo.y)
        {
            if (o38_Ufo.x < x)
                xsp -= 0.04;
            else
                xsp += 0.04;
        }
        else
        {
            xsp *= 0.98;
        }
        
        xsp = clamp(xsp, -1, 1);
    }
    else
    {
        xsp *= 0.98;
    }
    
    scrMovX(xsp);
    ysp += 0.1;
    ysp = clamp(ysp, -4, 0.5);
    
    if (!armed)
    {
        if (ysp > -0.5)
            image_speed = 0.2;
        
        if (image_index >= 3)
        {
            image_speed = 0;
            image_index = 3;
            armed = true;
        }
    }
    
    var ym = scrMovGrav(ysp);
    
    if (ym == 1)
    {
        ysp = 0;
    }
    else if (ym == 2)
    {
        image_index = 0;
        armed = false;
        state = 0;
        exit;
    }
    
    if (armed)
    {
        ufo = collision_rectangle(x - 14, y - 2, x + 14, y + 2, o38_Ufo, 0, 0);
        
        if (verify(ufo))
        {
            if (ufo.parasiteNum < 3)
            {
                with (o38_Mas)
                    scrSfx(soundParasiteAttach, 50);
                
                image_index = 4;
                
                with (ufo)
                    parasiteNum++;
                
                num = ufo.parasiteNum;
                x = -16;
                y = -16;
                xd = ufo.x;
                yd = ufo.y - 8;
                state = 10;
            }
        }
    }
}
