if (delay == 0)
{
    active = true;
    image_speed = 1;
    visible = true;
}

delay--;

if (faceDir == LEFT)
    direction = 180;
else
    direction = 0;

if (x < (camera_get_view_x(view_get_camera(0)) - 32))
    instance_destroy();
else if (x > (camera_get_view_x(view_get_camera(0)) + 384 + 32))
    instance_destroy();
