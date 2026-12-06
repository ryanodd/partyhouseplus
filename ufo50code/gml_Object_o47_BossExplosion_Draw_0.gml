if (!verify(o47_Control))
    exit;

if (!verify(o47_Player))
    exit;

var _drawMissResults = false;

if (drawwhite)
{
    var _c = 16777215;
    var _finalrech = round(rech / 8) * 8;
    var _finalrecw = round(recw / 8) * 8;
    draw_rectangle_color(x - _finalrecw, y - _finalrech, x + _finalrecw, y + _finalrech, _c, _c, _c, _c, false);
}

if (state >= 1)
{
    var _sprite;
    
    if (state < 10)
        _sprite = s47_DitherBlack;
    else
        _sprite = s47_DitherWhite;
    
    for (var i = 0; i <= room_width; i += 8)
    {
        for (var j = 0; j <= room_height; j += 8)
            draw_sprite(_sprite, clamp(ditherindex, 0, 7), i, j);
    }
}

if (state == 1)
{
    if (statetimer < 540)
    {
        if (statetimer >= 180)
            draw_text_ce(camera_get_view_x(view_get_camera(0)) + 192, 48, scrStringVal("stage_clear", o47_Control.level + 1), 4);
        
        if (statetimer > 300)
            draw_text_ce(camera_get_view_x(view_get_camera(0)) + 192, 72, scrStringVal("score_x", levelscore), 4);
    }
    
    if (statetimer >= 360)
    {
        if (!misstimes)
        {
            var text = scrString("no_lives_lost");
            _drawMissResults = true;
        }
        else
        {
            draw_text_ce(room_width / 2, 88, scrStringVal("x_lives_lost", misstimes), 4);
        }
    }
}

if (state == 12)
{
    draw_text_ce(room_width / 2, 48, scrString("final_stage_clear"), 4);
    
    if (statetimer >= 120)
        draw_text_ce(camera_get_view_x(view_get_camera(0)) + 192, 72, scrStringVal("score_x", levelscore), 4);
    
    if (statetimer >= 180)
    {
        if (!misstimes)
        {
            var text = scrString("no_lives_lost");
            _drawMissResults = true;
        }
        else
        {
            draw_text_ce(room_width / 2, 88, scrStringVal("x_lives_lost", misstimes), 4);
        }
    }
}

if (state == 13)
{
    if (statetimer < 660)
    {
        if (statetimer >= 60)
            scrStringDrawCE(room_width / 2, 48, "total_result", 4);
        
        if (statetimer >= 240)
            draw_text_ce(camera_get_view_x(view_get_camera(0)) + 192, 72, scrStringVal("score_x", oPlayer.pscore), 4);
        
        if (statetimer > 360)
        {
            if (oPlayer.totalmiss == 0)
            {
                var text = scrStringVal("x_lives_left", oPlayer.credit);
                _drawMissResults = true;
            }
            else
            {
                var text = scrStringVal("x_lives_left", oPlayer.credit);
                draw_text_ce(room_width / 2, 88, text, 4);
            }
        }
    }
}

if (_drawMissResults)
{
    time++;
    var textwobblespeed = 10;
    var textwobbleheight = 2;
    var texttimedifference = 8;
    var text = string_even(text, 3);
    var textnum = string_length(text);
    var textx = (room_width / 2) - (string_width(text) / 2);
    
    for (var i = 1; i <= textnum; i++)
    {
        var letter = string_char_at(text, i);
        var _x = (textx - 4) + (i * 8);
        var _ysin = sin((time + 16 + (i * texttimedifference)) / textwobblespeed) * textwobbleheight;
        var _y = round(88 + _ysin);
        draw_text_centered(_x, _y, letter, 8);
    }
}
