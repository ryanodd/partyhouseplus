event_inherited();
draw_sprite_ext(sprite_index, image_index, x, y, faceDirection, 1, 0, c_white, 1);

if (hasShell && (floor(timer / 8) % 2) == 0 && timer < 48)
    draw_sprite(s21_FallingShell, 0, x - (faceDirection * 8), y - 2);
