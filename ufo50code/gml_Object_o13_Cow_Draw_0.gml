event_inherited();

if (faceDirection == LEFT)
    draw_self();
else
    draw_sprite_ext(sprite_index, image_index, x + 48, y, -1, 1, 0, c_white, 1);
