var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));
scrSetFont(global.fontTall);

if (state < 200)
{
    if (metaCounter >= 1500)
    {
        scrSetFont(global.fontDefault);
        draw_text(_xview + 16, _yview + 64, scrStringManual("game_meta_message_27", 0));
        draw_text(_xview + 16, _yview + 72, scrStringManual("game_meta_message_27_2", 0));
        scrSetFont(global.fontTall);
    }
    else
    {
        draw_text(_xview + 16, _yview + 64, string(savedTotal));
    }
    
    draw_text(_xview + 320, _yview + 64, string(myScore));
}

if (o27_Player.eaterCount > 0 && state <= 0 && state > -99)
    scrDrawTextCenteredPoint(string(ceil(o27_Player.eaterCount / 10)), _xview + 192, _yview + 8, 8);

scrSetFont(global.fontDefault);

if (state == -99)
{
    if (activeInput)
    {
        scrSetFont(global.fontTall);
        draw_text_centered(_xview + 192, _yview + 104, scrStringEven("game_over", 4), 8);
        scrSetFont(global.fontDefault);
    }
}
else if (state == 100)
{
    scrSetFont(global.fontTall);
    draw_text_centered(_xview + 192, _yview + 104, scrStringEven("you_win", 4), 8);
    scrSetFont(global.fontDefault);
}
else if (state == -2)
{
    if (substate == 2)
    {
        draw_sprite(s27_tutCover, 0, _xview, _yview);
        scrSetFont(global.fontTall);
        draw_text_centered(_xview + 192, _yview + 192, scrStringEven("tutorial_1", 2), 8);
        scrSetFont(global.fontDefault);
    }
    else if (substate == 6)
    {
        draw_sprite(s27_tutCover, 1, _xview, _yview);
        scrSetFont(global.fontTall);
        draw_text_centered(_xview + 192, _yview + 24, scrStringEven("tutorial_2", 2), 8);
        scrSetFont(global.fontDefault);
    }
    else if (substate == 8)
    {
        draw_sprite(s27_tutCover, 2, _xview, _yview);
        scrSetFont(global.fontTall);
        draw_text_centered(_xview + 192, _yview + 24, scrStringEven("tutorial_3", 2), 8);
        scrSetFont(global.fontDefault);
    }
    else if (substate == 10)
    {
        draw_sprite(s27_tutCover, 3, _xview, _yview);
        scrSetFont(global.fontTall);
        draw_text_centered(_xview + 192, _yview + 192, scrStringEven("tutorial_4", 2), 8);
        scrSetFont(global.fontDefault);
    }
    else if (substate == 18)
    {
        draw_sprite(s27_tutCover, 4, _xview, _yview);
        scrSetFont(global.fontTall);
        draw_text_centered(_xview + 192, _yview + 24, scrStringEven("tutorial_5", 2), 8);
        draw_text_ext(_xview + 16, _yview + 64, scrString("tutorial_6"), 16, 128);
        scrSetFont(global.fontDefault);
    }
    else if (instance_exists(o27_PlayerBump))
    {
        obj = o27_PlayerBump;
        
        if (obj.sprite_index == s27_PlayerSad)
        {
            draw_sprite(s27_tutCover, 5, _xview, _yview);
            scrSetFont(global.fontTall);
            var strSplit = string_line_breaks(scrString("tutorial_7"), 28, 3);
            draw_text(_xview + 16, (_yview + 64) - 16, strSplit[0]);
            draw_text(_xview + 16, _yview + 64, strSplit[1]);
            draw_text(_xview + 16, _yview + 64 + 16, strSplit[2]);
            draw_text(_xview + 16, _yview + 64 + 40, scrString("tutorial_8"));
            draw_text(_xview + 16, _yview + 64 + 72, scrString("tutorial_9"));
            scrSetFont(global.fontDefault);
        }
    }
}
