if (vspeed < 2)
    vspeed += 0.1;

if (t > 0)
    t--;

if (x < camera_get_view_x(view_get_camera(0)) || x > (camera_get_view_x(view_get_camera(0)) + 384) || y > (camera_get_view_y(view_get_camera(0)) + 216))
    instance_destroy();
