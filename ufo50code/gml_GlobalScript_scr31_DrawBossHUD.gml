function scr31_DrawBossHUD(arg0, arg1, arg2, arg3)
{
    var _x1 = camera_get_view_x(view_get_camera(0)) + 64;
    var _y1 = camera_get_view_y(view_get_camera(0)) + 8;
    var _x2 = _x1 + (string_length(arg0) * 8);
    var _y2 = _y1 + 8;
    draw_rectangle_color(_x1, _y1, _x2 - 1, _y2 - 1, c_black, c_black, c_black, c_black, 0);
    draw_text(_x1, _y1, arg0);
    var n = 0;
    
    for (var i = 0; i < arg2; i += arg3)
    {
        draw_sprite(s31_BossHUD, arg1 >= i, _x1 + (4 * n), _y2);
        n++;
    }
}
