if (state == 1)
    draw_sprite(sprite_index, image_index, x, 168);
else if (state > 1)
    draw_sprite_ext(sprite_index, image_index, x, y, face, 1, 0, c_white, 1);
