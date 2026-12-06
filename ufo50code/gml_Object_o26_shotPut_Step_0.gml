if (vspeed < 4)
    vspeed += 0.1;

if (y > (camera_get_view_y(view_get_camera(0)) + 216 + 32))
    instance_destroy();
