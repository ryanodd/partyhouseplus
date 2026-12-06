if (state == 1)
    draw_sprite(s08_EndCut01, 3, x, y);
else if (state == 3)
    draw_sprite(s08_EndCut02, 4, x, y);
else if (state == 5)
    draw_sprite(s08_EndCut03, 4, x, y);
else if (state == 7)
    draw_sprite(s08_EndCut04, 16, x, y);
else
    draw_self();
