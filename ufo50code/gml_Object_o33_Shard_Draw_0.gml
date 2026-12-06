gpu_set_fog(true, c_black, 0, 0);
draw_sprite_ext(sprite_index, image_index, round(x), round(y), 1, 1, image_angle, c_white, 1);
gpu_set_fog(false, c_black, 0, 0);
draw_sprite_ext(sprite_index, image_index, round(x), round(y - height), 1, 1, image_angle, c_white, 1);
