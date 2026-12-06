if (rot == 270)
    draw_sprite_ext(sprite_index, image_index, x + 16, y, 1, 1, 270, c_white, 1);
else if (flip)
    draw_sprite_ext(sprite_index, image_index, x + 16, y, -1, 1, 0, c_white, 1);
else
    draw_self();
