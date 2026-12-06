var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));

if (!scrOnScreenDefined(_xview, _yview, 32))
    exit;

var _x = x;
var _y = y;
var _mode = mode;
var _modeFrom = modeFrom;

with (o31_Mas)
{
    if (!(_modeFrom == -1 || _modeFrom == cameraMode))
        exit;
    
    if (cameraMode == UnknownEnum.Value_1 && _yview <= (_y + 32))
    {
        if (_mode == UnknownEnum.Value_3)
        {
            xCMin = _x;
            xCMax = room_width - 384;
        }
        else if (_mode == UnknownEnum.Value_2)
        {
            xCMin = 0;
            xCMax = _x;
        }
        
        yCam = _y;
        cameraMode = _mode;
        cameraModePrevious = cameraMode;
        
        with (other)
            instance_destroy();
        
        exit;
    }
    
    if (cameraMode == UnknownEnum.Value_2 && _xview <= (_x + 32))
    {
        yCMin = 0;
        yCMax = _y;
        xCam = _x;
        cameraMode = _mode;
        cameraModePrevious = cameraMode;
        
        with (other)
            instance_destroy();
        
        exit;
    }
    
    if (cameraMode == UnknownEnum.Value_3 && _xview >= (_x - 32))
    {
        yCMin = 0;
        yCMax = _y;
        xCam = _x;
        cameraMode = _mode;
        cameraModePrevious = cameraMode;
        
        with (other)
            instance_destroy();
        
        exit;
    }
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_2,
    Value_3
}
