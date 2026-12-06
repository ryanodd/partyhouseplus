if (atRest)
    draw_sprite(sprite_index, 2, x, y - z - 4);
else if (zVel > 0)
    draw_sprite(sprite_index, 0, x, y - z - 4);
else
    draw_sprite(sprite_index, 1, x, y - z - 4);
