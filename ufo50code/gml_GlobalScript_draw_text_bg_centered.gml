function draw_text_bg_centered(arg0, arg1, arg2, arg3, arg4, arg5, arg6)
{
    var numChars = string_length(arg2);
    var oldColor = draw_get_color();
    var pixelWidth = numChars * arg4;
    var startX = arg0 - floor(pixelWidth / 2);
    
    for (var q = 1; q <= numChars; q++)
    {
        var c = string_char_at(arg2, q);
        
        if (c != " " || !arg6)
        {
            draw_set_color(arg3);
            draw_rectangle(startX + ((q - 1) * arg4), arg1, (startX + (q * arg4)) - 1, (arg1 + arg5) - 1, false);
        }
    }
    
    draw_set_color(oldColor);
    draw_text(startX, arg1, arg2);
}
