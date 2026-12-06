var rot = floor(direction / 90) * 90;

if (tFlash < 4)
    draw_sprite_ext(sprite_index, image_index + 2, round(x), round(y), 1, 1, rot, c_white, 1);
else
    draw_sprite_ext(sprite_index, image_index, round(x), round(y), 1, 1, rot, c_white, 1);
