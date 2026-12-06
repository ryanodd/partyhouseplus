function scr45_RescueStationaryFoe()
{
    var RESCUE = o45_rescueController;
    var _sp = spotted_player;
    xprevious = x;
    yprevious = y;
    
    if (asleep > 0)
    {
        asleep--;
        return false;
    }
    
    if (image_index == image_index_default)
        event_user(1);
    
    if (spotted_player && !_sp)
    {
        with (instance_create(camera_get_view_x(view_get_camera(0)) + (RESCUE.TILE_XOFFSET * TILE_SIZE) + 8 + (x * TILE_SIZE), camera_get_view_y(view_get_camera(0)) + (y * TILE_SIZE), o45_Alert))
        {
            speed = 6;
            depth = -99;
        }
    }
    
    if (spotted_player)
    {
        var _shoot = false;
        var _shootx = 0;
        var _shooty = 0;
        var frame = RESCUE.SPRITE_RESCUE_SNIPER;
        var _rep = 1;
        var _inc = 0.5;
        var _max = 1;
        var _windup = 0;
        
        if (type == UnknownEnum.Value_6)
        {
            frame = RESCUE.SPRITE_RESCUE_SNIPER_HIDE;
            _max = 1.6;
            _inc = 0.8;
            depth = 100;
        }
        
        if (type == UnknownEnum.Value_10)
        {
            frame = RESCUE.SPRITE_RESCUE_MINIGUNNER;
            _rep = 2;
            _inc = 0.1;
            _max = 0.6;
            _windup = 0.1;
        }
        
        if (type == UnknownEnum.Value_9)
            frame = RESCUE.SPRITE_RESCUE_JETPACKER;
        
        image_index_default = frame;
        specialCount--;
        
        if (specialCount <= 0)
        {
            if (up)
            {
                if (image_index >= (frame + _max))
                {
                    image_index = frame;
                    up = false;
                }
                else
                {
                    image_index += _inc;
                    
                    if (image_index > (frame + _windup + _inc))
                    {
                        _shoot = true;
                        _shootx = 0;
                        _shooty = -1;
                    }
                }
            }
            else if (down)
            {
                if (image_index >= (frame + _max))
                {
                    image_index = frame;
                    down = false;
                }
                else
                {
                    image_index += _inc;
                    
                    if (image_index > (frame + _windup + _inc))
                    {
                        _shoot = true;
                        _shootx = 0;
                        _shooty = 1;
                    }
                }
            }
            else if (left)
            {
                image_xscale = -1;
                
                if (image_index >= (frame + _max))
                {
                    image_index = frame;
                    left = false;
                }
                else
                {
                    image_index += _inc;
                    
                    if (image_index > (frame + _windup + _inc))
                    {
                        _shoot = true;
                        _shootx = -1;
                        _shooty = 0;
                    }
                }
            }
            else if (right)
            {
                image_xscale = 1;
                
                if (image_index >= (frame + _max))
                {
                    image_index = frame;
                    right = false;
                }
                else
                {
                    image_index += _inc;
                    
                    if (image_index > (frame + _windup + _inc))
                    {
                        _shoot = true;
                        _shootx = 1;
                        _shooty = 0;
                    }
                }
            }
        }
        
        image_index = clamp(image_index, frame, frame + max(1, _max));
        
        if (type == UnknownEnum.Value_9 && spotted_player && image_index == frame)
        {
            var _jumpto_x = x;
            var _jumpto_y = y;
            var _xx = x;
            var _yy = y;
            var _jump_okay = false;
            var _dir = (scrIRandomRange(0, 360) div 45) * 45;
            
            with (o45_rescueEntity)
            {
                if (type == UnknownEnum.Value_2)
                {
                    _jumpto_x = x;
                    _jumpto_y = y;
                    _xx = x;
                    _yy = y;
                }
            }
            
            for (var i = 0; i < 8; i++)
            {
                if (ds_grid_get(RESCUE.MAP, clamp(floor(_xx + 0.5 + lengthdir_x(2, _dir)), 0, RESCUE.MAP_WIDTH - 1), clamp(floor(_yy + 0.5 + lengthdir_y(2, _dir)), 0, RESCUE.MAP_HEIGHT - 1)) <= -1)
                {
                    _dir += 45;
                }
                else
                {
                    var _freespace = true;
                    
                    with (o45_rescueEntity)
                    {
                        if (x == floor(_xx + 0.5 + lengthdir_x(2, _dir)) && y == floor(_yy + 0.5 + lengthdir_y(2, _dir)))
                        {
                            _dir += 45;
                            _freespace = false;
                        }
                    }
                    
                    if (_freespace)
                    {
                        _jumpto_x = floor(_xx + 0.5 + lengthdir_x(2, _dir));
                        _jumpto_y = floor(_yy + 0.5 + lengthdir_y(2, _dir));
                        _jump_okay = true;
                        break;
                    }
                }
            }
            
            spotted_player = false;
            
            if (_jump_okay)
            {
                with (o45__Game)
                    scrSfx(soundEnemyJetpack, 40, false, false);
                
                xstart = x;
                ystart = y;
                x = _jumpto_x;
                y = _jumpto_y;
                interp = 0;
                xoffset = lerp((xstart - x) * 16, 0, interp);
                yoffset = lerp((ystart - y) * 16, 4, interp);
                xprevious = x;
                yprevious = y;
            }
        }
        
        if (_shoot)
        {
            if (type == UnknownEnum.Value_6)
                specialCount = 2;
            
            var _y = y;
            var _x = x;
            var _hit = false;
            
            repeat (RESCUE.MAP_WIDTH)
            {
                if (ds_grid_get(RESCUE.MAP, _x + _shootx, _y + _shooty) > -1)
                {
                    with (o45__Game)
                        scrSfx(soundEnemyShotNormal, 80, false, false);
                    
                    _x += _shootx;
                    _y += _shooty;
                    var _k = 0;
                    
                    repeat (_rep)
                    {
                        with (instance_create(camera_get_view_x(view_get_camera(0)) + (RESCUE.TILE_XOFFSET * TILE_SIZE) + (_x * RESCUE.TILE_SIZE) + 8 + (_k * 2), (((camera_get_view_y(view_get_camera(0)) + (_y * RESCUE.TILE_SIZE) + 8) - (abs(_shootx) * 6)) + ((image_index * 10) % 10)) - (_k * 2), o45_RescueShotFX))
                        {
                            createSpr = s45_pShotEngle;
                            createAni = 1.5;
                            createFrm = 4;
                            depth = -100;
                            alarm[0] = abs(_x - other.x) + abs(_y - other.y) + (_k * 4);
                        }
                        
                        _k++;
                    }
                    
                    with (o45_rescueEntity)
                    {
                        if (x == _x && y == _y && image_index != RESCUE.SPRITE_RESCUE_SNIPER_HIDE)
                        {
                            hp--;
                            
                            with (instance_create(camera_get_view_x(view_get_camera(0)) + (RESCUE.TILE_XOFFSET * TILE_SIZE) + 8 + (x * TILE_SIZE), camera_get_view_y(view_get_camera(0)) + 8 + (y * TILE_SIZE), oFX_Pow))
                                depth = -99;
                            
                            xoffset = _shootx * 4;
                            yoffset = _shooty * 4;
                            _hit = true;
                        }
                    }
                }
                else
                {
                    break;
                }
                
                if (_hit)
                    break;
            }
        }
    }
    
    with (o45_rescueEntity)
    {
        if (id != other.id && x == other.x && y == other.y && image_index != RESCUE.SPRITE_RESCUE_SNIPER_HIDE)
        {
            if (other.type == UnknownEnum.Value_6)
                other.image_index = RESCUE.SPRITE_RESCUE_SNIPER_HIDE;
            
            if (type == UnknownEnum.Value_6)
            {
                image_index = RESCUE.SPRITE_RESCUE_SNIPER_HIDE;
                break;
            }
            
            other.x = other.xprevious;
            other.y = other.yprevious;
            
            if (other.up)
            {
                other.up = false;
                other.right = true;
            }
            else if (other.down)
            {
                other.down = false;
                other.left = true;
            }
            else if (other.left)
            {
                other.left = false;
                other.up = true;
            }
            else if (other.right)
            {
                other.right = false;
                other.down = true;
            }
        }
    }
    
    return true;
}

enum UnknownEnum
{
    Value_2 = 2,
    Value_6 = 6,
    Value_9 = 9,
    Value_10
}
