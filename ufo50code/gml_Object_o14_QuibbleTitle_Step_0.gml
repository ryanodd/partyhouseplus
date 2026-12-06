if (tripCount)
{
    if (z >= 0)
    {
        if (zVel > 0)
            z = 0;
        
        zVel = 0;
        speed = approach(speed, 0, 0.01);
        
        if (state == STATE_RACING && speed == 0)
        {
            if (stunCount)
                stunCount--;
            else
                tripCount--;
        }
    }
    else
    {
        zVel = approach(zVel, 3, 0.1);
        z += zVel;
    }
}
else if (state == STATE_FINISHED)
{
    speed = approach(speed, 0, 0.001);
}
else if (state == STATE_STARTING)
{
    speed = 0;
}
else if (state == STATE_RACING)
{
    if (drugs)
    {
        if (changeDirCount > 0)
        {
            changeDirCount--;
        }
        else
        {
            direction = rand(-70, 70);
            changeDirCount = 100;
        }
    }
    else
    {
        direction = 0;
    }
    
    var spd = qSpeed / 100;
    
    if (spd < 0.1)
        spd = 0.1;
    
    speed = spd;
}

if (x > (camera_get_view_x(view_get_camera(0)) + 384 + 32))
    instance_destroy();
