if (!instance_exists(o01__Player))
    exit;

var threshX = 160;
var threshY = 96;
var areaWidth = 2400;
var areaHeight = 2400;
var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));

if (o01__Player.x < (_xv + threshX))
    _xv = o01__Player.x - threshX;
else if (o01__Player.x > ((_xv + 384) - threshX))
    _xv = (o01__Player.x - 384) + threshX;

if (o01__Player.y < (camera_get_view_y(view_get_camera(0)) + threshY))
    _yv = o01__Player.y - threshY;
else if (o01__Player.y > ((camera_get_view_y(view_get_camera(0)) + 216) - threshY))
    _yv = (o01__Player.y - 216) + threshY;

_xv = clamp(_xv, 0, areaWidth - 384);
_yv = clamp(_yv, 0, areaHeight - 216);
set_view(_xv, _yv);
