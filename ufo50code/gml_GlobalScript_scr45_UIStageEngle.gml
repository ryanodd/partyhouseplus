function scr45_UIStageEngle(arg0)
{
    if (instance_exists(oTextBox))
        exit;
    
    if (!instance_exists(o45__pEngle))
        exit;
    
    if (modeTransition != 0)
        exit;
    
    if (o45__pEngle.eng_intro < 150)
        exit;
    
    if (instance_exists(o45_eManiyak))
    {
        if (o45_eManiyak.state == -1)
            exit;
    }
    
    var _xview = camera_get_view_x(view_get_camera(0));
    var _yview = camera_get_view_y(view_get_camera(0));
    draw_sprite(s45_OwlPortraits, state - 1, _xview + 8, _yview + 8);
    
    for (var i = 0; i < hpMax; i++)
    {
        if (i >= hp)
            draw_sprite(s45_hpMark, 1, _xview + 32 + (i * 8), _yview + 8);
        else
            draw_sprite(s45_hpMark, 0, _xview + 32 + (i * 8), _yview + 8);
    }
    
    var _recoveries = o45__pEngle.recoveries;
    
    for (var i = 0; i < min(_recoveries + recoveriesExtra, 5); i++)
    {
        if (i < _recoveries)
            draw_sprite(s45_OwlMedal, 0, _xview + 16, _yview + 32 + (i * 8));
        else
            draw_sprite(s45_OwlMedal, 1, _xview + 16, _yview + 32 + (i * 8));
    }
    
    if ((_recoveries + recoveriesExtra) > 5)
    {
        scrSetFont(global.fontDefault);
        draw_set_halign(fa_right);
        draw_text(_xview + 24, _yview + 32 + 40, string("+{0}", (_recoveries + recoveriesExtra) - 5));
    }
    
    scrSetFont(global.fontTall);
    draw_set_halign(fa_right);
    draw_text((_xview + 384) - 8, _yview + 8, string_replace_all(string_format(arg0, 4, 0), " ", "0"));
    scrSetFont(global.fontDefault);
    draw_set_color(c_black);
    draw_line_width((_xview + 384) - 8, _yview + 26, (_xview + 384) - 8 - 34, _yview + 26, 3);
    draw_set_color(c_white);
    var _combo = o45__pEngle.combo;
    draw_text((_xview + 384) - 8, _yview + 32, "X" + string(_combo));
    var _s = o45__pEngle.comboCount / max(120 - (10 * (_combo - 2)), 80);
    draw_line_width((_xview + 384) - 8, _yview + 26, (_xview + 384) - 8 - (34 * _s), _yview + 26, 3);
    draw_set_halign(fa_left);
}
