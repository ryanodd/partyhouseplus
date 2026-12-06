if (state == 0)
{
    if (t++ >= 10)
    {
        t = 0;
        gravity = 0.05;
        direction = scrRandomRange(45, 135);
        speed = 1.25;
        state = 1;
    }
}
else if (state == 1)
{
    flashing++;
    
    if (flashing > 2)
        flashing = -2;
    
    if (t++ >= 30)
        instance_destroy();
}
