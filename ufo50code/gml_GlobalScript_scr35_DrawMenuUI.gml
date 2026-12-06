function scr35_DrawMenuUI()
{
    var _str = scrStringSplit("interaction_prompt", 26, 3);
    var _w = 128;
    var _h = ceil(scrDrawTextBoxGetHeight(_str, 32, 10, 3) / 4) * 4;
    var _x = camera_get_view_x(view_get_camera(0)) + 72;
    var _y = camera_get_view_y(view_get_camera(0)) + 8;
    
    if (gameState != UnknownEnum.Value_3)
        textBoxLerp = max(textBoxLerp, 2);
    
    if (gameState == UnknownEnum.Value_3)
    {
        if (instance_exists(oTextBox))
            exit;
        
        textBoxLerp = approach(textBoxLerp, 2, 0.1 + (0.1 * (textBoxLerp > 1)));
        scrDrawMenuBorder(_x + (floor((108 - (108 * min(1, textBoxLerp))) / 16) * 16), _y, ceil((20 + (220 * min(1, textBoxLerp))) / 16) * 16, _h);
        
        if (textBoxLerp < 1)
            exit;
    }
    else
    {
        scrDrawMenuBorder(camera_get_view_x(view_get_camera(0)) + 72, camera_get_view_y(view_get_camera(0)) + 8, 240, _h);
    }
    
    draw_text(_x + 16, _y + 12, _str[0]);
    draw_text(_x + 16, _y + 22, _str[1]);
    draw_text(_x + 16, _y + 32, _str[2]);
    var _wait_text = scrString("menu_option_wait");
    var _inventory_text = scrString("menu_option_inv");
    var _give = 0;
    
    with (o35_iRedKnight)
    {
        if (ox == other.pX && oy == other.pY)
            _give = 1;
    }
    
    with (o35_iCrone)
    {
        if (ox == other.pX && oy == other.pY)
            _give = 2;
    }
    
    if (_give == 1)
        _inventory_text += ("/" + scrString("inventory_give"));
    else if (_give == 2)
        _inventory_text += ("/" + scrString("inventory_sell"));
    
    _w = max(string_width(_inventory_text) + 32, string_width(_wait_text) + 32, _w);
    
    for (var i = 0; i < ds_list_size(interactList); i++)
    {
        var _obj = ds_list_find_value(interactList, i);
        
        if (_obj > 0)
        {
            for (var _z = 0; _z < array_length(_obj.interactName); _z++)
                _w = max(string_width(_obj.interactName[_z]) + 32, _w);
        }
    }
    
    _x += 8;
    _y = (_y + _h) - 12;
    
    if (gameState == UnknownEnum.Value_3)
        scrDrawMenuBorder(_x, _y, _w, 17 + (ceil((10 * ds_list_size(interactList) * clamp(textBoxLerp - 1, 0, 1)) / 10) * 10));
    else
        scrDrawMenuBorder(_x, _y, _w, 17 + (10 * ds_list_size(interactList)));
    
    _x += 16;
    _y += 10;
    
    if (textBoxLerp < 2)
        exit;
    
    draw_set_color(c_white);
    draw_set_halign(fa_left);
    var _k = 0;
    
    for (var i = 0; i < ds_list_size(interactList); i++)
    {
        var _o = 0;
        var _obj = ds_list_find_value(interactList, i);
        
        if (i == interactSelect)
        {
            _o = 8;
            draw_text(_x, _y + (10 * i), ">");
            draw_set_color(global.palette[3]);
        }
        
        if (_obj > 0 && instance_exists(_obj))
        {
            if (i > 0 && _obj == ds_list_find_value(interactList, i - 1))
                _k++;
            else
                _k = 0;
            
            draw_text(_x + _o, _y + (10 * i), _obj.interactName[_k]);
        }
        else
        {
            switch (_obj)
            {
                case -1:
                    draw_text(_x + _o, _y + (10 * i), _wait_text);
                    break;
                
                case -2:
                    draw_text(_x + _o, _y + (10 * i), _inventory_text);
                    break;
            }
        }
        
        draw_set_color(global.palette[0]);
    }
    
    if (gameState == UnknownEnum.Value_4 || gameState == UnknownEnum.Value_7)
        scr35_DrawInventoryUI(_x, _y);
}

enum UnknownEnum
{
    Value_3 = 3,
    Value_4,
    Value_7 = 7
}
