if (p != -1)
{
    if (instance_exists(p))
    {
        var aDir = point_direction(x, y, p.x, p.y - 8);
        aDir = scrWrap(aDir, 360);
        
        if (angle_difference(direction, aDir) < 0)
            direction += 0.5;
        else
            direction -= 0.5;
        
        direction = clamp(direction, 225, 315);
    }
}

for (var i = 16; i > 0; i--)
{
    xt[i] = xt[i - 1];
    yt[i] = yt[i - 1];
}

xt[0] = x;
yt[0] = y;

if (speed > 1)
{
    speed *= 0.97;
    speed = max(speed, 1);
}

if ((t % 10) == 0)
{
    if (img == 0)
        img = 3;
    else
        img = 0;
}

if (t++ >= 240)
    instance_destroy();
