if (team == 1)
    imageDirection = 1;

if (team == 2)
    imageDirection = -1;

gpu_set_fog(true, c_black, 0, 0);
draw_sprite_ext(sprite_index, image_index, x, y + 2, imageDirection, 1, imageAngle, c_white, 1);
gpu_set_fog(false, c_black, 0, 0);
draw_sprite_ext(sprite_index, image_index, x, y - zHeight, imageDirection, 1, imageAngle, c_white, 1);
