if (instance_exists(oDCut))
    exit;

if (state == UnknownEnum.Value_4)
    exit;

var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));

if (introPlaying != 0)
{
    if (!instance_exists(oTextBox))
    {
        draw_set_color(c_black);
        draw_rectangle(_xview, _yview, _xview + 384, _yview + 216, false);
        draw_set_color(c_white);
    }
    
    if (introPlaying == 1)
    {
        if (!instance_exists(oTextBox))
        {
            if (introCount > 810)
                draw_clear(global.palette[15]);
            else
                draw_clear(global.palette[24]);
            
            draw_sprite(s07_IntroVainger, clamp((introCount - 800) / 4, 0, 4), _xview, round((_yview - 300) + min(introCount / 2, 340)));
        }
        
        if (introSkip > 10)
            draw_sprite(sDCutSkip, min((introSkip - 10) div 10, 4), (_xview + 384) - 32, (_yview + 216) - 8);
        
        exit;
    }
    else if (introPlaying == 2 && introCount < 100)
    {
        scrSetFont(global.fontTall);
        var _locationName = "";
        
        switch (room)
        {
            case rm07_GravGuns:
                _locationName = scrString("ui_location_zone1");
                break;
            
            case rm07_GravGuns2:
                _locationName = scrString("ui_location_zone2");
                break;
            
            case rm07_GravGuns3:
                _locationName = scrString("ui_location_zone3");
                break;
            
            case rm07_GravGuns4:
                _locationName = scrString("ui_location_zone4");
                break;
        }
        
        scrDrawTextCentered(_locationName, _xview, (_yview + 108) - 8, 8, 384);
        exit;
    }
}

switch (state)
{
    case UnknownEnum.Value_m99:
        scr07_DrawDeathUI(_xview, _yview);
        break;
    
    case UnknownEnum.Value_100:
        break;
    
    case UnknownEnum.Value_0:
        scr07_DrawGameUI(_xview, _yview);
        break;
    
    case UnknownEnum.Value_2:
        scr07_DrawModUI(_xview, _yview);
        break;
    
    case UnknownEnum.Value_3:
        scr07_DrawMapUI(_xview, _yview);
        break;
}

