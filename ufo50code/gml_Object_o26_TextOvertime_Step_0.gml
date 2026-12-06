x += 2;

if (x > (camera_get_view_x(view_get_camera(0)) + 384))
    instance_destroy();
