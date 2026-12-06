draw_sprite(s47_Coin, coinindex, x, y);

if (hitstun)
{
    var _x = x + scrIRandomRange(-2, 2);
    var _y = y + scrIRandomRange(-2, 2);
    scrSpriteColored(sprite_index, image_index, _x, _y, 1, 1, 16777215);
}
else
{
    draw_self();
}

if (starting)
{
    draw_set_valign(fa_middle);
    var textwobblespeed = 10;
    var textwobbleheight = 2;
    var texttimedifference = 8;
    var text = scrString("level_name_bonus");
    var textnum = string_length(text);
    var textx = (room_width / 2) - (string_width(text) / 2);
    
    for (var i = 1; i <= textnum; i++)
    {
        var letter = string_char_at(text, i);
        var _x = textx + ((i - 1) * 8);
        var _ysin = sin((time + 16 + (i * texttimedifference)) / textwobblespeed) * textwobbleheight;
        var _y = round(((room_height / 2) - 24) + _ysin);
        draw_text(_x, _y, letter);
    }
    
    if (time > 60)
    {
        textwobbleheight = 0;
        text = scrString("bonus_explanation");
        textnum = string_length(text);
        textx = (room_width / 2) - (string_width(text) / 2);
        
        for (var i = 1; i <= textnum; i++)
        {
            var letter = string_char_at(text, i);
            var _x = textx + ((i - 1) * 8);
            var _ysin = sin((time + (i * texttimedifference)) / textwobblespeed) * textwobbleheight;
            var _y = round(((room_height / 2) - 8) + _ysin);
            draw_text(_x, _y, letter);
        }
    }
    
    draw_set_valign(fa_top);
}
