if (state == 0)
{
    if (t++ >= 110)
    {
        spear.y = y - (8 * dir);
        t = 0;
        state++;
    }
}
else if (state == 1)
{
    if (t++ >= 5)
    {
        t = 0;
        spear.y = y - (16 * dir);
        state++;
    }
}
else if (state == 2)
{
    if (t++ >= 40)
    {
        t = 0;
        spear.y = y - (8 * dir);
        state++;
    }
}
else if (state == 3)
{
    if (t++ >= 5)
    {
        t = 0;
        spear.y = y;
        state = 0;
    }
}
