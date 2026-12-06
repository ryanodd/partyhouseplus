var ICON_SHIFT_X = 3;
var ICON_SHIFT_Y = 1;
var _yp = y;
y = round(clamp(y, yOrig - 4, yOrig + 4));
draw_sprite(sIconShadow, global.BG_SHADOW_IMG[global.libraryBG], x + 2, yOrig + 2);

if (!excluded)
{
    var _img = 0;
    
    if (!active)
        _img = 1;
    else if (!dustedOff)
        _img = 1;
    else if (winStatus == global.GOLD_WIN)
        _img = 2;
    else if (winStatus == global.CHERRY_WIN)
        _img = 3;
    
    if (state == 1 && flash < 3)
        _img = 4;
    
    if (state == 2 && flash < 3)
        _img = 4;
    
    draw_sprite(sprite_index, _img, x, y);
    
    if (active)
    {
        if (dustedOff)
        {
            draw_sprite(sIconGraphics, (myMonoIcon - 1) * 2, x + ICON_SHIFT_X, y + ICON_SHIFT_Y);
        }
        else
        {
            draw_sprite(sIconGraphics, ((myMonoIcon - 1) * 2) + 1, x + ICON_SHIFT_X, y + ICON_SHIFT_Y);
            draw_sprite_ext(sIconCobwebFull, iconID % 6, x, y, 1, 1, 0, c_white, 1);
        }
    }
}

var _textAppear = unveilTime[0] + unveilTime[1] + unveilTime[2] + unveilTime[3];

if (state == 2 && lerptime >= _textAppear)
{
    for (var i = 1; i < (string_length(myName) + 1); i++)
    {
        var _yOff = ((lerptime - unveilTime[3]) * 10) - (i * 20);
        var _letterYOffset = lengthdir_y(8, clamp(_yOff, 270, 1080));
        _letterYOffset = max(_letterYOffset, 0);
        
        if (lengthdir_y(8, clamp(_yOff, 810, 1080)) >= 0)
            draw_text(((x + (8 * i)) - (4 * string_length(myName))) + 8, y - 16 - _letterYOffset, string_char_at(myName, i));
    }
}

y = _yp;
