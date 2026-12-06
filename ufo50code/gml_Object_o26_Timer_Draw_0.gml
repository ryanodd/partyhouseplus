draw_self();
scrSetFont(global.fontDigital);
draw_set_colour(c_white);

if (time < 10)
    timeDraw = "0" + string(time);
else
    timeDraw = string(time);

draw_text(x + 3, y + 5, timeDraw);
scrSetFont(global.fontDefault);
