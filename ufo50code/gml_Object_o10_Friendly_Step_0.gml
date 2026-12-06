if (!scrOnScreenEx(16))
{
    instance_destroy();
    exit;
}

if (type == 0)
{
    if (state == 0)
    {
        if (faceLeft)
            hspeed = approach(hspeed, -1, 0.05);
        else
            hspeed = approach(hspeed, 1, 0.05);
        
        if (moveCount-- <= 0)
            moveCount = moveCountMax * 6;
        
        if (moveCount < 60 && !place_meeting(x + (sign(hspeed) * 16), ystart + 16, obj_floor) && !place_meeting(x + (sign(hspeed) * 16), ystart - 16, obj_floor) && !place_meeting(x, ystart - 16, obj_floor) && !place_meeting(x, ystart + 16, obj_floor))
        {
            y = lerp(y, ystart + lengthdir_y(16, moveCount * 6), 0.2);
        }
        else
        {
            loopX = x + (hspeed * 6);
            y = approach(y, ystart, 1);
        }
        
        if (place_meeting(x + hspeed, y, obj_floor))
        {
            x = xprevious;
            
            repeat (abs(hspeed))
            {
                if (place_meeting(x + sign(hspeed), y, obj_floor))
                    x += sign(hspeed);
                else
                    break;
            }
            
            hspeed = 0;
            state = 1;
            moveCount = moveCountMax;
            faceLeft = !faceLeft;
        }
    }
    else if (state == 1)
    {
        y = ystart;
        
        if (moveCount-- <= 0)
        {
            hspeed = 0;
            
            if (place_meeting(x + 2, y, obj_floor))
            {
                hspeed = -3;
                faceLeft = true;
            }
            else if (place_meeting(x - 2, y, obj_floor))
            {
                hspeed = 3;
                faceLeft = false;
            }
            else
            {
                hspeed = scrChoose(-3, 3);
                faceLeft = hspeed < 0;
            }
            
            state = 0;
            moveCount = moveCountMax * 6;
        }
    }
    
    if (place_meeting(x, y, obj_floor))
    {
        hspeed = 0;
        x -= sign(x - xstart);
    }
    
    if (place_meeting(x, y + vspeed, obj_floor))
        vspeed = 0;
}
else if (type == 1 || type == 3)
{
    if (state == 0)
    {
        direction = scrIRandomRange(1, 360);
        speed = 1;
        state = 1;
    }
    else if (state == 1)
    {
        if (speed > 0)
        {
            speed -= 0.01;
        }
        else
        {
            miscCount = 60;
            state = 2;
        }
    }
    else if (state == 2)
    {
        if (miscCount > 0)
        {
            miscCount -= 1;
        }
        else
        {
            direction = scrIRandomRange(1, 360);
            speed = 1;
            state = 1;
        }
    }
    
    if (place_meeting(x + hspeed, y, obj_floor))
        hspeed = 0;
    
    if (place_meeting(x, y + vspeed, obj_floor))
        vspeed = 0;
}
else if (type == 2)
{
    animTimer = 20;
    
    if (place_meeting(x, y + 1, obj_floor))
    {
        vspeed = 0;
        
        if (hspeed == 0)
        {
            if (rand(1, 2) == 1)
                hspeed = -0.2;
            else
                hspeed = 0.2;
        }
        else if (place_meeting(x + hspeed, y, obj_floor))
        {
            hspeed *= -1;
        }
    }
    else
    {
        vspeed = 0.5;
    }
}
