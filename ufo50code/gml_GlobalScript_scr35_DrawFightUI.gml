function scr35_DrawFightUI()
{
    var _xview = camera_get_view_x(view_get_camera(0));
    var _yview = camera_get_view_y(view_get_camera(0));
    var _enemyIndex = instance_number(o35__Enemy) - 1;
    
    with (o35__Enemy)
    {
        draw_sprite_ext(s35_eIcon, enemy_type, _xview + 320, _yview + 64 + (24 * _enemyIndex), 1, 1, 0, lerp(8421504, 16777215, inForeground || !global.canDoShaders), 1);
        draw_text(_xview + 320 + 16, _yview + 64 + (24 * _enemyIndex), string_copy(name, 1, 5));
        scrDrawVarBar(_xview + 321 + 16, _yview + 72 + (24 * _enemyIndex), _xview + 328 + 46, _yview + 79 + (24 * _enemyIndex), 0, hp, hpMax, 3292384, 0);
        draw_set_colour(c_white);
        _enemyIndex--;
    }
    
    return instance_number(o35__Enemy);
}
