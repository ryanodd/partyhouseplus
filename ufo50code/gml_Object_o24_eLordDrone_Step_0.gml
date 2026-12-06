if (activeState == STATE_INACTIVE || activeState == STATE_FROZEN)
    exit;

if (state == 0)
{
    if (fdir == 1)
    {
        if (xsp < 0.5)
            xsp += acc;
    }
    else if (xsp > -0.5)
    {
        xsp -= acc;
    }
    
    xsp = clamp(xsp, -0.5, 0.5);
    
    if (t > 0)
    {
        t--;
    }
    else if (instance_exists(oPlayer))
    {
        if (abs(x - oPlayer.x) < 16)
        {
            t = 0;
            state++;
        }
    }
}
else if (state == 1)
{
    if (abs(xsp) > 0.01)
    {
        xsp *= 0.95;
        
        if (abs(xsp) <= 0.01)
            xsp = 0;
    }
    
    t++;
    
    if (t == 60)
    {
        image_speed = 1/3;
    }
    else if (t >= 90)
    {
        t = 0;
        instance_create(x, y + 20, o24_eBullet12);
        state++;
    }
}
else if (state == 2)
{
    if (t++ >= 60)
    {
        t = scrChoose(2, 4, 6) * 60;
        image_speed = 0;
        image_index = 0;
        state = 0;
    }
}

if (abs(xsp2) > 0.05)
{
    xsp2 *= 0.95;
    
    if (abs(xsp2) <= 0.05)
        xsp2 = 0;
}

if ((xsp + xsp2) != 0)
{
    scrMovX(xsp + xsp2);
    
    if (xx >= x2)
    {
        xx = x2;
        x = x2;
        fdir *= -1;
        xsp *= -1;
        xsp2 *= -1;
    }
    
    if (xx <= x1)
    {
        xx = x1;
        x = x1;
        fdir *= -1;
        xsp *= -1;
        xsp2 *= -1;
    }
}
