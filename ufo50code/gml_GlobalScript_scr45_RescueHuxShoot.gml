function scr45_RescueHuxShoot()
{
    var RESCUE = o45_rescueController;
    var _shootx = 0;
    var _shooty = 0;
    special_ready[0] = -2;
    
    if (up)
    {
        _shooty = -1;
    }
    else if (down)
    {
        _shooty = 1;
    }
    else if (left)
    {
        _shootx = -1;
        image_xscale = -1;
    }
    else if (right)
    {
        _shootx = 1;
        image_xscale = 1;
    }
    
    var _y = y;
    var _x = x;
    var _hit = false;
    
    repeat (RESCUE.MAP_WIDTH)
    {
        if (ds_grid_get(RESCUE.MAP, _x + _shootx, _y + _shooty) > -1)
        {
            _x += _shootx;
            _y += _shooty;
            
            with (instance_create(camera_get_view_x(view_get_camera(0)) + (RESCUE.TILE_XOFFSET * TILE_SIZE) + (_x * RESCUE.TILE_SIZE) + 8, (camera_get_view_y(view_get_camera(0)) + (_y * RESCUE.TILE_SIZE) + 8) - (abs(_shootx) * 6), o45_RescueShotFX))
            {
                if (_shootx > 0)
                    image_angle = 0;
                else if (_shootx < 0)
                    image_angle = 180;
                else if (_shooty > 0)
                    image_angle = 270;
                else if (_shooty < 0)
                    image_angle = 90;
                
                createSpr = s45_rescueShotHux;
                createAni = 1;
                createFrm = 4;
                depth = -100;
                alarm[0] = abs(_x - other.x) + abs(_y - other.y);
            }
            
            with (o45_rescueEntity)
            {
                if (x == _x && y == _y && image_index != RESCUE.SPRITE_RESCUE_SNIPER_HIDE)
                {
                    hp -= 2;
                    
                    with (instance_create(camera_get_view_x(view_get_camera(0)) + 72 + (x * TILE_SIZE), camera_get_view_y(view_get_camera(0)) + 8 + (y * TILE_SIZE), oFX_Pow))
                        depth = -99;
                    
                    spotted_player = true;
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
