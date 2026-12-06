if (verify(oTextBox))
    instance_destroy();

if (state == 0)
{
    if (speed > 0)
    {
        speed -= 0.1;
    }
    else
    {
        state = 1;
        alarm[0] = 60;
    }
}
else
{
    speed = 0;
}

if (zVel < 4)
    zVel += 0.2;

z += zVel;

if (z >= 0)
{
    z = 0;
    
    if (abs(zVel) < 0.05)
        zVel = 0;
    else
        zVel = -zVel * 0.5;
}

if (abs(zVel) < 0.05)
    zVel = 0;
