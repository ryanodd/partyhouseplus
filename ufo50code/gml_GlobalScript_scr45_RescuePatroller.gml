function scr45_RescuePatroller()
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
    
    event_user(1);
    
    if (type == UnknownEnum.Value_4 && (spotted_player || image_index != image_index_default))
    {
        var _shoot = false;
        var _shootx = 0;
        var _shooty = 0;
        var frame = RESCUE.SPRITE_RESCUE_GRUNT_SHOOT;
        
        if (up)
        {
            if (image_index >= (frame + 1))
            {
                image_index = image_index_default;
            }
            else
            {
                image_index += 0.5;
                
                if (image_index == (frame + 1))
                {
                    _shoot = true;
                    _shootx = 0;
                    _shooty = -1;
                }
            }
        }
        else if (down)
        {
            if (image_index >= (frame + 1))
            {
                image_index = image_index_default;
            }
            else
            {
                image_index += 0.5;
                
                if (image_index == (frame + 1))
                {
                    _shoot = true;
                    _shootx = 0;
                    _shooty = 1;
                }
            }
        }
        else if (left)
        {
            if (image_index >= (frame + 1))
            {
                image_index = image_index_default;
            }
            else
            {
                image_index += 0.5;
                
                if (image_index == (frame + 1))
                {
                    _shoot = true;
                    _shootx = -1;
                    _shooty = 0;
                }
            }
            
            image_xscale = -1;
        }
        else if (right)
        {
            if (image_index >= (frame + 1))
            {
                image_index = image_index_default;
            }
            else
            {
                image_index += 0.5;
                
                if (image_index == (frame + 1))
                {
                    _shoot = true;
                    _shootx = 1;
                    _shooty = 0;
                }
            }
            
            image_xscale = 1;
        }
        
        if (image_index == RESCUE.SPRITE_RESCUE_SNIPER_HIDE)
        {
            with (o45_rescueEntity)
            {
                if (id != other.id && x == other.x && y == other.y)
                    _shoot = false;
            }
        }
        
        if (_shoot)
        {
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
                    
                    with (instance_create(camera_get_view_x(view_get_camera(0)) + (RESCUE.TILE_XOFFSET * TILE_SIZE) + (_x * RESCUE.TILE_SIZE) + 8, (camera_get_view_y(view_get_camera(0)) + (_y * RESCUE.TILE_SIZE) + 8) - (abs(_shootx) * 6), o45_RescueShotFX))
                    {
                        createSpr = s45_pShotEngle;
                        createAni = 1.5;
                        createFrm = 4;
                        image_angle = point_direction(0, 0, _shootx, _shooty);
                        depth = -100;
                        alarm[0] = abs(_x - other.x) + abs(_y - other.y);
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
                    return false;
                }
                
                if (_hit)
                    return false;
            }
            
            spotted_player = false;
        }
    }
    
    if (image_index == image_index_default)
    {
        if (up)
        {
            if (ds_grid_get(RESCUE.MAP, x, y - 1) > -1)
            {
                y -= 1;
            }
            else
            {
                up = false;
                
                if (ds_grid_get(RESCUE.MAP, x, y + 1) > -1)
                    down = true;
                else
                    right = true;
                
                if (!act)
                {
                    act = true;
                    event_user(0);
                }
                
                spotted_player = false;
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
                
                if (ds_grid_get(RESCUE.MAP, x, y - 1) > -1)
                    up = true;
                else
                    left = true;
                
                if (!act)
                {
                    act = true;
                    event_user(0);
                }
                
                spotted_player = false;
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
                
                if (ds_grid_get(RESCUE.MAP, x + 1, y) > -1)
                    right = true;
                else
                    up = true;
                
                if (!act)
                {
                    act = true;
                    event_user(0);
                }
                
                spotted_player = false;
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
                
                if (ds_grid_get(RESCUE.MAP, x - 1, y) > -1)
                    left = true;
                else
                    down = true;
                
                if (!act)
                {
                    act = true;
                    event_user(0);
                }
                
                spotted_player = false;
            }
        }
    }
    
    with (o45_rescueEntity)
    {
        if (id != other.id && x == other.x && y == other.y && image_index != RESCUE.SPRITE_RESCUE_SNIPER_HIDE)
        {
            if (type == UnknownEnum.Value_2)
            {
                with (o45__Game)
                    scrSfx(soundEnemyPunch, 48, false, false);
                
                hp = max(hp - other.damage_retaliate, 0);
                
                with (instance_create(camera_get_view_x(view_get_camera(0)) + (RESCUE.TILE_XOFFSET * TILE_SIZE) + 8 + (x * TILE_SIZE), camera_get_view_y(view_get_camera(0)) + 8 + (y * TILE_SIZE), oFX_Pow))
                    depth = -99;
                
                if (hp == 0)
                {
                    if (other.x != other.xprevious)
                        image_xscale = -(other.x - other.xprevious);
                    
                    xoffset = 0;
                    yoffset = 0;
                }
                
                xoffset = (other.x - other.xprevious) * 4;
                yoffset = (other.y - other.yprevious) * 4;
            }
            else if (other.up)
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
            
            other.x = other.xprevious;
            other.y = other.yprevious;
        }
    }
    
    event_user(1);
    
    if (spotted_player && !_sp)
    {
        with (instance_create(camera_get_view_x(view_get_camera(0)) + (RESCUE.TILE_XOFFSET * TILE_SIZE) + 8 + (x * TILE_SIZE), camera_get_view_y(view_get_camera(0)) + (y * TILE_SIZE), o45_Alert))
        {
            speed = 6;
            depth = -99;
        }
    }
    
    if (hp == 0)
    {
        x = xprevious;
        y = yprevious;
    }
}

enum UnknownEnum
{
    Value_2 = 2,
    Value_4 = 4
}
