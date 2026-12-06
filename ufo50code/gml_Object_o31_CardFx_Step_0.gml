t++;

if ((t % 3) == 0)
    y--;

if ((t % 2) == 0)
{
    if (t < 60)
    {
        if (step < 6)
            step++;
    }
    else if (step > 0)
    {
        step--;
    }
    else
    {
        instance_destroy();
    }
}
