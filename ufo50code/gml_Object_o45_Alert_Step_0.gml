speed = max(speed - 2, 0);
y = clamp(y, camera_get_view_y(view_get_camera(0)) + 8, (camera_get_view_y(view_get_camera(0)) + 216) - 8);
