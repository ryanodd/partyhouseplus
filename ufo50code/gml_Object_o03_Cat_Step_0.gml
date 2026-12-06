if (phase == 0)
{
    if (t < 3600)
    {
        t++;
    }
    else
    {
        t = 0;
        phase = 1;
    }
}
else if (phase == 1)
{
    if (y > yy)
    {
        y -= 0.5;
    }
    else
    {
        y = yy;
        phase = 2;
    }
}
