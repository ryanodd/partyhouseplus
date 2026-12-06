if (speed > 0)
    speed -= 0.25;
else
    speed = 0;

zVel = approach(zVel, 4, 0.2);
z += zVel;

if (z >= 0)
{
    z = 0;
    
    if (abs(zVel) < 0.05)
        zVel = 0;
    else
        zVel = -zVel * 0.5;
}

if (x < (camera_get_view_x(view_get_camera(0)) - 32))
    instance_destroy();
else if (x > (camera_get_view_x(view_get_camera(0)) + 384 + 32))
    instance_destroy();

if (y < 80)
{
    y = 80;
    direction -= 90;
}
else if (y > 208)
{
    y = 208;
    direction += 90;
}
