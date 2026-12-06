event_inherited();

if (state == 0)
{
    if (abs(xx - xstart) < xstop)
    {
        xsp += xaccl;
        
        if (abs(xsp) > xspmax)
            xsp = sign(xsp) * xspmax;
    }
    else
    {
        xsp *= 0.95;
        
        if (abs(xsp) < 1)
        {
            xsp = -1 * spawnSide;
            state = 1;
        }
    }
}
else if (state == 1)
{
    statetimer++;
    xsp *= 0.95;
    
    if (statetimer == 30)
        alarm[0] = 1;
    
    if (statetimer > 60)
        state = 2;
}
else if (state == 2)
{
    xsp *= 0.95;
}
else if (state == 3)
{
    xsp = approach(xsp, 2 * spawnSide, 0.05);
}

if (!hitstun)
{
    time += 0.05;
    ysp = approach(ysp, yspmax, ugrav);
    xx += xsp;
    yy += ysp;
    x = round(xx + (cos(time / 2) * 10));
    y = round(yy + (sin(time) * 10));
}
