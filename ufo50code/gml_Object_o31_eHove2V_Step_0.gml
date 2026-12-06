event_inherited();

if (state == 0)
{
    if (dir == 270)
    {
        if (yy >= (ys + 32))
        {
            yy = ys + 32;
            spd = 0;
            state++;
        }
    }
    else if (dir == 90)
    {
        if (yy <= (ys - 32))
        {
            yy = ys - 32;
            spd = 0;
            state++;
        }
    }
}
else if (state == 1)
{
    if (t++ >= 20)
    {
        t = 0;
        dir = scrWrap(dir + 180, 360);
        spd = 1;
        state = 0;
    }
}
