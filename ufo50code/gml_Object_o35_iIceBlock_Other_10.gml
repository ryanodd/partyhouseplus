duration = clamp(duration - 1, 0, 1);
used = true;

if (duration == 1)
    scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "env_ice_block_hit");
else
    scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "env_ice_block_break");
