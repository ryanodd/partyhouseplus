if (state == 0)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        state = 1;
        miscCount = 120;
        alarm[0] = 1;
    }
}
else if (state == 1)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        state = 0;
        miscCount = 240;
    }
}
