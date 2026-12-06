if (!dFlash)
    draw_self();
else
    dFlash = false;

if (drawShadow)
    draw_sprite(s15_PlatShadow, 0, x, y + 16);
