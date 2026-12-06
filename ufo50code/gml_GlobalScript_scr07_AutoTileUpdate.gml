function scr07_AutoTileUpdate()
{
    var _view_x = camera_get_view_x(view_get_camera(0));
    var _view_y = camera_get_view_y(view_get_camera(0));
    var _view_w = 384;
    var _view_h = 216;
    
    if ((view_xprevious div 16) != (_view_x div 16) || (view_yprevious div 16) != (_view_y div 16))
    {
        var _checkdir = 0;
        
        repeat (2)
        {
            var _okay = false;
            var _x, _y, _width, _height;
            
            if (_checkdir == 0)
            {
                if ((view_xprevious div 16) != (_view_x div 16))
                {
                    if (view_xprevious < _view_x)
                    {
                        _x = (_view_x + _view_w) div 16;
                        _y = (_view_y div 16) - 1;
                        _width = 2;
                        _height = (_view_h div 16) + 2;
                    }
                    else if (view_xprevious > _view_x)
                    {
                        _x = (_view_x div 16) - 1;
                        _y = (_view_y div 16) - 1;
                        _width = 2;
                        _height = (_view_h div 16) + 2;
                    }
                    
                    _okay = true;
                }
            }
            else if ((view_yprevious div 16) != (_view_y div 16))
            {
                if (view_yprevious < _view_y)
                {
                    _x = (_view_x div 16) - 1;
                    _y = (_view_y + _view_h) div 16;
                    _width = (_view_w div 16) + 2;
                    _height = 2;
                }
                else if (view_yprevious > _view_y)
                {
                    _x = (_view_x div 16) - 1;
                    _y = (_view_y div 16) - 1;
                    _width = (_view_w div 16) + 2;
                    _height = 2;
                }
                
                _okay = true;
            }
            
            if (_okay)
                scr07_AutoTile(_x, _y, _width, _height);
            
            _checkdir++;
        }
    }
    
    view_xprevious = _view_x;
    view_yprevious = _view_y;
}
