if (speed < 4)
    speed += 0.1;

if (y > (camera_get_view_y(view_get_camera(0)) + 216 + 64))
    instance_destroy();
