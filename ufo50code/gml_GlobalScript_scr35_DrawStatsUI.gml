function scr35_DrawStatsUI()
{
    if (!ds_exists(myInventory, ds_type_map))
        exit;
    
    var _bugIsFighting = bugLife * (ds_map_find_value(myInventory, "ACCESSORY") == UnknownEnum.Value_53 || ds_map_find_value(myInventory, "ACCESSORY") == UnknownEnum.Value_52);
    var _hpCol = global.palette[9];
    var _hpBgCol = 0;
    var _xview = camera_get_view_x(view_get_camera(0));
    var _yview = camera_get_view_y(view_get_camera(0));
    
    with (o35_Player)
    {
        if (sprite_index == s35_CombatBug)
        {
            _hpCol = global.palette[5];
            _bugIsFighting = false;
        }
    }
    
    if (_bugIsFighting)
    {
        draw_set_color(global.palette[5]);
        scrDrawVarBar(_xview + 14, (_yview + 216) - 16 - min(hpMax, 96), _xview + 24, (_yview + 216) - 16 - 1, true, bugLife, 64, global.palette[31], 0);
        draw_set_color(global.palette[0]);
        _hpBgCol = -1;
    }
    
    scrDrawVarBar(_xview + 14, (_yview + 216) - 16 - min(hpMax, 96), _xview + 24, (_yview + 216) - 16 - 1, true, hp, hpMax, _hpCol, _hpBgCol);
    scrDrawVarBar(_xview + 30, (_yview + 216) - 16 - min(stamMax, 96), _xview + 40, (_yview + 216) - 16 - 1, true, stam, stamMax, global.palette[11], 0);
    scrDrawVarBar(_xview + 46, (_yview + 216) - 16 - min(mpMax, 96), _xview + 56, (_yview + 216) - 16 - 1, true, mp, mpMax, global.palette[6], 0);
    
    if (_bugIsFighting)
    {
        draw_set_color(global.palette[5]);
        draw_line_width(_xview + 13, (_yview + 216) - 16 - bugLife, _xview + 24, (_yview + 216) - 16 - bugLife, 2);
        draw_set_color(global.palette[0]);
    }
    
    draw_set_colour(c_white);
}

enum UnknownEnum
{
    Value_52 = 52,
    Value_53
}
