if (faceLeft)
    draw_sprite_ext(sprite_index, image_index, x + xs + 2, y, -1, 1, 0, c_white, 1);
else
    draw_sprite_ext(sprite_index, image_index, (x + xs) - 2, y, 1, 1, 0, c_white, 1);
