if (!operational)
    exit;

if (!init)
{
    xx = x + 8 + lengthdir_x(8, dir);
    yy = y + 8 + lengthdir_y(8, dir);
    init = true;
}

if (state == 0)
{
    if (t++ >= timer)
    {
        t = 0;
        state++;
    }
}
else if (state == 1)
{
    if (t++ >= 45)
    {
        t = 5;
        state++;
    }
}
else if (state == 2)
{
    if (t++ >= 6)
    {
        t = 0;
        var f = instance_create(xx, yy, o16_Fire);
        f.speed = 6;
        f.direction = dir;
        
        if (step++ == 12)
        {
            step = 0;
            state = 0;
        }
    }
}
