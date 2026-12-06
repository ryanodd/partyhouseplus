function scr35_DrawThroneUI()
{
    var _onThrone = false;
    
    with (o35_iThrone)
    {
        if (ox == other.pX && oy == other.pY)
            _onThrone = true;
    }
    
    if (_onThrone)
    {
        if (sitScene == 0)
        {
            var _bodySprite = s35_aLoincloth_Equipped;
            var _armorTraits = scr35_EquipmentTraits(ds_map_find_value(myInventory, "ARMOR"));
            
            if (global.cheatID == 1)
                _bodySprite = s35_CombatBug;
            else if (ds_map_find_value(myInventory, "ARMOR") != -1 && _armorTraits[1] != -1)
                _bodySprite = _armorTraits[4];
            
            if (sitSceneLerp < 160 && (sitSceneLerp < 100 || ((sitSceneLerp div 8) % 2) == 0))
                draw_sprite(_bodySprite, 0, room_width * 0.5, round((room_height * 0.5) + 60 + max(0, 80 - sitSceneLerp)));
            else
                draw_sprite(s35_aLoincloth_Equipped, 0, room_width * 0.5, round((room_height * 0.5) + 60 + max(0, 80 - sitSceneLerp)));
            
            sitSceneLerp = approach(sitSceneLerp, 200, 2);
            
            if (sitSceneLerp == 200)
            {
                sitScene++;
                sitSceneLerp = round((room_height * 0.5) + 60 + max(0, 80 - sitSceneLerp));
            }
            
            exit;
        }
        else if (sitScene == 1)
        {
            var _stepsize = 10;
            sitSceneLerp = lerp(sitSceneLerp, (sitSceneLerp div _stepsize) * _stepsize, 0.4);
            
            if (sitSceneLerp == ((sitSceneLerp div _stepsize) * _stepsize))
                sitSceneLerp -= 1;
            
            draw_sprite_ext(s35_PlayerThrone, 0, room_width * 0.5, 32 + sitSceneLerp, lerp(1, -1, ((sitSceneLerp div _stepsize) % 2) == 0), 1, 0, c_white, 1);
            
            if (((sitSceneLerp div _stepsize) * _stepsize) < ((room_height * 0.5) + 24))
            {
                sitScene = 2;
                sitSceneLerp = 0;
            }
            
            exit;
        }
        else if (sitScene == 2)
        {
            if (sitSceneLerp > 0)
                sitSceneLerp = max(sitSceneLerp - 0.3, 0);
            
            draw_sprite(s35_PlayerThrone, 1 + clamp(sitSceneLerp, 0, 2), room_width * 0.5, (room_height * 0.5) + 60);
        }
    }
    
    if (instance_exists(oTextBox))
        exit;
    
    var _level = throneSit.levelList;
    var _w = 128;
    
    for (var i = 0; i < ds_list_size(_level); i++)
        _w = max(string_width(string(ds_list_find_value(_level, i))), _w);
    
    scrDrawMenuBorder(camera_get_view_x(view_get_camera(0)) + 72, camera_get_view_y(view_get_camera(0)) + 8, 240, 47);
    
    if (_onThrone)
        draw_text(camera_get_view_x(view_get_camera(0)) + 91, camera_get_view_y(view_get_camera(0)) + 24, scrString("throne_sit_waiting"));
    else
        draw_text(camera_get_view_x(view_get_camera(0)) + 91, camera_get_view_y(view_get_camera(0)) + 24, scrString("wishwell_level_waiting"));
    
    scrDrawMenuBorder(camera_get_view_x(view_get_camera(0)) + 208, camera_get_view_y(view_get_camera(0)) + 40, 96, 23);
    draw_text(camera_get_view_x(view_get_camera(0)) + 222, camera_get_view_y(view_get_camera(0)) + 48, scrStringFormat(scrString("throne_stat_upgrade_cost"), throneSit.sitPoints));
    scrDrawMenuBorder(camera_get_view_x(view_get_camera(0)) + 80, camera_get_view_y(view_get_camera(0)) + 40, _w, 17 + (10 * ds_list_size(_level)));
    
    for (var i = 0; i < ds_list_size(_level); i++)
    {
        var _choice = string(ds_list_find_value(_level, i));
        
        if (i == inventorySelect)
        {
            draw_set_color(global.palette[3]);
            _choice = ">" + _choice;
        }
        
        draw_set_halign(fa_left);
        draw_text(camera_get_view_x(view_get_camera(0)) + 96, camera_get_view_y(view_get_camera(0)) + 50 + (10 * i), _choice);
        draw_set_color(global.palette[0]);
    }
    
    draw_set_halign(fa_left);
}
