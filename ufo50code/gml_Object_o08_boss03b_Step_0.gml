if (state == 0)
{
    y += ysp;
    
    if (ysp < -2)
        ysp *= 0.93;
    else
        ysp = -2;
    
    if (y <= -256)
    {
        x = 16 + (sxpos * 32);
        y = -128;
        z = 0;
        state++;
    }
}
else if (state == 1)
{
    if (t++ == 30)
    {
        t = 0;
        state++;
    }
}
else if (state == 2)
{
    y += 3;
    
    if (y >= 192)
    {
        instance_destroy();
        exit;
    }
}

event_inherited();

if (tWarn++ >= 10)
    tWarn = 0;
