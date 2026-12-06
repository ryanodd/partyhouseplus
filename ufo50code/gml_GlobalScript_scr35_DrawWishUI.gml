function scr35_DrawWishUI()
{
    if (instance_exists(oTextBox))
        exit;
    
    var _xview = camera_get_view_x(view_get_camera(0));
    var _yview = camera_get_view_y(view_get_camera(0));
    var _optionCount = 3;
    
    if (scr35_PlayerHasItem(UnknownEnum.Value_11))
        _optionCount = 4;
    
    var _wishText = array_create(_optionCount);
    _wishText[0] = scrString("wishwell_choice_1");
    _wishText[1] = scrString("wishwell_choice_2");
    _wishText[2] = scrString("wishwell_choice_3");
    _wishText[3] = scrString("wishwell_choice_4");
    var _w = 128;
    
    for (var i = 0; i < _optionCount; i++)
        _w = max(string_width(_wishText[i]) + 32, _w);
    
    var _str = scrStringSplit("wishwell_dialog", 26, 3);
    var _x = _xview + 72;
    var _y = _yview + 8;
    var _h = scrDrawTextBoxGetHeight(_str, 36, 10, 3);
    scrDrawMenuBorder(_x, _y, 240, _h);
    draw_text(_x + 16, _y + 12, _str[0]);
    draw_text(_x + 16, _y + 22, _str[1]);
    draw_text(_x + 16, _y + 32, _str[2]);
    scrDrawMenuBorder(_xview + 80, (_yview + _h) - 7, _w, 17 + (10 * _optionCount));
    
    for (var i = 0; i < _optionCount; i++)
    {
        var _choice = _wishText[i];
        
        if (i == inventorySelect)
        {
            draw_set_color(global.palette[3]);
            _choice = ">" + _choice;
        }
        
        draw_set_halign(fa_left);
        draw_text(_xview + 96, _yview + _h + 3 + (10 * i), _choice);
        draw_set_color(global.palette[0]);
    }
    
    draw_set_halign(fa_left);
}

enum UnknownEnum
{
    Value_11 = 11
}
