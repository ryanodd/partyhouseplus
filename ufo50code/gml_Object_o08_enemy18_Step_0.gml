if (state == 0)
{
    if (zsp > -0.6)
        zsp *= 1.1;
    
    z += zsp;
    
    if (z <= 0)
    {
        z = 0;
        state++;
    }
}
else if (state == 1)
{
    if (t++ == 8)
        instance_destroy();
}

if (abs(x - xAim) > 1 || abs(y - yAim) > 1)
{
    x -= ((x - xAim) * 0.05);
    y -= ((y - yAim) * 0.05);
}
else
{
    x = xAim;
    y = yAim;
}

event_inherited();
