if (state == 0)
{
    if (t-- <= 0)
    {
        t = 0;
        speed = 3;
        visible = true;
        state++;
    }
}
else if (state == 1)
{
    speed *= 0.8;
    
    if (t++ == 20)
        instance_destroy();
}
