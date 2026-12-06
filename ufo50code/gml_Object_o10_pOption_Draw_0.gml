if (image_xscale == 1)
    draw_sprite_ext(sprite_index, ((image_angle / 45) * 2) + (floor(image_index) % 2), x, y, image_xscale, image_yscale, 0, c_white, 1);
else
    draw_sprite_ext(sprite_index, (16 - ((image_angle / 45) * 2)) + (floor(image_index) % 2), x, y, image_xscale, image_yscale, 0, c_white, 1);
