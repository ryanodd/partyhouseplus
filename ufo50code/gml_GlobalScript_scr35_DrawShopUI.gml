function scr35_DrawShopUI()
{
    if (instance_exists(oTextBox))
        exit;
    
    var _x = camera_get_view_x(view_get_camera(0)) + 88;
    var _buy = shopWith.itemList;
    var _w = 128;
    
    for (var i = 0; i < ds_list_size(_buy); i++)
    {
        var _traits = scr35_EquipmentTraits(ds_list_find_value(_buy, i));
        _w = max(string_width(scrStringFormat(scrString("crone_trade_format"), _traits[0], scr35_ItemCost(_traits[0]))) + 32, _w);
    }
    
    var _str = "";
    
    if (!stealing)
        _str = scrStringSplit("crone_trade_dialog", 24, 3);
    else
        _str = scrStringSplit("crone_steal_dialog", 24, 3);
    
    var _h = scrDrawTextBoxGetHeight(_str, 32, 12, 3);
    scrDrawMenuBorder(camera_get_view_x(view_get_camera(0)) + 72, camera_get_view_y(view_get_camera(0)) + 8, 240, _h);
    draw_text(_x, camera_get_view_y(view_get_camera(0)) + 20, _str[0]);
    draw_text(_x, camera_get_view_y(view_get_camera(0)) + 32, _str[1]);
    draw_text(_x, camera_get_view_y(view_get_camera(0)) + 44, _str[2]);
    _h += 3;
    scrDrawMenuBorder(_x - 8, (camera_get_view_y(view_get_camera(0)) + _h) - 7, _w, 17 + (10 * ds_list_size(_buy)));
    _x += 8;
    
    for (var i = 0; i < ds_list_size(_buy); i++)
    {
        var _o = 0;
        var _traits = scr35_EquipmentTraits(ds_list_find_value(_buy, i));
        draw_set_halign(fa_left);
        
        if (i == inventorySelect)
        {
            _o += 8;
            draw_text(_x, camera_get_view_y(view_get_camera(0)) + _h + 3 + (10 * i), ">");
            draw_set_color(global.palette[3]);
        }
        
        draw_text(_x + _o, camera_get_view_y(view_get_camera(0)) + _h + 3 + (10 * i), _traits[0]);
        draw_set_halign(fa_right);
        
        if (!stealing)
            draw_text(camera_get_view_x(view_get_camera(0)) + 64 + _w, camera_get_view_y(view_get_camera(0)) + _h + 3 + (10 * i), scrStringFormat(scrString("crone_trade_format"), "", scr35_ItemCost(ds_list_find_value(_buy, i))));
        
        draw_set_color(global.palette[0]);
    }
    
    draw_set_halign(fa_left);
    
    if (!instance_exists(oTextBox))
    {
        var _s = scrStringFormat(scrString("item_gem_plural"), gemCount);
        scrDrawMenuBorder(_x - 8, camera_get_view_y(view_get_camera(0)) + _h + (10 * ds_list_size(_buy)), string_width(_s) + 16, 24);
        
        if (gemCount < scr35_ItemCost(ds_list_find_value(_buy, inventorySelect)))
            draw_set_color(global.palette[9]);
        
        draw_text(_x, camera_get_view_y(view_get_camera(0)) + _h + 9 + (10 * ds_list_size(_buy)), _s);
        draw_set_color(global.palette[0]);
    }
}
