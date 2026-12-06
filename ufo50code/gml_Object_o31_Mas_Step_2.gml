if (!instance_exists(oPlayer))
    exit;

var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));
var _yview_previous = _yview;
var _playerCount = instance_number(oPlayer);
var ypl, xpl;

if (_playerCount == 1)
{
    xpl = oPlayer.x;
    ypl = oPlayer.y;
}
else
{
    xpl = 0;
    ypl = 0;
    
    for (var i = 0; i < _playerCount; i++)
    {
        var ptest = instance_find(oPlayer, i);
        
        if (cameraMode == UnknownEnum.Value_3)
            xpl += min(ptest.x, (_xview + 384) - 96);
        else
            xpl += max(ptest.x, _xview + 96);
        
        ypl += max(ptest.y, _yview + 108);
    }
    
    xpl = floor(xpl / _playerCount);
    ypl = floor(ypl / _playerCount);
}

switch (cameraMode)
{
    case UnknownEnum.Value_1:
        if ((_xview % 384) == 0)
        {
            var _yCamTest = clamp(ypl - vBorder, yCMin, yCMax);
            yCam = min(yCam, _yCamTest);
        }
        
        break;
    
    case UnknownEnum.Value_3:
        if ((_yview % 224) == 0)
        {
            var _xCamTest = clamp(xpl - 192, xCMin, xCMax);
            xCam = max(xCam, _xCamTest);
        }
        
        break;
    
    case UnknownEnum.Value_2:
        if ((_yview % 224) == 0)
        {
            var _xCamTest = clamp(xpl - 192, xCMin, xCMax);
            xCam = min(xCam, _xCamTest);
        }
        
        break;
}

if (abs(_yview - yCam) > 3)
{
    if (_yview > yCam)
        _yview -= 3;
    else if (_yview < yCam)
        _yview += 3;
}
else
{
    _yview = yCam;
}

if (abs(_xview - xCam) > 3)
{
    if (_xview > xCam)
        _xview -= 3;
    else if (_xview < xCam)
        _xview += 3;
}
else
{
    _xview = xCam;
}

if (screenshake)
    _yview += (scrChoose(0, 0, 0, 0, 1, 1, 2) * scrChoose(-1, 1));

if (yCamBump > 0)
{
    _yview += yCamBump;
    yCamBump--;
}

if (_yview != _yview_previous)
    update_depth(_yview);

set_view(_xview, _yview);

enum UnknownEnum
{
    Value_1 = 1,
    Value_2,
    Value_3
}
