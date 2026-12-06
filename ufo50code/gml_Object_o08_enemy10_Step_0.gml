if (state == 0)
{
    if (tWarn++ >= 10)
        tWarn = 0;
    
    if (speed > 0.5)
        speed *= 0.975;
    else
        speed = 0.5;
    
    if (direction == 0 && x >= xStop)
    {
        x = xStop;
        speed = 0;
        state++;
    }
    else if (direction == 180 && x <= xStop)
    {
        x = xStop;
        speed = 0;
        state++;
    }
}
else if (state == 10)
{
    xWarp = x;
    yWarp = y;
    x = -64;
    y = -64;
    state = 11;
}
else if (state == 11)
{
    if (t++ == 60)
        instance_destroy();
}

event_inherited();
warnX = xP + (xStop - x);
depth = 1;

if (tSmile != -1)
{
    if (tSmile > 0)
    {
        tSmile--;
        image_index = 1;
    }
    else
    {
        tSmile = -1;
        image_index = 0;
    }
}
