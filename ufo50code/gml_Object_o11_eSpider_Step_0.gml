if (!active)
    exit;

if (dHit)
{
    dHit = false;
    dangerous = false;
    invincible = 3;
    scrFX(s11_FxExpl, 0.5, x + xDieOffset, y + yDieOffset);
    tRevive = 0;
}

if (state == 0)
{
    if (ttime < buffer)
    {
        ttime++;
    }
    else
    {
        state = 1;
        ttime = 0;
    }
}

if (state == 1)
{
    if ((y + ysp) < yl)
    {
        y += ysp;
    }
    else
    {
        y = yl;
        state = 2;
    }
}

if (state == 2)
{
    if (ttime < buffer)
    {
        ttime++;
    }
    else
    {
        ttime = 0;
        state = 3;
    }
}

if (state == 3)
{
    if ((y - ysp) > yt)
    {
        y -= ysp;
    }
    else
    {
        y = yt;
        state = 0;
    }
}

if (tRevive >= 0)
{
    if (tRevive++ >= 180)
    {
        dangerous = true;
        invincible = 2;
        tRevive = -1;
    }
}
