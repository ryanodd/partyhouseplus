depth = (camera_get_view_y(view_get_camera(0)) + 216) - y - 8;

if (hp < 3)
    hurt = 1;

if (hp < 1)
    instance_destroy();
