t++;

if (t == 4)
    image_index = 1;

if (!active)
{
    if (t >= 90)
    {
        t = 0;
        image_index = 0;
    }
}
else if (t >= 12)
{
    t = 0;
    image_index = 0;
}

if (tGhost > 0)
    tGhost--;
