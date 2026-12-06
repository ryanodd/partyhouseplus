if (state != 20)
    exit;

var _xView = camera_get_view_x(view_get_camera(0));
var _scrollFrame = false;

if (scroll)
{
    if (global.halfTime == 0)
    {
        _scrollFrame = true;
        _xView++;
        set_xview(_xView);
    }
}

for (var i = 0; i < 2; i++)
{
    if (!verify(p[i]))
        continue;
    
    p[i].x = clamp(p[i].x, _xView + 8, (_xView + 384) - 8);
}

var _xEye = -1;
var _yEye = -1;

with (o34_BossEye)
{
    sine += 3;
    sine = scrWrap(sine, 360);
    xsin += (dsin(sine) * 0.2);
    
    if (_scrollFrame)
        x = floor(_xView + 288 + xsin);
    
    _xEye = x;
    _yEye = y;
}

with (o34_BossMas)
{
    if (_xEye != -1 && _yEye != -1)
    {
        xEye = _xEye;
        yEye = _yEye;
    }
}
