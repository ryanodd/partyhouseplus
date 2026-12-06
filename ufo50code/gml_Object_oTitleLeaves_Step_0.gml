if (vspeed < 2)
    vspeed += 0.05;

if (y > (camera_get_view_y(view_get_camera(0)) + 216 + sprite_height))
    instance_destroy();
