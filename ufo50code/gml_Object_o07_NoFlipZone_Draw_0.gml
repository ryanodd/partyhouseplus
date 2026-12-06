var _flip = 0;
var _overlap = false;
var _yoffset = 0;
var _timescale = 0.15;

with (o07_Player)
{
    _flip = yscale;
    
    if (place_meeting(x, y, o07_NoFlipZone))
        _overlap = true;
}

if (_flip == -1)
    _yoffset = (image_yscale * 16) - 16;

var _time = floor(generalTimer * _timescale);
draw_set_color(c_black);
draw_rectangle(x, y, (x + (16 * image_xscale)) - 1, (y + (16 * image_yscale)) - 1, false);
draw_set_color(global.palette[30]);
var i = 0;
var w = 16 + (x % 48);

while (i < (image_xscale * 16))
{
    w = (w + 16) % 96;
    
    if (w == 0)
        w = 16;
    
    _x1 = clamp(x + i, x, (x + (image_xscale * 16)) - 1);
    _x2 = clamp(x + i + w, x, (x + (image_xscale * 16)) - 1);
    var _y1 = clamp(y + ((_time % max(image_yscale, 8)) * 16 * _flip) + _yoffset, y, (y + (image_yscale * 16)) - 1);
    var _y2 = clamp(y + ((_time % max(image_yscale, 8)) * 16 * _flip) + _yoffset + 15, y, (y + (image_yscale * 16)) - 1);
    
    if (_y1 != _y2 && _x1 != _x2)
        draw_rectangle(_x1, _y1, _x2 - 1, _y2, 0);
    
    _time += (floor(image_yscale * 0.3) + floor(w / 16));
    i += w;
}

var _x1 = clamp((floor(o07_Player.x / 16) * 16) - 16, x, (x + (image_xscale * 16)) - 1);
var _x2 = clamp((ceil(o07_Player.x / 16) * 16) + 15, x, (x + (image_xscale * 16)) - 1);

if (_x1 != _x2)
{
    draw_set_color(global.palette[25]);
    draw_rectangle(_x1, y, _x2, (y + (image_yscale * 16)) - 1, false);
    draw_set_color(global.palette[24]);
}

draw_sprite_ext(bg07_GravGunsNoFlip, 0, x, y, image_xscale / 2, image_yscale / 2, 0, c_white, 1);
