t++;

if ((t % 3) == 0)
{
    t = 0;
    
    if (img == 0)
        img = 1;
    else
        img = 0;
}

if (t >= 120)
    instance_destroy();
