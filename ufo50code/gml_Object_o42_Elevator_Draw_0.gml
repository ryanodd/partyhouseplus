if (inElevator)
{
    draw_set_color(global.palette[16]);
    draw_line(x, 7, x, y - 16);
    draw_line(x, y + 14, x, 191);
    draw_set_color(global.palette[8]);
    draw_line(x - 1, 7, x - 1, y - 16);
    draw_line(x - 1, y + 14, x - 1, 191);
}

event_inherited();
