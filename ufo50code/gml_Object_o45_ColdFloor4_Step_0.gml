if (type == 1)
{
    direction = 180;
    speed = 16;
    
    if (x < (camera_get_view_x(view_get_camera(0)) - 64))
        instance_destroy();
}
