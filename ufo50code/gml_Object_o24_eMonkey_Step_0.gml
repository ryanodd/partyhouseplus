if (state == 0)
{
    ysp += 0.15;
    yy += ysp;
    y = ceil(yy);
    
    if (y >= ydrop)
    {
        y = ydrop;
        yy = y;
        sprite_index = s24_eMonkey;
        image_speed = 0;
        image_index = 0;
        t = 45;
        state = 10;
    }
}

if (state == 10)
{
    if (t-- <= 0)
    {
        t = 0;
        sprite_index = s24_eMonkeyRoll;
        image_speed = 0.25;
        dangerous = true;
        state++;
    }
}
else if (state == 11)
{
    if (rep == 1)
        rep = 2;
    else
        rep = 1;
    
    repeat (rep)
    {
        if (!place_meeting(x + face, y, oBlockPar) && (collision_point(x + (6 * face), y + 12, oBlockPar, 0, 0) || collision_point(x + (6 * face), y + 12, oCliff, 0, 0)))
            x += face;
        else
            face *= -1;
    }
    
    if ((x % 16) == 0)
    {
        rrand = max(rrand - 1, 0);
        
        if (rrand < 9 && scrIRandomRange(0, rrand) == 0)
        {
            t = scrChoose(60, 120);
            rrand = 11;
            
            if (scrIRandomRange(0, 1) == 0)
            {
                sprite_index = s24_eMonkey;
                image_index = 0;
                image_speed = 0;
                state = 10;
            }
            else
            {
                ysp = -2.5;
                yy = y;
                state = 12;
            }
        }
    }
}
else if (state == 12)
{
    if (place_meeting(x + face, y, oBlockPar))
        face *= -1;
    
    x += face;
    ysp += 0.1;
    ysp = min(ysp, 6);
    
    if (ysp < 0)
    {
        if (!place_meeting(x, yy + ysp, oBlockPar))
            yy += ysp;
        
        y = ceil(yy);
    }
    else
    {
        var ymove = false;
        
        if (!(place_meeting(x, yy + ysp, oBlockPar) || collision_rectangle(x - 8, yy + 12, x + 8, yy + 12 + ysp, oCliff, 0, 0)))
            ymove = true;
        
        if (collision_rectangle(x - 8, yy + 12, x + 8, yy + 12 + ysp, o24_mplat, 0, 0))
            ymove = true;
        
        if (ymove)
        {
            yy += ysp;
            y = floor(yy);
        }
        else
        {
            var safety = 0;
            y = floor(yy);
            
            while (!(place_meeting(x, y + 1, oBlockPar) || place_meeting(x, y + 1, oCliff)))
            {
                y++;
                
                if (safety++ >= 50)
                {
                    instance_destroy();
                    break;
                }
            }
            
            yy = y;
            state = 11;
        }
    }
}

if (!scrOnScreenEx(32))
    instance_destroy();
