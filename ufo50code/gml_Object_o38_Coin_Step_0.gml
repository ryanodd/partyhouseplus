if (dly > 0)
{
    dly--;
}
else if (state < 10 && instance_exists(oPlayer))
{
    if (point_distance(x, y, oPlayer.x, oPlayer.y) < (40 * (size + 1)))
    {
        image_speed = 0.5;
        flash = 2;
        state = 10;
    }
}

if (state == 0)
{
    if (place_meeting(x, y, oBlockPar))
    {
        instance_destroy();
        exit;
    }
    
    if (abs(xsp) > 0.1)
        xsp *= 0.99;
    else
        xsp = 0;
    
    if (!place_meeting(x + xsp, y, oBlockPar))
        x += xsp;
    else
        xsp *= -0.8;
    
    ysp += 0.05;
    ysp = min(ysp, 3);
    
    if (!place_meeting(x, y + ysp, oBlockPar))
    {
        y += ysp;
    }
    else if (ysp < 0)
    {
        ysp = 0.1;
    }
    else
    {
        if (firstBounce)
        {
            with (o38_Mas)
                scrSfx(soundCoinBounce, 25);
            
            firstBounce = false;
        }
        
        y = floor(y);
        var _safety = 0;
        
        while (!place_meeting(x, y + 1, oBlockPar))
        {
            y++;
            
            if (_safety++ >= 10)
                break;
        }
        
        ysp *= -0.5;
        
        if (abs(ysp) < 0.2)
            state = 1;
    }
}
else if (state == 10)
{
    if (instance_exists(oPlayer))
    {
        if (x > oPlayer.x)
        {
            if (xsp > 0)
                xsp *= 0.7;
            
            xsp -= 0.15;
        }
        else
        {
            if (xsp < 0)
                xsp *= 0.7;
            
            xsp += 0.15;
        }
        
        if (y > oPlayer.y)
        {
            if (ysp > 0)
                ysp *= 0.7;
            
            ysp -= 0.15;
        }
        else
        {
            if (ysp < 0)
                ysp *= 0.7;
            
            ysp += 0.15;
        }
        
        x += xsp;
        y += ysp;
    }
    else
    {
        state = 20;
    }
}

if (t++ == 270)
    instance_destroy();

if (!scrOnScreenEx(64))
    instance_destroy();
