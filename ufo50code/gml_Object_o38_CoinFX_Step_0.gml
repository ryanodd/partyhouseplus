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

if (t++ == 90)
    instance_destroy();

if (!scrOnScreenEx(0))
    instance_destroy();
