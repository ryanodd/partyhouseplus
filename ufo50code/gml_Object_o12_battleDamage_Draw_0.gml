if (type == 1)
    draw_set_colour(#63B31D);

if (small)
    scrSetFont(global.fontThinOutline);
else
    scrSetFont(global.fontTall);

if (type == 0 && val == 0)
    draw_text(x, y, "MISS");
else
    draw_text(x, y, string(val));

scrSetFont(global.fontGrimstone);
draw_set_colour(c_white);
