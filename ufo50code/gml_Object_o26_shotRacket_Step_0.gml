if (vspeed < 6)
    vspeed += 0.05;

if (hspeed < 0)
    image_xscale = -1;
else
    image_xscale = 1;

if (y > (camera_get_view_y(view_get_camera(0)) + 216))
    instance_destroy();