if (false && debugOn && debugDisp)
{
    var _viewx = _xview;
    var _viewy = _yview;
    var _k = 0;
    var _hasMods = true;
    
    for (var i = 0; i < 4; i++)
    {
        if (modSlot[i] == 0)
        {
            _hasMods = false;
            break;
        }
    }
    
    var _hasCodes = true;
    
    for (var i = 0; i < 4; i++)
    {
        if (codes[i] == 0)
        {
            _hasCodes = false;
            break;
        }
    }
    
    var _screenheight;
    
    if (room == rm07_GravGuns)
        _screenheight = screenHeight;
    else
        _screenheight = screenHeightEx;
    
    scrSetFont(global.fontDefault);
    
    if (state != UnknownEnum.Value_2 && state != UnknownEnum.Value_3)
    {
        draw_set_alpha(0.8);
        draw_set_color(c_dkgray);
        draw_rectangle(camera_get_view_x(view_get_camera(0)) + 63, _viewy + 8, camera_get_view_x(view_get_camera(0)) + 64 + 72, _viewy + 23, false);
        draw_rectangle(camera_get_view_x(view_get_camera(0)) + 64 + 72, _viewy + 8, (camera_get_view_x(view_get_camera(0)) + 384) - 8, _viewy + 32, false);
        draw_rectangle(camera_get_view_x(view_get_camera(0)) + 8, (_viewy + 216) - 16, camera_get_view_x(view_get_camera(0)) + 8 + string_width("SHORTCUTS:"), (_viewy + 216) - 24, false);
        draw_rectangle(camera_get_view_x(view_get_camera(0)) + 8, (_viewy + 216) - 8, (camera_get_view_x(view_get_camera(0)) + 384) - 8, (_viewy + 216) - 16, false);
        draw_set_alpha(1);
        draw_set_color(c_white);
        _k += 1;
        draw_text(_viewx + 64, _viewy + (_k * 8), "GOD MODE");
        _k += 1;
        draw_text(_viewx + 64, _viewy + (_k * 8), "STATE: " + string(state));
        _k += 1;
        draw_text(_viewx + 64, _viewy + (_k * 8), "PLAYR: " + string(o07_Player.state));
        _k = 0;
        _viewx += 72;
        draw_set_color(c_aqua);
        draw_rectangle(_viewx + 64, _viewy + 8, (camera_get_view_x(view_get_camera(0)) + 384) - 8, _viewy + 14, false);
        draw_set_color(c_orange);
        draw_rectangle(camera_get_view_x(view_get_camera(0)) + 8, (_viewy + 216) - 6, (camera_get_view_x(view_get_camera(0)) + 384) - 8, (_viewy + 216) - 16, true);
        draw_set_color(c_yellow);
        _k += 1;
        draw_text(_viewx + 64, _viewy + (_k * 8), "AREA:  " + string(currArea));
        _viewy += 1;
        draw_rectangle(_viewx + 64, _viewy + 14, (camera_get_view_x(view_get_camera(0)) + 384) - 8, _viewy + 32, true);
        draw_set_color(c_aqua);
        _k += 1;
        draw_text(_viewx + 64, _viewy + (_k * 8), $" X/Y: {areaX},{areaY}\n     {areaX / screenWidth},{areaY / _screenheight}");
        _k += 1;
        _k = 1;
        _viewx += 120;
        _k += 1;
        draw_text(_viewx + 64, _viewy + (_k * 8), $" W/H: {areaWidth},{areaHeight}\n     {areaWidth / screenWidth},{areaHeight / _screenheight}");
        _k += 1;
        draw_set_color(c_white);
        draw_set_halign(fa_right);
        _viewx += ((screenWidth * 0.5) - 6);
        _k += 1.2;
        
        with (o07_Player)
            draw_text(_viewx, _viewy + (_k * 8), string(x) + "," + string(y));
        
        draw_set_halign(fa_left);
        
        if (state == UnknownEnum.Value_0)
        {
            draw_set_color(c_white);
            _k = 0;
            _viewx = camera_get_view_x(view_get_camera(0)) + 8;
            _viewy = (_viewy + 216) - 32;
            draw_set_color(c_orange);
            _k += 1;
            draw_text(_viewx, _viewy + (_k * 8), "SHORTCUTS:");
            draw_text((_viewx + 384) - string_width("PRESS SHIFT FOR MORE") - 8, _viewy + (_k * 8), "PRESS SHIFT FOR MORE");
            var _str = "";
            
            if (!_hasMods)
                _str += "+MODS:[5] ";
            else
                _str += "-MODS:[5] ";
            
            if (!_hasCodes)
                _str += "+CODE:[6]";
            else
                _str += "-CODE:[6]";
            
            if (keyboard_check(vk_shift))
            {
                _str = "BOSS:[5]";
                
                if (room == rm07_GravGuns)
                    _str = "JUMP TO ZONE: <2],[3],[4] " + _str;
                
                if (room == rm07_GravGuns2)
                {
                    _str = "JUMP TO ZONE: <1],[3],[4] " + _str;
                    _str += " BOSS:[6]";
                }
                
                if (room == rm07_GravGuns3)
                    _str = "JUMP TO ZONE: [1],[2],[4] " + _str;
                
                if (room == rm07_GravGuns4)
                    _str = "JUMP TO ZONE: [1],[2],[3] " + _str;
            }
            else
            {
                if (room == rm07_GravGuns)
                    _str = "JUMP TO ZONE: [2>,[3],[4] " + _str;
                
                if (room == rm07_GravGuns2)
                    _str = "JUMP TO ZONE: [1>,[3],[4] " + _str;
                
                if (room == rm07_GravGuns3)
                    _str = "JUMP TO ZONE: [1],[2],[4] " + _str;
                
                if (room == rm07_GravGuns4)
                    _str = "JUMP TO ZONE: [1],[2],[3] " + _str;
            }
            
            draw_set_color(c_ltgray);
            _k += 1;
            draw_text(_viewx + 8, _viewy + (_k * 8) + 1, _str);
            scr07_BossXRoom().draw();
        }
        
        with (o07_Player)
        {
            var _spritename = sprite_get_name(sprite_index);
            draw_text(x, y, string_copy(string_upper(_spritename), 4, string_length(_spritename) - 3));
        }
    }
    else if (state == UnknownEnum.Value_2)
    {
        draw_set_alpha(0.8);
        draw_set_color(c_dkgray);
        draw_rectangle(camera_get_view_x(view_get_camera(0)) + 224, _viewy + 6, camera_get_view_x(view_get_camera(0)) + 264 + 108, _viewy + 80, false);
        draw_set_alpha(1);
        draw_set_color(c_white);
        draw_rectangle(camera_get_view_x(view_get_camera(0)) + 224, _viewy + 6, camera_get_view_x(view_get_camera(0)) + 264 + 108, _viewy + 80, true);
        _k += 1;
        draw_text(_viewx + 226, _viewy + (_k * 8), "DEBUG!");
        _k += 1;
        _k += 1;
        draw_text(_viewx + 226, _viewy + (_k * 8), "STABILIZERS: " + string(modLimit));
        draw_set_color(c_aqua);
        _k += 1;
        draw_text(_viewx + 226, _viewy + (_k * 8), " [PGUP/+]: +1# [PGDN/-]: -1");
        draw_set_color(c_white);
        _k += 1;
        _k += 1;
        draw_text(_viewx + 226, _viewy + (_k * 8), "SELECTED:");
        draw_set_color(c_red);
        _k += 1;
        draw_text(_viewx + 226, _viewy + (_k * 8), " [DELETE]: REMOVE");
        draw_set_color(c_lime);
        _k += 1;
        draw_text(_viewx + 226, _viewy + (_k * 8), " [HOME]: ADD LEFT");
        _k += 1;
        draw_text(_viewx + 226, _viewy + (_k * 8), " [END]: ADD RIGHT");
        draw_set_color(c_white);
    }
    
    scrSetFont(global.fontTerminal);
}

enum UnknownEnum
{
    Value_m99 = -99,
    Value_0 = 0,
    Value_2 = 2,
    Value_3,
    Value_4,
    Value_100 = 100
}
