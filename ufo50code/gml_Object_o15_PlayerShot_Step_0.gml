image_angle = direction;

if (y < (camera_get_view_y(view_get_camera(0)) + 16) || y > ((camera_get_view_y(view_get_camera(0)) + 216) - 16))
{
    fxer = false;
    instance_destroy();
}

if (t++ == 25)
    instance_destroy();
