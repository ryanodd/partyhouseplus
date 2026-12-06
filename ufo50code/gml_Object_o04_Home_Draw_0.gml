draw_self();

if (timer)
    draw_sprite(s04_Arrow, floor(timer / 8) % 4, x, y - 16);
