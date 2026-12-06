if (t < 1)
{
    t++;
}
else
{
    t = 0;
    
    if (step < 6)
        step++;
    else
        instance_destroy();
}
