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
    case 3:
    case 4:
    case 5:
    case -99:
        _my_frame = img;
        break;
    
    case 0:
        _my_frame = 0;
        break;
    
    default:
        _my_frame = -1;
        break;
}

if (sprite_index == spriteDie)
{
    instance_destroy(o35_eBroodQueenArm);
    event_inherited();
    exit;
}

var _draw_x = floor(x);
var _draw_y = floor(y);

if (sprite_index != spriteDie)
{
    if (!inForeground)
        draw_sprite_ext(s35_eBroodButt, x div 2, _draw_x, _draw_y, 1, 1, 0, c_black, 1);
    else if (sprite_index == spriteIntro && global.canDoShaders)
        draw_sprite_ext(s35_eBroodButt, x div 2, _draw_x, _draw_y, 1, 1, 0, merge_color(c_black, c_white, min(image_index / 3, 1)), 1);
    else
        draw_sprite(s35_eBroodButt, x div 2, _draw_x, _draw_y);
}

event_inherited();

if ((state == UnknownEnum.Value_0 || state == UnknownEnum.Value_1 || state == UnknownEnum.Value_2) && !inForeground)
    draw_sprite(s35_eBroodEyes, 0, _draw_x, _draw_y);

enum UnknownEnum
{
    Value_m99 = -99,
    Value_0 = 0,
    Value_1,
    Value_2
}
