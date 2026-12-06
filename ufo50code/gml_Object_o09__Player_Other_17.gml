var _xv = camera_get_view_x(view_get_camera(0));
var _xmin = x;
var _xmax = x;

if (o09__Game.sector == 0 && _xv == 0)
    _xmin = _xv - 64;
else
    _xmin = max(_xv, o09__Game.areaX);

if (o09__Game.autoScroll)
    _xmax = _xv + 384;
else
    _xmax = o09__Game.areaX + o09__Game.areaWidth;

if (y < o09__Game.areaY)
    y = o09__Game.areaY;

var _padding = 8;
x = clamp(x, _xmin + _padding, _xmax - _padding);
