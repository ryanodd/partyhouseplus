if (faceDir == LEFT)
    direction = 180;
else
    direction = 0;

if (zVel < 4)
    zVel += 0.2;

z += zVel;

if (z >= 0)
{
    z = 0;
    
    if (abs(zVel) < 0.05)
        zVel = 0;
    else
        zVel = -zVel * 0.8;
    
    speed *= 0.5;
}

if (abs(zVel) < 0.05)
    zVel = 0;

if (x < (camera_get_view_x(view_get_camera(0)) - 32))
    instance_destroy();
else if (x > (camera_get_view_x(view_get_camera(0)) + 384 + 32))
    instance_destroy();
