draw_sprite(s46_Dialogue, 0, camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + 168);

if (state >= 2)
{
    draw_sprite(s46_Portrait, (port * 2) + imgPort, camera_get_view_x(view_get_camera(0)) + 16, camera_get_view_y(view_get_camera(0)) + 176);
    scrSetFont(global.fontTall);
    draw_text(camera_get_view_x(view_get_camera(0)) + 80, camera_get_view_y(view_get_camera(0)) + 168, name[port]);
    scrSetFont(global.fontDefault);
    
    for (var i = 0; i < 3; i++)
        draw_text(camera_get_view_x(view_get_camera(0)) + 88, camera_get_view_y(view_get_camera(0)) + 184 + (8 * i), strText[i]);
}

if (state == 10)
{
    draw_sprite(s46_Player1, 2, ceil(xP1), yP1);
    draw_sprite(s46_Player2, 2, ceil(xP2), yP2);
}
else if (state == 11)
{
    scrSetFont(global.fontTall);
    
    if (global.g46_score[0] > 0)
    {
        var strScore = string_format(global.g46_score[0], 6, 0);
        strScore = string_replace_all(strScore, " ", "0");
        draw_text(camera_get_view_x(view_get_camera(0)) + 144, camera_get_view_y(view_get_camera(0)) + 96, "SCORE " + strScore);
    }
    else
    {
        var _message = scrStringManual("game_meta_message_46", 0);
        _message = string_line_breaks(_message, 12, 3);
        
        for (var i = 0; i < 3; i++)
            draw_text(camera_get_view_x(view_get_camera(0)) + 144, camera_get_view_y(view_get_camera(0)) + 80 + (16 * i), _message[i]);
    }
    
    scrSetFont(global.fontDefault);
}
