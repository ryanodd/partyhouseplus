if (areaWidth == 384 && areaHeight == 216)
    exit;

if (state == 100)
    exit;

if (!instance_exists(o44_Player))
    exit;

var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));
var threshXLeft = 176;
var threshXRight = 144;
var threshY = 96;
var _player_x = o44_Player.x;
var _player_y = o44_Player.y;

if (_player_x < (camera_get_view_x(view_get_camera(0)) + threshXLeft))
    _xview = _player_x - threshXLeft;
else if (_player_x > ((camera_get_view_x(view_get_camera(0)) + 384) - threshXRight))
    _xview = (_player_x - 384) + threshXRight;

if (_player_y < (camera_get_view_y(view_get_camera(0)) + threshY))
    _yview = _player_y - threshY;
else if (_player_y > ((camera_get_view_y(view_get_camera(0)) + 216) - threshY))
    _yview = (_player_y - 216) + threshY;

_xview = clamp(_xview, areaX, (areaX + areaWidth) - 384);
_yview = clamp(_yview, areaY, (areaY + areaHeight) - 216);
set_view(_xview, _yview);
