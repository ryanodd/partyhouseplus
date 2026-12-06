var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));

if (state == -99)
{
    scrSetFont(global.fontTall);
    scrDrawTextCentered(scrString("game_over"), _xview, (_yview + 108) - 8, 8, 384);
    scrSetFont(global.fontDefault);
}
else if (state == -21)
{
    sprite_index = sFadeBlack;
    
    for (j = 0; j < 7; j++)
    {
        for (i = 0; i < 12; i++)
            draw_sprite(sprite_index, image_index, _xview + (i * 32), _yview + (j * 32));
    }
}
else if (state == -10)
{
    scrSetFont(global.fontTall);
    scrDrawTextCentered(scrString("char_select_1"), _xview, (_yview + 108) - 8 - 16, 8, 384);
    scrDrawTextCentered(scrString("char_select_2"), _xview, (_yview + 108) - 8, 8, 384);
    scrDrawTextCentered(scrString("char_select_3"), _xview, ((_yview + 108) - 8) + 16, 8, 384);
    scrSetFont(global.fontDefault);
}
else if (state == -9)
{
    if (miscCount <= 30)
        draw_clear_alpha(c_black, 1);
}
else if (state == -8)
{
    draw_clear_alpha(c_black, 1);
}
else if (state == -1)
{
    sprite_index = sFadeBlack;
    
    for (j = 0; j < 7; j++)
    {
        for (i = 0; i < 12; i++)
            draw_sprite(sprite_index, image_index, _xview + (i * 32), _yview + (j * 32));
    }
    
    scrSetFont(global.fontTall);
    
    if (world == 0)
        scrDrawTextCentered(scrString("world_1"), _xview, (_yview + 108) - 8, 8, 384);
    else if (world == 1)
        scrDrawTextCentered(scrString("world_2"), _xview, (_yview + 108) - 8, 8, 384);
    else if (world == 2)
        scrDrawTextCentered(scrString("world_3"), _xview, (_yview + 108) - 8, 8, 384);
    else if (world == 3)
        scrDrawTextCentered(scrString("world_4"), _xview, (_yview + 108) - 8, 8, 384);
    
    scrSetFont(global.fontDefault);
}
else if (state == 0)
{
    if (!cheatVersus)
    {
        if (instance_exists(o26_Player1))
        {
            draw_sprite(s26_ScoreBar, 0, _xview + 8, (_yview + 12) - 4);
            draw_text(_xview + 8 + 8, _yview + 13, string(o26_Player1.myScore));
            
            for (i = 0; i < (o26_Player1.myLives - 1); i++)
                draw_sprite(s26_p1up, 0, _xview + 8 + 64 + (8 * i), (_yview + 12) - 4);
        }
        
        if (instance_exists(o26_Player2))
        {
            draw_sprite(s26_ScoreBar, 0, _xview + 312, (_yview + 12) - 4);
            draw_text(_xview + 312 + 8, _yview + 13, string(o26_Player2.myScore));
            
            for (i = 0; i < (o26_Player2.myLives - 1); i++)
                draw_sprite(s26_p1up, 1, (_xview + 312) - 17 - (8 * i), (_yview + 12) - 4);
        }
        
        if (endOfLevel && instance_exists(o26_Timer) && !instance_exists(o26_BigBall) && !instance_exists(o26_BigBallTop) && !instance_exists(o26_BigBallBottom))
        {
            scrSetFont(global.fontTall);
            scrDrawTextCentered(scrString("time_bonus"), _xview, _yview + 100, 8, 384);
            
            if (timerScore > 999)
                scrDrawTextCentered(string(timerScore), _xview, _yview + 116, 8, 384);
            else if (timerScore > 99)
                scrDrawTextCentered("0" + string(timerScore), _xview, _yview + 116, 8, 384);
            else if (timerScore > 9)
                scrDrawTextCentered("00" + string(timerScore), _xview, _yview + 116, 8, 384);
            else
                scrDrawTextCentered("000" + string(timerScore), _xview, _yview + 116, 8, 384);
            
            scrSetFont(global.fontDefault);
        }
        else if (dispLevelCount > 0)
        {
            scrSetFont(global.fontTall);
            scrDrawTextCentered(string(world + 1) + "-" + string(level + 1), _xview, _yview + 100, 8, 384);
            scrSetFont(global.fontDefault);
        }
    }
}
else if (state == 106)
{
    xview = _xview;
    yview = _yview;
    tx = xview + 96 + 16;
    n = 0;
    
    for (i = 0; i < 27; i++)
    {
        draw_text(tx, yview + creditsY + n, scrStringManual("game_credits_26_" + string(i + 1), 0));
        n += 8;
    }
    
    if (creditsY > (-192 - n))
        creditsY -= 0.1;
    
    draw_set_colour(c_black);
    draw_rectangle(xview, yview, xview + 384, yview + 144, false);
    draw_set_colour(c_white);
}
else if (state == 107)
{
    scrSetFont(global.fontTall);
    scrDrawTextCentered(scrString("the_end"), _xview, _yview + 168, 8, 384);
    scrSetFont(global.fontDefault);
    draw_set_colour(c_black);
    draw_rectangle(_xview, _yview, _xview + 384, _yview + 16 + 128, false);
    draw_set_colour(c_white);
}
