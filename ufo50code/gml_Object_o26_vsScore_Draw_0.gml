draw_self();
scrSetFont(global.fontDigital);
draw_set_colour(c_white);

if (myScore < 10)
    scoreDraw = "0" + string(myScore);
else
    scoreDraw = string(myScore);

draw_text(x + 3, y + 5, scoreDraw);
scrSetFont(global.fontDefault);
