var _xview = camera_get_view_x(view_get_camera(0));
var _yview = 0;
var myScoreFormat = string_format(myScore, 8, 0);
myScoreFormat = string_replace_all(myScoreFormat, " ", "0");
draw_text(8, 16, myScoreFormat);
var _prevHi = prevLoscore;

if (global.g17_pType == 0 && grayHighScore > 0)
    _prevHi = grayHighScore;
else if (global.g17_pType == 1 && yellowHighScore > 0)
    _prevHi = yellowHighScore;
else if (global.g17_pType == 2 && redHighScore > 0)
    _prevHi = redHighScore;

var hiScoreFormat = string_format(_prevHi, 8, 0);

if (myScore >= _prevHi)
{
    hiScoreFormat = string_format(myScore, 8, 0);
    draw_set_color(global.palette[7]);
}

hiScoreFormat = string_replace_all(hiScoreFormat, " ", "0");
hiScoreFormat = scrString("high_score") + ":" + hiScoreFormat;
draw_text(384 - (string_length(hiScoreFormat) * 8) - 8, 8, hiScoreFormat);
draw_set_color(c_white);

if (eggCollectCount > 0)
{
    var n = eggCollectCount % 2;
    
    for (var i = 0; i < 3; i++)
    {
        if (eggCollect[i] == 0)
            draw_sprite(s17_EmptyBig, 0, 8, 24 + (i * 22));
        else if (eggCollect[i] == 1)
            draw_sprite(s17_Ebig, n, 8, 24 + (i * 22));
        else if (eggCollect[i] == 2)
            draw_sprite(s17_Gbig, n, 8, 24 + (i * 22));
    }
}
else
{
    for (var i = 0; i < 3; i++)
    {
        if (egg[i] == 0)
        {
            if (i == 0 || egg[i - 1] > 0)
                draw_sprite(s17_EmptyBig, 2, 8, 24 + (i * 22));
            else
                draw_sprite(s17_EmptyBig, 0, 8, 24 + (i * 22));
        }
        else if (egg[i] == 1)
        {
            draw_sprite(s17_Ebig, 0, 8, 24 + (i * 22));
        }
        else if (egg[i] == 2)
        {
            draw_sprite(s17_Gbig, 0, 8, 24 + (i * 22));
        }
    }
}

scrStringDraw(8, 8, "score");
draw_sprite(s17_Multiply, 0, 48, 8);
draw_text(56, 8, "0" + string(multiplier));

if (instance_exists(o17_Player))
{
    if (o17_Player.invincible)
        draw_text(8, _yview - 16, "GOD " + string(o17_Player.hits));
}

if (state >= 0 && state <= 2 && global.cheatID != 1)
{
    for (var i = 0; i < pLives; i++)
        draw_sprite(s17_PlayerIcon, global.g17_pType, (_xview + 384) - 16 - (16 * i), _yview + 24);
}

if (state == -99)
{
    if (substate == 1)
    {
        draw_clear_alpha(c_black, 1);
    }
    else if (substate == 0 && !instance_exists(oTextBox))
    {
        var str = scrStringEven("game_over", 4);
        var len = string_length(str);
        scrDrawMenuBorder((_xview + 192) - (4 * len) - 16, _yview + 80, (len * 8) + 32, 48);
        scrSetFont(global.fontTall);
        scrDrawTextCentered(str, _xview, (_yview + 108) - 12, 8, 384);
        scrSetFont(global.fontDefault);
    }
}
else if (state == -2)
{
    if (substate == -1 || (substate == 1 && t >= 90))
    {
        draw_clear_alpha(c_black, 1);
    }
    else
    {
        draw_sprite(s17_CharSelectFrame, 0, _xview, _yview);
        scrSetFont(global.fontTall);
        scrStringDrawCE(_xview + 192, _yview + 8, "select_your_pilot", 2);
        scrSetFont(global.fontDefault);
        
        for (var i = 0; i < 3; i++)
        {
            var img = i * 2;
            
            if (sel != i)
                img++;
            
            draw_sprite(s17_CharSelect, img, _xview + 16 + (128 * i), _yview + 32);
        }
        
        if (substate == 1)
        {
            for (var i = 0; i < 3; i++)
            {
                if (i == sel)
                    continue;
                
                var img = 2;
                
                if (t < 3)
                    img = 0;
                else if (t < 6)
                    img = 1;
                
                draw_sprite(s17_CharSelectGate, img, _xview + (128 * i), _yview + 144);
            }
        }
    }
}
else if (state == 0)
{
    alarm[11] = -1;
    var dispWaveY = 96;
    scrSetFont(global.fontTall);
    scrStringDrawExt(dispWaveX, dispWaveY, "wave_x", string(wave), 0, 4);
    scrSetFont(global.fontDefault);
}
else if (state == 2)
{
    var dispWaveY = 64;
    
    if (miscCount == 100)
    {
        if (miscCount2 >= 20)
        {
            if (miscCount2 < 100)
            {
                var str = scrStringVal("time_x_secs", secs, msecs);
                str = string_even(str, 2);
                draw_text_centered(192, dispWaveY + 16, str, 8);
            }
            else if (miscCount2 < 180)
            {
                var str = scrStringVal("time_x_secs", secs, msecs);
                str = string_even(str, 2);
                draw_text_centered(192, dispWaveY + 16, str, 8);
                str = scrStringExt("lives_x", pLives, 0, 4);
                draw_text_centered(192, dispWaveY + 32, str, 8);
            }
            else
            {
                if (miscCount2 == 180)
                    myScore += bonus;
                
                var str = scrStringVal("time_x_secs", secs, msecs);
                str = string_even(str, 2);
                draw_text_centered(192, dispWaveY + 16, str, 8);
                str = scrStringExt("lives_x", pLives, 0, 4);
                draw_text_centered(192, dispWaveY + 32, str, 8);
                str = scrStringExt("bonus_x", bonus, 0, 4);
                draw_text_centered(192, dispWaveY + 48, str, 8);
            }
        }
    }
    
    scrStringDrawExt(dispWaveX, dispWaveY, "wave_complete", 0, 0, 4);
}
else if (state > 1000)
{
    var tx = _xview + 96 + 16;
    
    if (state == 1004)
    {
        var indent = "    ";
        
        for (var n = 0; n <= 41; n++)
        {
            var _credit = scrStringManual("game_credits_17_" + string(n), 0);
            _credit = string_replace(_credit, "*", indent);
            draw_text(tx, _yview + creditsY + (8 * n), _credit);
        }
        
        if (creditsY > -424)
            creditsY -= 0.1;
    }
    
    draw_set_colour(c_black);
    draw_rectangle(_xview, _yview, _xview + 384, _yview + 16 + 128, false);
    draw_set_colour(c_white);
    
    if (cutCount > 0)
    {
        cutCount -= 1;
        
        if (global.g17_pType == 0)
            draw_sprite(s17_cutEnding2, 0, _xview + 96, _yview + 16);
        else if (global.g17_pType == 1)
            draw_sprite(s17_cutEnding, 0, _xview + 96, _yview + 16);
        else if (global.g17_pType == 2)
            draw_sprite(s17_cutEnding3, 0, _xview + 96, _yview + 16);
    }
    else if (global.g17_pType == 0)
    {
        draw_sprite(s17_cutEnding2, 1, _xview + 96, _yview + 16);
    }
    else if (global.g17_pType == 1)
    {
        draw_sprite(s17_cutEnding, 1, _xview + 96, _yview + 16);
    }
    else if (global.g17_pType == 2)
    {
        draw_sprite(s17_cutEnding3, 1, _xview + 96, _yview + 16);
    }
}
