if (skipping > 16)
    draw_sprite(sDCutSkip, min((skipping - 10) div 10, 4), (camera_get_view_x(view_get_camera(0)) + 384) - 32, (camera_get_view_y(view_get_camera(0)) + 216) - 8);
