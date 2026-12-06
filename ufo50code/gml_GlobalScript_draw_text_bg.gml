function draw_text_bg()
{
    var numChars = string_length(argument[2]);
    var oldColor = draw_get_color();
    
    for (var q = 1; q <= numChars; q++)
    {
        var c = string_char_at(argument[2], q);
        
        if (c != " " || !argument[6])
        {
            draw_set_color(argument[3]);
            
            if (argument_count < 8 || argument[7] == false)
                draw_rectangle(argument[0] + ((q - 1) * argument[4]), argument[1], (argument[0] + (q * argument[4])) - 1, (argument[1] + argument[5]) - 1, false);
            else
                draw_rectangle(argument[0] - ((q - 1) * argument[4]), argument[1], argument[0] - (q * argument[4]) - 1, (argument[1] + argument[5]) - 1, false);
        }
    }
    
    draw_set_color(oldColor);
    draw_text(argument[0], argument[1], argument[2]);
}
