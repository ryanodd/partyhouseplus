if (!active)
    exit;

if (state == 0)
{
    if (face == 1)
    {
        if (xsp < spdMax)
            xsp += acc;
        
        if (x >= xRight)
            face = -1;
    }
    else
    {
        if (xsp > -spdMax)
            xsp -= acc;
        
        if (x <= xLeft)
            face = 1;
    }
    
    xsp = clamp(xsp, -spdMax, spdMax);
    var p = scr11_playerfind(x, y + 8);
    
    if (p != -1)
    {
        if (abs(x - p.x) <= 24)
        {
            instance_create(x, y + 15, o11_Rock);
            state++;
        }
    }
}
else if (state == 1)
{
    if (face == 1)
    {
        if (xsp < (spdMax * 2))
            xsp += acc;
    }
    else if (xsp > -(spdMax * 2))
    {
        xsp -= acc;
    }
    
    xsp = clamp(xsp, -spdMax * 2, spdMax * 2);
    
    if (!scrOnScreenEx(0))
        instance_destroy();
}

xx += xsp;

if (face == 1)
    x = floor(xx);
else
    x = ceil(xx);

sine += 3;
sine = scrWrap(sine, 360);
ysin += (dsin(sine) * 0.1);
y = floor(yy + ysin);
