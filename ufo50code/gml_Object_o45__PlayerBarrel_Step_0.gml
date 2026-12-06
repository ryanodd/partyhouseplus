if (vspeed < 4)
    vspeed += 0.1;

if (abs(hspeed) > 0.2)
    hspeed = approach(hspeed, 0, 0.01);

if (x < (camera_get_view_x(view_get_camera(0)) - 16) || x > (camera_get_view_x(view_get_camera(0)) + 384 + 16))
    instance_destroy();
