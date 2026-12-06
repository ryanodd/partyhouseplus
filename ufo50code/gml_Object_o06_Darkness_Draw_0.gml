var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));
var _xv_grid = (_xv & -16) + 48;
var _yv_grid = (_yv & -16) + 16;
var _update_shadowmap = false;

if (instance_exists(o06_zPlayer))
{
    if (o06_zPlayer.ballSpeed != 0)
    {
        var _x_grid = round(o06_zPlayer.x / 8) * 8;
        var _y_grid = round(o06_zPlayer.y / 8) * 8;
        
        if (_x_grid != x_reference || _y_grid != y_reference)
        {
            x_reference = _x_grid;
            y_reference = _y_grid;
            _update_shadowmap = true;
        }
    }
    else if (_xv != x_reference || _yv != y_reference)
    {
        x_reference = _xv;
        y_reference = _yv;
        _update_shadowmap = true;
    }
}

if (_update_shadowmap)
{
    var _xPlayer = round(o06_zPlayer.x / 8) * 8;
    var _yPlayer = round(o06_zPlayer.y / 8) * 8;
    
    for (var i = 0; i < 317; i++)
    {
        var _xx = (((i % 21) - 1) * 16) + _xv_grid;
        var _yy = (((i div 21) - 1) * 16) + _yv_grid;
        var _dist = point_distance(_xPlayer, _yPlayer, _xx + 8, _yy + 8);
        
        if (_xx <= 784 && _yy <= 928)
        {
            if (point_in_rectangle(_xx, _yy, 176, 256, 336, 928) || point_in_rectangle(_xx, _yy, 368, 256, 752, 480) || point_in_rectangle(_xx, _yy, 336, 512, 528, 736) || point_in_rectangle(_xx, _yy, 560, 480, 752, 640) || point_in_rectangle(_xx, _yy, 752, 320, 784, 640))
                _dist *= 1.5;
        }
        else if (_xx >= 2560 && _yy >= 1376)
        {
            if (point_in_rectangle(_xx, _yy, 2560, 1376, 3168, 1760) || point_in_rectangle(_xx, _yy, 2800, 1760, 3168, 1856))
                _dist *= 1.5;
        }
        
        if (_dist <= 108)
            shadowmap[i] = -1;
        else if (_dist <= 162)
            shadowmap[i] = 4;
        else if (_dist <= 216)
            shadowmap[i] = 3;
        else
            shadowmap[i] = 2;
    }
}

for (var i = 0; i < 317; i++)
{
    if (shadowmap[i] == -1)
        continue;
    
    var _xx = (((i % 21) - 1) * 16) + _xv_grid;
    var _yy = (((i div 21) - 1) * 16) + _yv_grid;
    draw_sprite(s06_DarknessDither, shadowmap[i], _xx, _yy);
}
