if (state == 0)
{
    if (z < 16)
        zsp *= brakeRate;
    
    z -= zsp;
    
    if (z <= 0)
    {
        z = 0;
        state++;
    }
}
else if (state == 1)
{
    if (t++ == wait)
    {
        t = 0;
        ySpeed = 0;
        
        if (y < 64)
            yDir = -1;
        else
            yDir = 1;
        
        state++;
    }
}
else if (state == 2)
{
    ySpeed += (yDir * 0.2);
    y += ySpeed;
    
    if (y < -64 || y > (room_height + 64))
    {
        instance_destroy();
        exit;
    }
}

event_inherited();
