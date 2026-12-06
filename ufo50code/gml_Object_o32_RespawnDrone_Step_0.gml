if (vspeed > -8)
    vspeed -= 0.1;

if (y < 16 || y < (camera_get_view_y(view_get_camera(0)) - 16))
    instance_destroy();
