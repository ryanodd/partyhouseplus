if (faceDir == LEFT)
    direction = 180;
else
    direction = 0;

lifeTimer += 0.01;

if (instance_number(o22_iCaltrop) > 2)
{
    var oldestCaltrop = -4;
    var longestLifespan = 0;
    
    with (o22_iCaltrop)
    {
        if (lifeTimer > longestLifespan)
        {
            longestLifespan = lifeTimer;
            oldestCaltrop = id;
        }
    }
    
    with (oldestCaltrop)
        instance_destroy();
}

if (zVel < 4)
    zVel += 0.2;

z += zVel;

if (z >= 0)
{
    z = 0;
    speed *= 0.25;
    
    if (abs(zVel) < 0.05)
        zVel = 0;
    else
        zVel = -zVel * 0.5;
}

if (abs(zVel) < 0.05)
    zVel = 0;

if (x < (camera_get_view_x(view_get_camera(0)) - 32))
    instance_destroy();
else if (x > (camera_get_view_x(view_get_camera(0)) + 384 + 32))
    instance_destroy();

depth = (camera_get_view_y(view_get_camera(0)) + 216) - y;
depth += 4;
