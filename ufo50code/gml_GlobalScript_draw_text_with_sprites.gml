function draw_text_with_sprites()
{
    var getString = argument[2];
    var xx = argument[0];
    var yy = argument[1];
    
    for (var pos = 1; pos <= string_length(getString); pos++)
    {
        var cc = string_char_at(getString, pos);
        
        if (cc == "*")
        {
            if (sprite_exists(argument[3]))
                draw_sprite(argument[3], argument[4], xx, yy);
            else
                draw_text(xx, yy, " ");
        }
        else if (cc == "@" && argument_count > 5)
        {
            if (sprite_exists(argument[5]))
                draw_sprite(argument[5], argument[6], xx, yy);
            else
                draw_text(xx, yy, " ");
        }
        else
        {
            draw_text(xx, yy, cc);
        }
        
        xx += 8;
    }
    
    return true;
}
