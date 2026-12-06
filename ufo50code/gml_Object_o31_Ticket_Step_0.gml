if (state == 1)
{
    if (t > 0)
    {
        t--;
    }
    else
    {
        ysin = scrWrap(ysin + 3, 360);
        yy += (dsin(ysin) * 0.25);
        y = floor(yy);
    }
}
