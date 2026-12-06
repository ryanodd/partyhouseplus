function scrMovX(arg0)
{
    var _speed = arg0;
    var _xCheck = xx + _speed;
    
    if (_speed > 0)
    {
        var _wall = instance_place(ceil(_xCheck), y, obj_floor);
        
        if (!instance_exists(_wall))
        {
            xx = _xCheck;
            x = floor(xx);
        }
        else
        {
            while (!instance_place(x + 1, y, obj_floor))
                x++;
            
            xx = x;
        }
        
        return true;
    }
    
    if (_speed < 0)
    {
        var _wall = instance_place(floor(_xCheck), y, obj_floor);
        
        if (!instance_exists(_wall))
        {
            xx = _xCheck;
            x = ceil(xx);
        }
        else
        {
            while (!instance_place(x - 1, y, obj_floor))
                x--;
            
            xx = x;
        }
        
        return true;
    }
    
    xx = x;
    return false;
}
