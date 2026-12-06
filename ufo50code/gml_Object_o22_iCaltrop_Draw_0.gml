draw_sprite(s22_ShadowSmall, 0, x, y);

if (faceDir == RIGHT)
    draw_sprite(sprite_index, 0, x, y + z);
else if (faceDir == LEFT)
    draw_sprite(sprite_index, 1, x, y + z);
