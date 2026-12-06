draw_self();
scrSetFont(global.fontNoShadow);
draw_set_color(global.palette[20]);

if (o09__Game.numPlayers == 1)
    draw_text(x + 6, y + 22, string(o09__Game.waveBest));
else
    draw_text(x + 6, y + 22, string(o09__Game.waveBest2P));

draw_set_color(global.palette[0]);
scrSetFont(global.fontDefault);
