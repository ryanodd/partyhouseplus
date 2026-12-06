var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));

for (var _xx = -1; _xx < 2; _xx++)
{
    var _xat = (_xv div 1024) + _xx;
    var _xatt = _xat % 5;
    
    if (_xatt < 0)
        _xatt = 4;
    
    for (var _yy = -1; _yy < 2; _yy++)
    {
        var _yat = (_yv div 1024) + _yy;
        var _yatt = _yat % 5;
        
        if (_yatt < 0)
            _yatt = 4;
        
        draw_sprite(bak[_yatt][_xatt], 0, _xat * 1024, _yat * 1024);
    }
}
