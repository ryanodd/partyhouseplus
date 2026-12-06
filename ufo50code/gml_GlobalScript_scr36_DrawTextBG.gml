function scr36_DrawTextBG(arg0, arg1, arg2, arg3, arg4)
{
    scrSetFont(global.fontDefault);
    var numChars = string_length(arg2);
    var oldColor = draw_get_color();
    
    for (var q = 1; q <= numChars; q++)
    {
        var c = string_char_at(arg2, q);
        
        if (c != " " || !arg4)
        {
            draw_set_color(arg3);
            draw_rectangle(arg0 + ((q - 1) * arg4), arg1, (arg0 + (q * 8)) - 1, (arg1 + 8) - 1, false);
        }
    }
    
    draw_set_color(oldColor);
    draw_text(arg0, arg1 + 1, arg2);
}
