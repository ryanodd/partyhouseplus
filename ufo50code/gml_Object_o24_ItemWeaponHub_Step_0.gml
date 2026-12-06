if (spread < 24)
{
    spread++;
    spread = min(spread, 24);
}

if (spin > 2)
{
    spin *= 0.96;
    spin = max(spin, 2);
}

rot += (spin * spindir);
rot = scrWrap(rot, 360);

for (var i = 0; i < 3; i++)
{
    if (instance_exists(witem[i]))
    {
        witem[i].x = round(x + lengthdir_x(spread, rot + (120 * i)));
        witem[i].y = round(y + lengthdir_y(spread * 0.5, rot + (120 * i)));
    }
}

t++;

if (t == 60)
{
    for (var i = 0; i < 3; i++)
    {
        with (witem[i])
            canCollect = true;
    }
}

if (t >= 600)
{
    for (var i = 0; i < 3; i++)
    {
        with (witem[i])
            instance_destroy();
    }
    
    instance_destroy();
}
