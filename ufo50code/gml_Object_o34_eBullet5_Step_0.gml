speed *= 1.1;

if (x < camera_get_view_x(view_get_camera(0)) || x > (camera_get_view_x(view_get_camera(0)) + 384))
    instance_destroy();
