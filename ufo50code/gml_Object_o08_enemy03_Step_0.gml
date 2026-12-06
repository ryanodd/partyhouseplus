if (state == 0)
{
    bCount = 0;
    z -= 0.4;
    
    if (z <= 0)
    {
        z = 0;
        state++;
    }
}

if (dir == -1)
{
    if (y > 16)
    {
        y -= 2;
    }
    else if (bCount < 1)
    {
        bCount++;
        y = 16;
        dir = 1;
    }
    else
    {
        y -= 2;
    }
}
else if (y < (room_height - 16))
{
    y += 2;
}
else if (bCount < 1)
{
    bCount++;
    y = room_height - 16;
    dir = -1;
}
else
{
    y += 2;
}

if (y < -128 || y > (room_height + 128))
{
    instance_destroy();
    exit;
}

event_inherited();
