if (tt == 2)
    draw_sprite_ext(sprite_index, 2, round(x) - (8 * face), round(y), face, 1, 0, c_white, 1);
else if (tt == 1)
    draw_sprite_ext(sprite_index, 1, round(x) - (4 * face), round(y), face, 1, 0, c_white, 1);

draw_sprite_ext(sprite_index, 0, round(x), round(y), face, 1, 0, c_white, 1);
