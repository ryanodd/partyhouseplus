function scrTextPopup(arg0, arg1, arg2, arg3)
{
    var _str = arg2;
    var _wid = string_width(_str);
    var _hgt = string_height(_str);
    var _xv = camera_get_view_x(view_get_camera(0));
    var _yv = camera_get_view_y(view_get_camera(0));
    var _text = instance_create_depth(clamp(arg0, _xv + _wid, (_xv + 384) - _wid), clamp(arg1, _yv + _hgt, (_yv + 216) - _hgt), 0, oFX_Text);
    
    with (_text)
    {
        str = _str;
        
        if (arg3 != -1)
            alarm[0] = arg3;
    }
    
    return _text;
}
