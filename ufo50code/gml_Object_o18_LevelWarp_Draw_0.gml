draw_sprite(sprite_index, completed, x, y);
scrSetFont(global.fontNoShadow);

if (level >= 0 && level < 10)
    str = "0" + string(level);
else
    str = string(level);

draw_text(x, y + 4, str);
scrSetFont(global.fontDefault);
