if (atRest)
    instance_destroy();

if (zVel > -4)
    zVel -= grav;

z += zVel;

if (z <= 0)
{
    speed = approach(speed, 0, 0.5);
    
    if (abs(zVel) < 1)
    {
        z = 0;
        zVel = 0;
        atRest = true;
    }
    else
    {
        zVel = -zVel * 0.5;
    }
}

depth = (camera_get_view_y(view_get_camera(0)) + 216) - y;

if (!scrOnScreenEx(0))
    instance_destroy();
