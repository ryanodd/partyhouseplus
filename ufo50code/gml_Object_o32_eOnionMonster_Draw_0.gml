xprevious = x;
yprevious = y;
var _x = round(x);
var _y = round(y - 4);
draw_ellipse_color(_x - 9, (_y - 8 - groundLevel) + 2, _x + 7, ((_y + 6) - groundLevel) + 2, c_black, c_black, 0);
draw_sprite(sprite_index, 1 + round((faceDir / 45) % 7), x, y + zHeight);
draw_sprite(sprite_index, 9 + floor(legFrame), x, y + zHeight);
draw_sprite(sprite_index, 13, x, y + zHeight);

for (var i = 0; i < 4; i++)
{
    x = xprevious + lengthdir_x(room_width, i * 90);
    y = yprevious + lengthdir_y(room_width, i * 90);
    _x = round(x);
    _y = round(y - 4);
    draw_ellipse_color(_x - 9, (_y - 8 - groundLevel) + 2, _x + 7, ((_y + 6) - groundLevel) + 2, c_black, c_black, 0);
    draw_sprite(sprite_index, 1 + round((faceDir / 45) % 7), x, y + zHeight);
    draw_sprite(sprite_index, 9 + floor(legFrame), x, y + zHeight);
    draw_sprite(sprite_index, 13, x, y + zHeight);
}

x = xprevious;
y = yprevious;
