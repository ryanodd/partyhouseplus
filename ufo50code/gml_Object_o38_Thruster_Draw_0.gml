if (dir == 0)
    draw_self();
else if (dir == 90)
    draw_sprite_ext(sprite_index, image_index, x, y + 16, 1, 1, 90, c_white, 1);
else if (dir == 180)
    draw_sprite_ext(sprite_index, image_index, x + 16, y, -1, 1, 0, c_white, 1);
else if (dir == 270)
    draw_sprite_ext(sprite_index, image_index, x, y, -1, 1, 90, c_white, 1);
