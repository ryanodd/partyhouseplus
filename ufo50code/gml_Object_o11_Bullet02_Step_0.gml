if (t++ >= 8)
{
    t = 0;
    
    if (blink == 0)
        blink = 1;
    else
        blink = 0;
}

if (y >= (target - 20))
{
    if (abs(direction - 180) > 1)
    {
        direction = lerp(direction, 180, 0.1);
    }
    else
    {
        direction = 180;
        
        if (abs(y - target) > 1)
            y = lerp(y, target, 0.1);
        else
            y = target;
    }
}

if (speed > (2/3))
{
    speed *= 0.992;
    speed = max(speed, 2/3);
}

if (direction > 45)
{
    if (direction < 22.5)
    {
        rot = 0;
        img = 0;
    }
    else if (direction < 67.5)
    {
        rot = 0;
        img = 2;
    }
    else if (direction < 112.5)
    {
        rot = 90;
        img = 0;
    }
    else if (direction < 157.5)
    {
        rot = 90;
        img = 2;
    }
    else if (direction < 202.5)
    {
        rot = 180;
        img = 0;
    }
    else if (direction < 247.5)
    {
        rot = 180;
        img = 2;
    }
    else if (direction < 292.5)
    {
        rot = 270;
        img = 0;
    }
    else if (direction < 337.5)
    {
        rot = 270;
        img = 2;
    }
    else
    {
        rot = 0;
        img = 0;
    }
}

if (x < (camera_get_view_x(view_get_camera(0)) + 64 + 8))
    instance_destroy();
