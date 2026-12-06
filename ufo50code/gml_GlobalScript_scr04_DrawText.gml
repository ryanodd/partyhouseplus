function scr04_DrawText(arg0, arg1, arg2)
{
    var _str = string_trim(arg2);
    var currColor = draw_get_colour();
    draw_set_color(c_black);
    draw_rectangle(arg0, arg1, (arg0 + (string_length(_str) * 8)) - 1, arg1 + 7, false);
    draw_set_color(currColor);
    draw_text(arg0, arg1, _str);
    return true;
}
