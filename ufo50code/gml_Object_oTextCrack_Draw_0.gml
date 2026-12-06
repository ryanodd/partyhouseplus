if (!instance_exists(oLibrary))
{
    instance_destroy();
    exit;
}

if (y > 248)
    exit;

if (style == 0)
{
    scrSetFont(global.fontCrackHeader);
    
    if (!positioned)
    {
        x = oLibrary.cracktroLeftX;
        positioned = true;
    }
    
    for (var i = 0; i < array_length(str); i++)
    {
        for (var j = 0; j < string_length(str[i]); j++)
        {
            var _drawX = true_round(x + (j * 8));
            var _drawY = true_round(y + cos(wave + j));
            draw_text(_drawX, _drawY, string_char_at(str[i], j + 1));
        }
    }
}
else if (style == 1)
{
    scrSetFont(global.fontCrackBig);
    draw_set_halign(fa_right);
    
    if (!positioned)
    {
        x = oLibrary.cracktroRightX;
        
        if (gnomeID == -1)
            x += 32;
        
        positioned = true;
    }
    
    for (var i = 0; i < array_length(str); i++)
        draw_text(x, y + (16 * i), str[i]);
    
    if (gnomeID > -1)
        draw_sprite(sCrackPortraits, gnomeID, x, y);
    
    draw_set_halign(fa_left);
}
else if (style == 2)
{
    scrSetFont(global.fontCrackSmall);
    draw_set_halign(fa_right);
    
    if (!positioned)
    {
        x = oLibrary.cracktroRightX + 16;
        positioned = true;
    }
    
    for (var i = 0; i < array_length(str); i++)
        draw_text(x, y + (8 * i), str[i]);
    
    draw_set_halign(fa_left);
}
else if (style == 3)
{
    if (!positioned)
    {
        x = oLibrary.cracktroLeftX;
        positioned = true;
    }
    
    draw_sprite(sMossmouth, 0, x, y);
}
else if (style == 4)
{
    scrSetFont(global.fontDefault);
    
    if (!positioned)
    {
        x = oLibrary.cracktroLeftX + 80;
        positioned = true;
    }
    
    var _watermarkY = 8;
    
    for (var i = 0; i < array_length(str); i++)
    {
        draw_text_ce(x, y + (8 * i), str[i], 2);
        
        if (str[i] != "")
            _watermarkY += 8;
    }
    
    scrSetFont(global.fontCrackBig);
    draw_text(x - 8, y + _watermarkY, "@");
}
