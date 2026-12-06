gpu_set_fog(true, c_white, 0, 0);

if (image_xscale == 1)
    draw_sprite_part_ext(sprite_index, image_index, 0, 0, 31, timer, x - 16, y - 16, image_xscale, 1, c_white, 1);
else
    draw_sprite_part_ext(sprite_index, image_index, 0, 0, 31, timer, x + 16, y - 16, image_xscale, 1, c_white, 1);

gpu_set_fog(false, c_white, 0, 0);
