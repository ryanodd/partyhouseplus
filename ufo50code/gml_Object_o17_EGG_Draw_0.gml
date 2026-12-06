if (t == 0 && y > camera_get_view_y(view_get_camera(0)))
    draw_sprite(sprite_index, image_index, round(x), round(y));
