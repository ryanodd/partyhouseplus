if (level == 0)
    depth = 10000;
else
    depth = (camera_get_view_y(view_get_camera(0)) + 216) - y - 18;
