if (level == 0)
    draw_sprite(sprite_index, 4, x, y);
else if (level == 11 && o44__Game.level[7] > 0)
    draw_sprite(sprite_index, 4, x, y);
else if (level != 11 && level != 12)
    draw_sprite(sprite_index, winState, x, y);
