function scr45_RescueGrenadier()
{
    var RESCUE = o45_rescueController;
    var _sp = spotted_player;
    var _nader = id;
    xprevious = x;
    yprevious = y;
    
    if (asleep > 0)
    {
        asleep--;
        return false;
    }
    
    if (up)
    {
        if (ds_grid_get(RESCUE.MAP, x, y - 1) > -1)
        {
            y -= 1;
        }
        else
        {
            up = false;
            
            if (scrChoose(true, false))
                left = true;
            else
                right = true;
        }
    }
    else if (down)
    {
        if (ds_grid_get(RESCUE.MAP, x, y + 1) > -1)
        {
            y += 1;
        }
        else
        {
            down = false;
            
            if (scrChoose(true, false))
                left = true;
            else
                right = true;
        }
    }
    else if (left)
    {
        if (ds_grid_get(RESCUE.MAP, x - 1, y) > -1)
        {
            x -= 1;
            image_xscale = -1;
        }
        else
        {
            left = false;
            
            if (scrChoose(true, false))
                up = true;
            else
                down = true;
        }
    }
    else if (right)
    {
        if (ds_grid_get(RESCUE.MAP, x + 1, y) > -1)
        {
            x += 1;
            image_xscale = 1;
        }
        else
        {
            right = false;
            
            if (scrChoose(true, false))
                up = true;
            else
                down = true;
        }
    }
    
    throw_time = max(throw_time - 1, 0);
    
    with (o45_rescueEntity)
    {
        if (id != other.id && x == other.x && y == other.y && image_index != RESCUE.SPRITE_RESCUE_SNIPER_HIDE)
        {
            other.x = other.xprevious;
            other.y = other.yprevious;
        }
    }
    
    _sp = spotted_player;
    event_user(1);
    
    if (spotted_player && !_sp)
    {
        with (instance_create(camera_get_view_x(view_get_camera(0)) + (RESCUE.TILE_XOFFSET * TILE_SIZE) + 8 + (x * TILE_SIZE), camera_get_view_y(view_get_camera(0)) + (y * TILE_SIZE), o45_Alert))
        {
            speed = 6;
            depth = -99;
        }
        
        throw_time = 1;
    }
    
    if (spotted_player)
    {
        with (o45_rescueEntity)
        {
            if (type == UnknownEnum.Value_2)
            {
                if (!detectable)
                {
                    other.spotted_player = false;
                    return false;
                }
                
                if (!other.spotted_player)
                    return false;
                
                var _x = other.xprevious;
                var _y = other.yprevious;
                
                if (_nader.throw_time == 0 && abs(x - other.x) < 5 && abs(y - other.y) < 5)
                {
                    var _throwto_x = x;
                    var _throwto_y = y;
                    var _throw_okay = false;
                    var _dir = (scrIRandomRange(0, 360) div 45) * 45;
                    
                    for (var i = 0; i < 8; i++)
                    {
                        if (ds_grid_get(RESCUE.MAP, floor(x + 0.5 + lengthdir_x(1, _dir)), floor(y + 0.5 + lengthdir_y(1, _dir))) <= -1)
                        {
                            _dir += 45;
                        }
                        else
                        {
                            var _freespace = true;
                            
                            with (o45_rescueEntity)
                            {
                                if (x == floor(other.x + 0.5 + lengthdir_x(1, _dir)) && y == floor(other.y + 0.5 + lengthdir_y(1, _dir)))
                                {
                                    _dir += 45;
                                    _freespace = false;
                                }
                            }
                            
                            if (_freespace)
                            {
                                _throwto_x = floor(x + 0.5 + lengthdir_x(1, _dir));
                                _throwto_y = floor(y + 0.5 + lengthdir_y(1, _dir));
                                _throw_okay = true;
                                break;
                            }
                        }
                    }
                    
                    with (o45_rescueEntity)
                    {
                        if (type == UnknownEnum.Value_8 && abs(x - _throwto_x) < 4 && abs(y - _throwto_y) < 4)
                            _throw_okay = false;
                    }
                    
                    if (_throw_okay)
                    {
                        _nader.throw_time = 4;
                        _nader.image_index = _nader.image_index_default + 2;
                        
                        with (instance_create(_throwto_x, _throwto_y, o45_rescueEntity))
                        {
                            xstart = _x;
                            ystart = _y;
                            interp = 0;
                            type = UnknownEnum.Value_8;
                            xoffset = (_x - x) * 16;
                            yoffset = (_y - y) * 16;
                            image_index = RESCUE.SPRITE_RESCUE_GRENADE;
                            hp = 1;
                        }
                    }
                }
                else
                {
                    _nader.image_index = _nader.image_index_default;
                    _nader.left = false;
                    _nader.right = false;
                    _nader.up = false;
                    _nader.down = false;
                    
                    if (x == _nader.x)
                    {
                        _nader.left = scrChoose(true, false) && ds_grid_get(RESCUE.MAP, _nader.x - 1, _nader.y) >= 0;
                        _nader.right = !_nader.left && ds_grid_get(RESCUE.MAP, _nader.x + 1, _nader.y) >= 0;
                    }
                    else if (y == _nader.y)
                    {
                        _nader.up = scrChoose(true, false) && ds_grid_get(RESCUE.MAP, _nader.x, _nader.y - 1) >= 0;
                        _nader.down = !_nader.up && ds_grid_get(RESCUE.MAP, _nader.x, _nader.y + 1) >= 0;
                    }
                    
                    if (_nader.left == false && _nader.right == false && _nader.up == false && _nader.down == false)
                    {
                        if (abs(x - _nader.x) < 5 && abs(y - _nader.y) < 5)
                        {
                            _nader.left = _nader.x < x && ds_grid_get(RESCUE.MAP, _nader.x - 1, _nader.y) >= 0;
                            _nader.right = _nader.x > x && ds_grid_get(RESCUE.MAP, _nader.x + 1, _nader.y) >= 0;
                            _nader.up = _nader.y < y && ds_grid_get(RESCUE.MAP, _nader.x, _nader.y - 1) >= 0;
                            _nader.down = _nader.y > y && ds_grid_get(RESCUE.MAP, _nader.x, _nader.y + 1) >= 0;
                        }
                        else if (abs(x - _nader.x) >= 5 || abs(y - _nader.y) >= 5)
                        {
                            _nader.left = _nader.x > x && ds_grid_get(RESCUE.MAP, _nader.x - 1, _nader.y) >= 0;
                            _nader.right = _nader.x < x && ds_grid_get(RESCUE.MAP, _nader.x + 1, _nader.y) >= 0;
                            _nader.up = _nader.y > y && ds_grid_get(RESCUE.MAP, _nader.x, _nader.y - 1) >= 0;
                            _nader.down = _nader.y < y && ds_grid_get(RESCUE.MAP, _nader.x, _nader.y + 1) >= 0;
                        }
                    }
                }
            }
        }
    }
    else
    {
        throw_time = 2;
        image_index = image_index_default;
    }
    
    if (throw_time <= 1)
        image_index = image_index_default + 1;
    
    if (hp == 0)
    {
        x = xprevious;
        y = yprevious;
    }
    
    return true;
}

enum UnknownEnum
{
    Value_2 = 2,
    Value_8 = 8
}
