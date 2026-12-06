if (!goal)
    draw_self();

scrSetFont(global.fontTall);
draw_text(x + 44, y + 4, string(goalNum));
scrSetFont(global.fontDefault);
