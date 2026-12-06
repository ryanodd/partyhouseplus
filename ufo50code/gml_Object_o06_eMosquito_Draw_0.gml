if (!in_view)
    exit;

var _x = round(x + lengthdir_x(min(2, wobble * 0.5), wobble * 60));
var _yoff;

if (latchOn == -4)
{
    _yoff = lengthdir_x(2, current_time / 10);
    draw_sprite(s06_Shadow, 0, x, y);
}
else
{
    _yoff = 0;
}

if (isHurt > 0)
    draw_sprite_ext(sprite_index, image_index, _x, y - z, image_xscale, image_yscale, image_angle, c_white, 1);
else
    draw_sprite_ext(sprite_index, image_index, _x, (y - z) + _yoff, image_xscale, image_yscale, image_angle, c_white, 1);
