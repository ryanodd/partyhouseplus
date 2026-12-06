if (invincibility > 0)
    invincibility -= 1;

if (blink > 0)
    blink -= 1;

if (y > (camera_get_view_y(view_get_camera(0)) + 216 + 16) && vspeed > 0)
    y = camera_get_view_y(view_get_camera(0)) - 16;

if (y < (camera_get_view_y(view_get_camera(0)) - 16) && vspeed < 0)
    y = camera_get_view_y(view_get_camera(0)) + 216 + 16;
