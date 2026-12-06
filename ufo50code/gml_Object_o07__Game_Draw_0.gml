if (state == UnknownEnum.Value_4)
    exit;

if (tileFlicker > 1 || alarm[1] >= 0 || instance_exists(oDCut))
{
    draw_set_color(c_black);
    draw_rectangle(0, 0, room_width, room_height, 0);
    draw_set_color(c_white);
}

if (introPlaying != 0)
    draw_clear(c_black);

enum UnknownEnum
{
    Value_4 = 4
}
