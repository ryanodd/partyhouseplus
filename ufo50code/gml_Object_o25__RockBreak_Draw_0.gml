if (hp > 4)
    draw_sprite(sprite_index, 0, x, y);
else if (hp > 2)
    draw_sprite(sprite_index, 1, x, y);
else
    draw_sprite(sprite_index, 2, x, y);
