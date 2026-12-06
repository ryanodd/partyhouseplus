function scrMovY(arg0)
{
    var _speed = arg0;
    var _yCheck = yy + _speed;
    
    if (_speed > 0)
    {
        var _wall = instance_place(x, ceil(_yCheck), obj_floor);
        
        if (!instance_exists(_wall))
        {
            yy = _yCheck;
            y = floor(yy);
        }
        else
        {
            while (!instance_place(x, y + 1, obj_floor))
                y++;
            
            yy = y;
        }
        
        return true;
    }
    
    if (_speed < 0)
    {
        var _wall = instance_place(x, floor(_yCheck), obj_floor);
        
        if (!instance_exists(_wall))
        {
            yy = _yCheck;
            y = ceil(yy);
        }
        else
        {
            while (!instance_place(x, y - 1, obj_floor))
                y--;
            
            yy = y;
        }
        
        return true;
    }
    
    yy = y;
    return false;
}
