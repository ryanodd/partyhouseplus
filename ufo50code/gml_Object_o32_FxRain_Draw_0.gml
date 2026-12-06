var xv = camera_get_view_x(view_get_camera(0)) + 96 + 8;
var yv = camera_get_view_y(view_get_camera(0)) + 8;
var wv = 280;
var hv = 200;

repeat (10)
{
    var _x = scrIRandomRange(xv, xv + wv) & -16;
    var _y = scrIRandomRange(yv, yv + hv) & -16;
    draw_sprite(s32_FxRain, scrIRandomRange(0, 2), _x, _y);
}
