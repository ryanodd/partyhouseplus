if ((hp < 1 && speed == 0) || (sleepCount > 0 && speed == 0))
    depth = (camera_get_view_y(view_get_camera(0)) + 216) - y;
else
    depth = (camera_get_view_y(view_get_camera(0)) + 216) - y - 8;
