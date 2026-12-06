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

var _x = round(x);
var _y = round(y) + (4 * (state == UnknownEnum.Value_3));
var _angle = 0;
var _xscale = 1;

if (canBlock && ((sprite_index == s35_ePhantomKnightVertSlash && img == 2 && state == UnknownEnum.Value_3) || (sprite_index == s35_ePhantomKnightHorzSlash && img == 1 && state == UnknownEnum.Value_3)))
{
    if (sprite_index == s35_ePhantomKnightVertSlash)
    {
        _angle = -45;
        _x += 16;
        _y -= 24;
    }
    else
    {
        _y -= 24;
        _xscale = -1;
        _x += 48;
    }
    
    draw_sprite_ext(s35_ePhantomKnight_Shield, 0, _x, _y, _xscale, 1, _angle, c_black, 1);
}

event_inherited();

if (!canBlock || state == UnknownEnum.Value_m1 || state == UnknownEnum.Value_6 || state == UnknownEnum.Value_m99 || (sprite_index == s35_ePhantomKnightVertSlash && img == 2) || (sprite_index == s35_ePhantomKnightHorzSlash && img == 1 && state == UnknownEnum.Value_3))
    exit;

if (sprite_index == spriteHurt)
{
    if (_my_frame < 3)
    {
        _x += 4;
        _y -= 2;
    }
    else
    {
        _y += 4;
    }
}
else if (sprite_index == s35_ePhantomKnight && state != UnknownEnum.Value_0)
{
    _x += (floor(image_index / 2) % 2);
    _y -= (floor(image_index / 2) % 2);
}

draw_sprite_ext(s35_ePhantomKnight_Shield, 0, _x, _y, 1, 1, _angle, c_white, 1);
gpu_set_fog(false, c_black, 0, 1);

enum UnknownEnum
{
    Value_m99 = -99,
    Value_m1 = -1,
    Value_0,
    Value_3 = 3,
    Value_6 = 6
}
