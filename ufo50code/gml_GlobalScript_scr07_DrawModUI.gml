function scr07_DrawModUI(arg0, arg1)
{
    draw_sprite(s07__GravGunsMenu, menuFrame, arg0, arg1);
    
    if (menuFrame > 0)
    {
        menuFrame = max(menuFrame - 0.8, 0);
        exit;
    }
    
    scrSetFont(global.fontTall);
    draw_text(arg0 + 96, arg1 + 13, scrString("slot_grav"));
    draw_text(arg0 + 96, arg1 + 77, scrString("slot_body"));
    draw_text(arg0 + 96, arg1 + 141, scrString("slot_gun"));
    draw_text((arg0 + 351) - 104, arg1 + 16, scrString("ui_level") + string(clearanceLevel));
    draw_text(arg0 + 351, arg1 + 16, string(shields));
    draw_text(arg0 + 351, arg1 + 16 + 128, string(modLimit - 2));
    
    for (var i = 0; i < 4; i++)
    {
        if (codes[i] <= 0)
            continue;
        
        draw_sprite(s07_Codes, i * 2, arg0 + 240 + 1 + (32 * i), (arg1 + 192) - 3);
    }
    
    if (modSlot[0] == 0 && modSlot[1] == 0 && modSlot[2] == 0 && modSlot[3] == 0)
    {
    }
    else
    {
        scrSetFont(global.fontTerminal);
        var _overcharged;
        _overcharged[4] = 0;
        
        for (var i = 0; i < 4; i++)
        {
            if (modSlot[i] == 1)
                _overcharged[0]++;
            
            if (modSlot[i] == 2)
                _overcharged[1]++;
            
            if (modSlot[i] == 3)
                _overcharged[2]++;
            
            if (modSlot[i] == 4)
                _overcharged[3]++;
        }
        
        for (var i = 0; i < 4; i++)
        {
            if (_overcharged[i] >= modLimit)
            {
                draw_set_color(global.palette[24]);
                draw_rectangle(arg0 + 128 + 15, (arg1 + 28 + (64 * i)) - 9, arg0 + 128 + 95, (arg1 + 28 + (64 * i)) - 8, 0);
                draw_set_color(global.palette[9]);
                draw_rectangle(arg0 + 97, arg1 + 29 + (64 * i), arg0 + 96 + 127, arg1 + 28 + (64 * i) + 47, 0);
                
                if ((floor(current_time * 0.01) % 2) == 0)
                {
                    scrSetFont(global.fontTerminal);
                    draw_text(arg0 + 128 + 28, (arg1 + 28 + (64 * i)) - 12, scrString("mods_danger"));
                }
                
                scrSetFont(global.fontTall);
                
                if (i == UnknownEnum.Value_0)
                    draw_text(arg0 + 96, arg1 + 13, scrString("slot_grav"));
                
                if (i == UnknownEnum.Value_1)
                    draw_text(arg0 + 96, arg1 + 77, scrString("slot_body"));
                
                if (i == UnknownEnum.Value_2)
                    draw_text(arg0 + 96, arg1 + 141, scrString("slot_gun"));
                
                draw_set_color(global.palette[0]);
            }
        }
        
        scrSetFont(global.fontNoShadow);
        
        for (var i = 0; i < 4; i++)
        {
            if (modSlot[i] > 0)
                draw_sprite(s07_ModBig, i + 1, arg0 + 96 + (32 * i), arg1 + 28 + (64 * (modSlot[i] - 1)));
        }
        
        draw_sprite(s07_ModBig, 0, arg0 + 96 + (32 * sel), arg1 + 28 + (64 * (modSlot[sel] - 1)));
        var _modName = "";
        var _slotName;
        _slotName[0] = "";
        _slotName[1] = "";
        _slotName[2] = "";
        var _slotDesc;
        _slotDesc[0] = "";
        _slotDesc[1] = "";
        _slotDesc[2] = "";
        
        switch (sel)
        {
            case UnknownEnum.Value_0:
                _modName = "mod_heat_name";
                _slotName[0] = "mod_heat_grav";
                _slotName[1] = "mod_heat_body";
                _slotName[2] = "mod_heat_gun";
                _slotDesc[0] = "mod_heat_grav_desc";
                _slotDesc[1] = "mod_heat_body_desc";
                _slotDesc[2] = "mod_heat_gun_desc";
                break;
            
            case UnknownEnum.Value_1:
                _modName = "mod_multi_name";
                _slotName[0] = "mod_multi_grav";
                _slotName[1] = "mod_multi_body";
                _slotName[2] = "mod_multi_gun";
                _slotDesc[0] = "mod_multi_grav_desc";
                _slotDesc[1] = "mod_multi_body_desc";
                _slotDesc[2] = "mod_multi_gun_desc";
                break;
            
            case UnknownEnum.Value_2:
                _modName = "mod_pulse_name";
                _slotName[0] = "mod_pulse_grav";
                _slotName[1] = "mod_pulse_body";
                _slotName[2] = "mod_pulse_gun";
                _slotDesc[0] = "mod_pulse_grav_desc";
                _slotDesc[1] = "mod_pulse_body_desc";
                _slotDesc[2] = "mod_pulse_gun_desc";
                break;
            
            case UnknownEnum.Value_3:
                _modName = "mod_force_name";
                _slotName[0] = "mod_force_grav";
                _slotName[1] = "mod_force_body";
                _slotName[2] = "mod_force_gun";
                _slotDesc[0] = "mod_force_grav_desc";
                _slotDesc[1] = "mod_force_body_desc";
                _slotDesc[2] = "mod_force_gun_desc";
                break;
        }
        
        scrDrawTextCenteredPoint(scrString(_modName), arg0 + 48, arg1 + 9, 8);
        
        for (var i = 0; i < 3; i++)
        {
            if (modSlot[sel] == (i + 1))
            {
                draw_set_color(global.palette[16]);
                draw_rectangle(arg0 + 13, arg1 + 25 + (64 * i), arg0 + 83, arg1 + 80 + (64 * i), 0);
                draw_set_color(global.palette[0]);
            }
            else
            {
                draw_set_color(global.palette[16]);
            }
            
            scrSetFont(global.fontTall);
            draw_text(arg0 + 16, arg1 + 28 + (64 * i), scrString(_slotName[i]));
            scrSetFont(global.fontNoShadow);
            var _str = scrStringSplit(_slotDesc[i], 9, 3);
            
            for (var j = 0; j < 3; j++)
            {
                if (string_pos(".", _str[j]) == 1)
                    draw_text(arg0 + 12, arg1 + 52 + (64 * i) + (8 * j), _str[j]);
                else
                    draw_text(arg0 + 20, arg1 + 52 + (64 * i) + (8 * j), _str[j]);
            }
        }
    }
    
    with (o07_ModAppear)
        draw_self();
    
    scrSetFont(global.fontTerminal);
    draw_set_color(c_white);
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3
}
