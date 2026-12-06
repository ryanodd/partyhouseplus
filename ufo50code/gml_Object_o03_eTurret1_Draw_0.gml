if (!init)
    exit;

if (dir == 135)
    draw_self();
else if (dir == 45)
    draw_sprite_ext(sprite_index, image_index, x + 16, y, -1, 1, 0, c_white, 1);
else if (dir == 315)
    draw_sprite_ext(sprite_index, image_index, x + 16, y + 16, -1, -1, 0, c_white, 1);
else
    draw_sprite_ext(sprite_index, image_index, x, y + 16, 1, -1, 0, c_white, 1);
