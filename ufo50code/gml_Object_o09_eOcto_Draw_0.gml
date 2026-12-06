if (state == 1)
    draw_sprite(sprite_index, 1, x, y);
else if (state == 2)
    draw_sprite(sprite_index, 2, x, y);
else if (state == 10 || hp < 1)
    draw_sprite(sprite_index, 3, x, y);
else if (hp < ceil(hpStart / 2))
    draw_sprite(sprite_index, 4, x, y);
else
    draw_sprite(sprite_index, 0, x, y);
