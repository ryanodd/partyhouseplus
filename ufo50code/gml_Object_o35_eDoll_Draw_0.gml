if (state == UnknownEnum.Value_m99 && sprite_index == spriteDie && image_index == (image_number - 1))
{
    isVanishing++;
    
    if (isVanishing > 80)
        instance_destroy();
    else if ((isVanishing % 8) < 4)
        exit;
}

var _my_frame = -1;

switch (state)
{
    case 0:
        _my_frame = 0;
        break;
    
    case 1:
        sprite_index = spriteIdle;
        _my_frame = -1;
        break;
    
    case 3:
    case 4:
    case 5:
    case -99:
        _my_frame = img;
        break;
    
    default:
        _my_frame = -1;
        break;
}

if (ds_map_exists(string_offsets, sprite_index))
{
    var _a = ds_map_find_value(string_offsets, sprite_index);
    var _f = floor(image_index);
    
    if (_my_frame != -1)
        _f = img % 3;
    
    if (inForeground)
        draw_set_color(global.palette[26]);
    else
        draw_set_color(global.palette[24]);
    
    for (var _i = 3; _i >= 0; _i--)
    {
        if (_i == 1 && inForeground)
            draw_set_color(global.palette[2]);
        
        var _lx = [];
        var _ly = [];
        
        switch (_i)
        {
            case 0:
                _lx = _a.arm_lef_x;
                _ly = _a.arm_lef_y;
                break;
            
            case 1:
                _lx = _a.arm_rig_x;
                _ly = _a.arm_rig_y;
                break;
            
            case 2:
                _lx = _a.leg_lef_x;
                _ly = _a.leg_lef_y;
                break;
            
            case 3:
                _lx = _a.leg_rig_x;
                _ly = _a.leg_rig_y;
                break;
        }
        
        _f = clamp(_f, 0, min(array_length(_lx), array_length(_ly)));
        var _x = round((x + _lx[_f]) - sprite_xoffset);
        var _y = round((y + _ly[_f]) - sprite_yoffset);
        draw_line_width(lerp(x, _x, 0.5), -4, _x, _y, clamp(128 / _y, 1, 1.5));
    }
    
    draw_set_color(global.palette[0]);
}

event_inherited();

enum UnknownEnum
{
    Value_m99 = -99
}
