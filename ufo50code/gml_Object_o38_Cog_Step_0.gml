if (state == 0)
{
    y += (dir * 0.125);
    
    if (t++ == 64)
    {
        t = 0;
        state++;
    }
}
else if (state == 1)
{
    if (t++ == 60)
    {
        t = 0;
        state++;
    }
}
else if (state == 2)
{
    y -= (dir * 0.125);
    
    if (t++ == 64)
        instance_destroy();
}
