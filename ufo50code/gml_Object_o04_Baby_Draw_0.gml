gpu_set_fog(true, c_black, 0, 0);
draw_sprite_ext(sprite_index, image_index, x + 1, y + 1, image_xscale, image_yscale, image_angle, c_white, 1);
gpu_set_fog(false, c_black, 0, 0);

if ((floor(flickerTimer / 8) % 2) == 1)
    draw_sprite_ext(s04_BabyChange, 0, x, y, 1, 1, image_angle, c_white, 1);
else
    draw_self();
