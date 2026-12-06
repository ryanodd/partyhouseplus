if (state == 0)
{
    if (speed > 1.5)
    {
        speed *= 0.92;
    }
    else
    {
        speed = 1.5;
        state++;
    }
}
else if (state == 1)
{
    if (t++ == 150)
        state++;
}
else if (state == 2)
{
    if (speed > 0.1)
    {
        if (z == 0)
            speed *= 0.96;
    }
    else
    {
        instance_destroy();
        exit;
    }
}

if (zsp < 0.5)
    zsp += 0.005;

if ((z - zsp) > 0)
    z -= zsp;
else
    z = 0;

if (hspeed < 0)
{
    if (x < 8)
    {
        x = 8;
        hspeed *= -1;
    }
}
else if (x > (room_width - 8))
{
    x = room_width - 8;
    hspeed *= -1;
}

if (vspeed < 0)
{
    if (y < 8)
    {
        y = 8;
        vspeed *= -1;
    }
}
else if (y > (room_height - 8))
{
    y = room_height - 8;
    vspeed *= -1;
}

event_inherited();
tBlink++;
