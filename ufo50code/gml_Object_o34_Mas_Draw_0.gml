var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));

if (state >= 60 && state < 70)
{
    draw_sprite(s34_Bonus, 0, xcs + 32 + xIntro, ycs + 16 + yIntro);
    draw_sprite(s34_IntroTentacle, 0, xcs + 16 + xIntro, ycs + 32 + yIntro);
    
    if (state < 64)
    {
        draw_sprite_ext(s34_NinjaSit, 1, xcs + 16, ycs + 16, 1, 1, 1, c_white, 1);
        draw_sprite_ext(s34_NinjaSit, 0, xcs + 64, ycs + 16, -1, 1, 1, c_white, 1);
    }
    else if (!multip)
    {
        draw_sprite_ext(s34_NinjaSit, 1, xcs + 16, ycs + 16, 1, 1, 1, c_white, 1);
    }
    
    if (state == 62 || state == 63)
    {
        if ((blinkIntro % 10) > 5)
        {
            draw_sprite(s34_Warn, 0, (xcs + 16) - 16, ycs - 8);
            draw_sprite(s34_Warn, 0, xcs + 64, ycs - 8);
        }
    }
}

if (_xv >= 14592)
{
    var cb = 0;
    draw_rectangle_color(_xv - 8, 192, _xv + 384 + 8, 240, cb, cb, cb, cb, 0);
}

for (var i = 0; i < 25; i++)
    draw_sprite(s34_bgWater, iWater, (_xv + (16 * i)) - sWater, 192);

if (state == 70)
{
    draw_clear_alpha(c_black, 1);
    
    if ((t % 10) < 5)
        draw_text_centered(_xv + 192, _yv + 112, scrStringEven("get_ready", 4), 8);
}

if (state == 50)
{
    scrSetFont(global.fontTall);
    var xdraw = round((_xv + 192) / 16) * 16;
    var ydraw = round((_yv + 96) / 16) * 16;
    var _meta = false;
    
    with (o34_MetaMsgTrigger)
    {
        if (scrOnScreen())
            _meta = true;
    }
    
    if (!_meta)
        draw_text_centered(xdraw, ydraw, scrStringEven("game_over", 4), 8);
    else
        draw_text_ce(xdraw, ydraw, scrStringManual("game_meta_message_34", 0), 4);
    
    scrSetFont(global.fontDefault);
}

if (state >= 80 && state < 90)
{
    if (state < 83)
    {
        if (global.g34_loop == 0)
        {
            draw_sprite(s34_Bonus, 0, (_xv + 192) - 8, -368);
        }
        else
        {
            for (var i = 0; i < 6; i++)
                draw_sprite(s34_Bonus, 0, (_xv + 192) - 8, -368 - (8 * i));
        }
        
        if (state == 82)
        {
            draw_sprite(s34_NinjaRun, floor(imgEnd), (_xv + 192) - xEnd, -368);
            draw_sprite_ext(s34_P2Run, floor(imgEnd), _xv + 192 + xEnd, -368, -1, 1, 0, c_white, 1);
        }
    }
    else
    {
        if (global.g34_loop == 0)
        {
            draw_sprite_part(s34_Bonus, 0, 0, 0, 8, 16, _xv + 172, _yv + 48);
            draw_sprite_part(s34_Bonus, 0, 8, 0, 8, 16, _xv + 204, _yv + 48);
        }
        else
        {
            for (var i = 0; i < 6; i++)
            {
                draw_sprite_part(s34_Bonus, 0, 0, 0, 8, 16, _xv + 172, (_yv + 48) - (8 * i));
                draw_sprite_part(s34_Bonus, 0, 8, 0, 8, 16, _xv + 204, (_yv + 48) - (8 * i));
            }
        }
        
        draw_sprite(s34_NinjaWin, 0, _xv + 176, _yv + 80);
        draw_sprite(s34_NinjaWin, 1, _xv + 208, _yv + 80);
        scrSetFont(global.fontTall);
        draw_text_centered(_xv + 192, _yv + 112, scrStringEven("congratulations", 4), 8);
        scrSetFont(global.fontDefault);
        
        if (state == 84)
        {
            if (global.g34_loop == 0)
                draw_text_centered(_xv + 192, _yv + 136, scrStringEven("results", 4), 8);
            else
                draw_text_centered(_xv + 192, _yv + 136, scrStringEven("final_results", 4), 8);
            
            draw_text(_xv + 96, _yv + 160, scrStringVal("player_x", 1));
            var pointsString = string_format(points[0], 6, 0);
            pointsString = string_replace_all(pointsString, " ", "0");
            draw_text(_xv + 96, _yv + 168, pointsString);
            draw_text(_xv + 224, _yv + 160, scrStringVal("player_x", 2));
            pointsString = string_format(points[1], 6, 0);
            pointsString = string_replace_all(pointsString, " ", "0");
            draw_text(_xv + 224, _yv + 168, pointsString);
            
            if (t < 20)
                scrDrawTextInput(_xv + 192, _yv + 192, scrStringVal("press_x", "[2]"), 0, 0, 3);
        }
    }
}

if (state != 20)
    exit;

if (life[0] > -1)
{
    for (var i = 0; i < min(life[0], 8); i++)
        draw_sprite(s34_HudLife, 0, _xv + (i * 16), _yv);
    
    var pointsString = string_format(points[0], 6, 0);
    pointsString = string_replace_all(pointsString, " ", "0");
    draw_text(_xv, _yv + 16, pointsString);
}
else if (mText == 0)
{
    draw_text_ext(_xv, _yv + 8, scrStringLimit("help_me_out", 24), 8, 48);
}
else
{
    draw_text_ext(_xv, _yv + 8, scrStringLimit("gather_ghosts", 24), 8, 48);
}

if (multip)
{
    if (life[1] > -1)
    {
        for (var i = 0; i < min(life[1], 8); i++)
            draw_sprite(s34_HudLife, 1, (_xv + 368) - (i * 16), _yv);
        
        var pointsString = string_format(points[1], 6, 0);
        pointsString = string_replace_all(pointsString, " ", "0");
        draw_text(_xv + 336, _yv + 16, pointsString);
    }
    else if (mText == 0)
    {
        draw_set_halign(fa_right);
        draw_text_ext(_xv + 384, _yv + 8, scrStringLimit("help_me_out", 24), 8, 48);
        draw_set_halign(fa_left);
    }
    else
    {
        draw_set_halign(fa_right);
        draw_text_ext(_xv + 384, _yv + 8, scrStringLimit("gather_ghosts", 24), 8, 48);
        draw_set_halign(fa_left);
    }
}
