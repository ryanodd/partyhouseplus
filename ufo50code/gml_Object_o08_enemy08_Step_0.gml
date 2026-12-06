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
    if (x > 16)
    {
        x -= 4;
    }
    else if (bCount < 1)
    {
        bCount++;
        x = 16;
        dir = 1;
    }
    else
    {
        x -= 4;
    }
}
else if (x < (room_width - 16))
{
    x += 4;
}
else if (bCount < 1)
{
    bCount++;
    x = room_width - 16;
    dir = -1;
}
else
{
    x += 4;
}

if (x < -192 || x > (room_width + 192))
{
    instance_destroy();
    exit;
}

event_inherited();
