function scr06_EnemyOutOfView()
{
    if ((z != 0 || zVel != 0) && object_index != o06_eMosquito)
        return 0;
    
    var _margin;
    
    if (global.g06_freeLook || global.g06_direction_limit != 0)
        _margin = 192;
    else
        _margin = 16;
    
    var _in_view = true;
    var _reset_position = false;
    var _xv = camera_get_view_x(view_get_camera(0));
    
    if (x <= (_xv - _margin) || x >= (_xv + 384 + _margin))
    {
        _in_view = false;
        
        if (xstart < (_xv - 16) || xstart > (_xv + 384 + 16))
        {
            _reset_position = true;
        }
        else
        {
            var _yv = camera_get_view_y(view_get_camera(0));
            
            if (ystart < (_yv - 16) || ystart > (_yv + 216 + 16))
                _reset_position = true;
        }
    }
    else
    {
        var _yv = camera_get_view_y(view_get_camera(0));
        
        if (y <= (_yv - _margin) || y >= (_yv + 216 + _margin))
        {
            _in_view = false;
            
            if (xstart < (_xv - 16) || xstart > (_xv + 384 + 16) || ystart < (_yv - 16) || ystart > (_yv + 216 + 16))
                _reset_position = true;
        }
    }
    
    if (_in_view)
        return 0;
    
    ballSpeed = 0;
    ballSpeedHorz = 0;
    ballSpeedVert = 0;
    zVel = 0;
    
    if (!_reset_position)
    {
        return 1;
    }
    else
    {
        x = xstart;
        y = ystart;
        return 2;
    }
}
