if (state == 0)
{
    if (t++ == floor(60 / loopP))
    {
        t = 0;
        
        if (position_meeting(x, y - 16, oCliff))
            yDir = 1;
        else if (position_meeting(x, y + 16, oCliff))
            yDir = -1;
        else if (scrIRandomRange(0, 1) == 0)
            yDir = -1;
        else if (y < 160)
            yDir = 1;
        else
            yDir = -1;
        
        state++;
    }
}
else if (state == 1)
{
    if (step < (32 / loopP))
    {
        y += (yDir * loopP);
        step++;
    }
    else
    {
        step = 0;
        state = 0;
    }
}
