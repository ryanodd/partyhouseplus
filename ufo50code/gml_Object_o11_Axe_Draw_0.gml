if (face == 1)
    draw_sprite_ext(sprite_index, image_index, floor(xx), floor(yy), face, 1, 0, c_white, 1);
else
    draw_sprite_ext(sprite_index, image_index, ceil(xx), ceil(yy), face, 1, 0, c_white, 1);
