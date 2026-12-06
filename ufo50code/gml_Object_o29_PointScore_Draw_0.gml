draw_set_color(global.palette[3]);
scrSetFont(global.fontDefault);

if (value < 3)
    draw_text(x - 4, y - 4, string(value));

if (value == 3)
    draw_sprite(s29_ExtraLives, 0, x - 8, y - 8);
