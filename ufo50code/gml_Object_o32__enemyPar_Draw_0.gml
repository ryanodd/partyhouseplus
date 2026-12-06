if (!drawSelf)
    exit;

scr32_DrawWrapped(sprite_index, image_index, x, y, 1, 1, camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)));
