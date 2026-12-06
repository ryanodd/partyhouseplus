var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));

for (var i = 0; i <= 384; i += 16)
{
    var xd = _xv + i;
    draw_sprite(bg46_PhotoShootVoid, 0, _xv, _yv + 64);
    draw_sprite_ext(s46_BGvoid, 0, xd - xOff[0], _yv + 32, 1, -1, 0, c_white, 1);
    draw_sprite_ext(s46_BGvoid, 1, xd - xOff[1], _yv + 48, 1, -1, 0, c_white, 1);
    draw_sprite_ext(s46_BGvoid, 2, xd - xOff[2], _yv + 64, 1, -1, 0, c_white, 1);
    draw_sprite(s46_BGvoid, 0, xd - xOff[0], (_yv + 192) - 16);
    draw_sprite(s46_BGvoid, 1, xd - xOff[1], (_yv + 176) - 16);
    draw_sprite(s46_BGvoid, 2, xd - xOff[2], (_yv + 160) - 16);
}
