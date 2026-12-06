draw_sprite(sprite_index, image_index, x, y);
scrSetFont(global.fontFancyShort);
draw_set_color(global.palette[17]);
draw_text(x + 8, y + 8, "CONGRATULATIONS");
scrFontDefault();
