function scr35_DrawInventoryUI(arg0, arg1)
{
    var _x = arg0;
    var _y = arg1;
    _x -= 8;
    _y += ((interactSelect * 10) + 10);
    
    if (gameState != UnknownEnum.Value_4)
        textBoxLerp = max(textBoxLerp, 3);
    
    var _inv = ds_map_find_value(myInventory, "ITEM_LIST");
    var _w = 128;
    
    for (var i = 0; i < ds_list_size(_inv); i++)
    {
        var _traits = scr35_EquipmentTraits(ds_list_find_value(_inv, i));
        _w = max((ceil(string_width(_traits[0]) / 8) * 8) + 40, _w);
    }
    
    textBoxLerp = approach(textBoxLerp, 3, 0.2);
    scrDrawMenuBorder(_x, _y, _w, (17 + (ceil((10 * ds_list_size(_inv) * clamp(textBoxLerp - 2, 0, 1)) / 4) * 4)) - 1);
    
    if (textBoxLerp < 3)
        exit;
    
    _x += 16;
    _y += 10;
    
    for (var i = 0; i < ds_list_size(_inv); i++)
    {
        var _o = 0;
        var _traits = scr35_EquipmentTraits(ds_list_find_value(_inv, i));
        
        if (_traits[1] == 0 && _traits[4] > statSTR)
            draw_set_color(global.palette[9]);
        
        if (i == inventorySelect)
        {
            draw_text(_x, _y + (10 * i), ">");
            draw_set_color(global.palette[3]);
            _o = 8;
        }
        
        var _eq = ds_map_find_value(myInventory, "EQUIPPED_SELECTION");
        
        if (_eq[0] == i || _eq[1] == i || _eq[2] == i || _eq[3] == i)
        {
            if (_o == 0)
            {
                draw_set_color(global.palette[4]);
                draw_text(_x + _o, _y + (10 * i), scrStringFormat("*{}", _traits[0]));
            }
            else
            {
                draw_text((_x + _o) - 8, _y + (10 * i), scrStringFormat(" *{}", _traits[0]));
            }
        }
        else if (ds_list_find_value(_inv, i) == UnknownEnum.Value_40)
        {
            draw_text(_x + _o, _y + (10 * i), scrStringFormat("{0} ({1})", _traits[0], gemCount));
        }
        else if (ds_list_find_value(_inv, i) == UnknownEnum.Value_39)
        {
            draw_text(_x + _o, _y + (10 * i), scrStringFormat("{0} ({1})", _traits[0], keyCount));
        }
        else
        {
            draw_text(_x + _o, _y + (10 * i), _traits[0]);
        }
        
        draw_set_color(global.palette[0]);
    }
    
    if (gameState == UnknownEnum.Value_7)
    {
        var _give = 0;
        var _traits = scr35_EquipmentTraits(ds_list_find_value(_inv, inventorySelect));
        var _dropname = scrString("inventory_drop");
        var _usename;
        
        if (_traits[1] == 0 || _traits[1] == 1 || _traits[1] == 2)
            _usename = scrString("inventory_equip");
        else if (_traits[1] == 3)
            _usename = scrString("inventory_use");
        else if (_traits[1] == 4)
            _usename = scrString("inventory_hold");
        
        _y += ((10 * inventorySelect) + 6);
        _w = string_width(_usename) + string_width(scrString("inventory_drop")) + 64;
        scrDrawMenuBorder(_x, _y, _w, 24);
        _y += 9;
        var _xx = _x;
        
        if (inventoryAction == 0)
        {
            draw_set_color(global.palette[3]);
            _usename = scrStringFormat(">{0}", _usename);
            _xx -= 8;
        }
        
        draw_text(_xx + 16, _y, _usename);
        draw_set_color(global.palette[0]);
        _xx = _x;
        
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
        {
            _dropname = scrString("inventory_give");
            
            if ((floor(current_time / 500) % 2) == 0)
                draw_set_color(global.palette[7]);
        }
        else if (_give == 2)
        {
            _dropname = scrString("inventory_sell");
            
            if ((floor(current_time / 500) % 2) == 0)
                draw_set_color(global.palette[3]);
        }
        
        if (inventoryAction == 1)
        {
            draw_set_color(global.palette[3]);
            _dropname = scrStringFormat(">{0}", _dropname);
        }
        
        draw_text((_xx + _w) - 16 - string_width(_dropname), _y, _dropname);
        draw_set_color(global.palette[0]);
    }
}

enum UnknownEnum
{
    Value_4 = 4,
    Value_7 = 7,
    Value_39 = 39,
    Value_40
}
