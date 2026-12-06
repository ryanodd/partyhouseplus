draw_sprite(s45_Shadow, 0, x, y + 4);

if (state == 0 || speed == 0)
    draw_sprite(sprite_index, 0, x, y + z);
else
    draw_sprite(sprite_index, image_index, x, y + z);
