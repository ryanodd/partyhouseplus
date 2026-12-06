if (state == 0)
{
    if (xsp2 < 0.05)
        xsp2 += 0.001;
    
    xsp -= (side * xsp2);
    
    if (z > 0)
    {
        z -= 0.5;
    }
    else
    {
        z = 0;
        state++;
    }
}
else if (state == 1)
{
    if (xsp2 < 0.05)
        xsp2 += 0.001;
    
    xsp -= (side * xsp2);
    
    if (side == -1)
        xsp = min(xsp, 0.5);
    else
        xsp = max(xsp, -0.5);
    
    x += xsp;
    
    if (yDly > 0)
    {
        yDly--;
    }
    else
    {
        if (instance_exists(oPlayer))
        {
            if (abs(y - oPlayer.y) > 12)
            {
                if (y > oPlayer.y)
                {
                    ysp -= 0.075;
                    
                    if (ysp < -1.5)
                        ysp = -1.5;
                }
                else if (y < oPlayer.y)
                {
                    ysp += 0.075;
                    
                    if (ysp > 1.5)
                        ysp = 1.5;
                }
            }
            else if (abs(ysp) > 0.1)
            {
                ysp *= 0.95;
            }
            else
            {
                ysp = 0;
            }
        }
        
        y += ysp;
    }
}

event_inherited();

if (z == 0)
{
    if (tThrust++ == 10)
    {
        tThrust = 0;
        instance_create(x - (16 * sign(xsp)), y, o08_Thruster);
    }
}
