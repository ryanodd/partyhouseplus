if (t < 60)
{
    for (var i = 0; i < step; i++)
    {
        var c = string_char_at(text, i + 1);
        draw_text((x - 24) + (8 * i), y, c);
    }
}
else
{
    var s = 6 - step;
    
    for (var i = s; i < 6; i++)
    {
        var c = string_char_at(text, i + 1);
        draw_text((x - 24) + (8 * i), y, c);
    }
}
