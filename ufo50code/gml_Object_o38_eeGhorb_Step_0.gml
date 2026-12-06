var xm = x + sign(xsp);
var ym = y + sign(ysp);
var _xLeft = camera_get_view_x(view_get_camera(0)) + 12;
var _xRight = (camera_get_view_x(view_get_camera(0)) + 384) - 12;
var _yTop = camera_get_view_y(view_get_camera(0)) + 12;
var _yBottom = (camera_get_view_y(view_get_camera(0)) + 216) - 12;

if (xm < _xLeft || xm > _xRight)
    xsp *= -1;

if (ym < _yTop || ym > _yBottom)
    ysp *= -1;

xx += xsp;
yy += ysp;
xx = clamp(xx, _xLeft, _xRight);
x = round(xx);
y = round(yy);
