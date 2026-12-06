if (tBlink++ >= 150)
    tBlink = 0;

depth = (camera_get_view_y(view_get_camera(0)) + 216) - y - 12;
