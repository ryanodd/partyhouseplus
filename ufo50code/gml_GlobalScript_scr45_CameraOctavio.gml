function scr45_CameraOctavio()
{
    var threshX = 160;
    var threshY = 96;
    var _xview = camera_get_view_x(view_get_camera(0));
    var _yview = camera_get_view_y(view_get_camera(0));
    
    if (room == rm45_CyberOwls)
        view_Ymax = max(areaY, min(_yview, view_Ymax));
    else
        view_Ymax = max(areaY, max(_yview, view_Ymax));
    
    if (!instance_exists(o45__pAsimov))
        exit;
    
    if (o45__pAsimov.stunned)
        exit;
    
    if ((room == rm45_CyberOwls && currLevel == 1) || (room == rm45_CyberOwls2 && currLevel == 3))
    {
        var _pos_x = o45__pAsimov.x;
        var _pos_y = o45__pAsimov.y;
        var _cameraPath;
        
        if (currLevel == 1)
            _cameraPath = path45_OctavioCamera1;
        
        if (currLevel == 3)
            _cameraPath = path45_OctavioCamera2;
        
        camTrack = clamp(camTrack, 0, 1);
        var _d1 = point_distance(_pos_x, _pos_y, path_get_x(_cameraPath, camTrack + 0.02), path_get_y(_cameraPath, camTrack + 0.02));
        var _d2 = point_distance(_pos_x, _pos_y, path_get_x(_cameraPath, camTrack), path_get_y(_cameraPath, camTrack));
        var _d3 = point_distance(_pos_x, _pos_y, path_get_x(_cameraPath, camTrack - 0.02), path_get_y(_cameraPath, camTrack - 0.02));
        
        if ((_d1 < _d2 && _d1 < _d3) || path_get_x(_cameraPath, camTrack - 0.001) == path_get_x(_cameraPath, camTrack + 0.001))
        {
            var _p = 1 / path_get_length(_cameraPath);
            
            if (path_get_x(_cameraPath, camTrack - 0.001) == path_get_x(_cameraPath, camTrack + 0.001))
                camTrack += (_p * max(o45__pAsimov.vspd, 2));
            else if (path_get_y(_cameraPath, camTrack - 0.001) == path_get_y(_cameraPath, camTrack + 0.001))
                camTrack += (_p * max(abs(o45__pAsimov.hspd), 2));
            else
                camTrack += (_p * 2);
        }
        
        _xview = round(path_get_x(_cameraPath, camTrack) - 192);
        _yview = round(path_get_y(_cameraPath, camTrack) - 108);
        _xview = clamp(_xview, areaX, (areaX + areaWidth) - screenWidth);
        _yview = clamp(_yview, areaY, (areaY + areaHeight) - screenHeight);
        set_view(_xview, _yview);
        exit;
    }
    
    if (o45__pAsimov.x < (_xview + threshX) && (areaWidth < 1000 || (currLevel == 3 && room == rm45_CyberOwls2)))
        _xview = o45__pAsimov.x - threshX;
    
    if (o45__pAsimov.x > ((_xview + 384) - threshX))
        _xview = (o45__pAsimov.x - 384) + threshX;
    
    if (o45__pAsimov.y < (_yview + threshY))
        _yview = approach(camera_get_view_y(view_get_camera(0)), o45__pAsimov.y - threshY, 3);
    
    if (room == rm45_CyberOwls)
    {
        if (o45__pAsimov.y > ((_yview + 216) - 32))
            _yview = min((o45__pAsimov.y - 216) + 32, view_Ymax + 32);
    }
    else if (o45__pAsimov.y > ((_yview + 216) - 96))
    {
        _yview = (o45__pAsimov.y - 216) + 96;
    }
    
    _xview = clamp(round(_xview), areaX, (areaX + areaWidth) - screenWidth);
    _yview = clamp(round(_yview), areaY, (areaY + areaHeight) - screenHeight);
    set_view(_xview, _yview);
}
