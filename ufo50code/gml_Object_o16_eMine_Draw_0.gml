if (dir == 0)
    draw_self();
else if (dir == 90)
    draw_sprite_ext(sprite_index, image_index, x, y + 16, 1, 1, dir, c_white, 1);
else if (dir == 180)
    draw_sprite_ext(sprite_index, image_index, x + 16, y + 16, 1, 1, dir, c_white, 1);
else
    draw_sprite_ext(sprite_index, image_index, x + 16, y, 1, 1, dir, c_white, 1);
