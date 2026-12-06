t++;

if (t == 15)
    invincible = 0;

if (t >= 240)
    instance_destroy();

if (x < (camera_get_view_x(view_get_camera(0)) + 8) || x > ((camera_get_view_x(view_get_camera(0)) + 384) - 8) || y < (camera_get_view_y(view_get_camera(0)) + 8) || y > ((camera_get_view_y(view_get_camera(0)) + 216) - 8))
    instance_destroy();
