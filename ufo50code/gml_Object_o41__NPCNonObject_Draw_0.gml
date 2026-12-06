activeTimer++;
draw_sprite_ext(sprite_index, image_index, x, y, faceDirection, 1, 0, c_white, 1);

if (isFlickering)
    draw_sprite_ext(s41_UpArrow, floor(activeTimer / 16) % 2, x, y - sprite_yoffset - 8, 1, 1, 0, c_white, 1);
