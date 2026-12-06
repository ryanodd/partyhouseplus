function scr45_RescueEngleShoot()
{
    var RESCUE = o45_rescueController;
    var _shootx = 0;
    var _shooty = 0;
    special_ready[0] = 0;
    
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
    
    var _k = 0;
    
    repeat (1)
    {
        var _y = y;
        var _x = x;
        var _hit = false;
        
        repeat (RESCUE.MAP_WIDTH)
        {
            if (ds_grid_get(RESCUE.MAP, _x + _shootx, _y + _shooty) > -1)
            {
                _x += _shootx;
                _y += _shooty;
                
                with (instance_create((camera_get_view_x(view_get_camera(0)) + (RESCUE.TILE_XOFFSET * RESCUE.TILE_SIZE) + (_x * RESCUE.TILE_SIZE) + 8 + ((_k % 3) * _shooty * 3)) - (_shooty * 1.5), (camera_get_view_y(view_get_camera(0)) + (_y * RESCUE.TILE_SIZE) + 8 + ((_k % 3) * abs(_shootx) * 3)) - (abs(_shootx) * 6), o45_RescueShotFX))
                {
                    createSpr = s45_pShotEngle;
                    createAni = 2;
                    depth = -100;
                    alarm[0] = abs(_x - other.x) + abs(_y - other.y) + (_k * 8);
                }
                
                with (o45_rescueEntity)
                {
                    if (x == _x && y == _y && image_index != RESCUE.SPRITE_RESCUE_SNIPER_HIDE && hp > 0)
                    {
                        hp -= 1;
                        
                        with (instance_create(camera_get_view_x(view_get_camera(0)) + (RESCUE.TILE_XOFFSET * RESCUE.TILE_SIZE) + (x * RESCUE.TILE_SIZE), camera_get_view_y(view_get_camera(0)) + 8 + (y * RESCUE.TILE_SIZE), o45_RescueShotFX))
                        {
                            createSpr = sFX_Pow;
                            createAni = 1;
                            depth = -99;
                            alarm[0] = ((abs(_x - other.x) + abs(_y - other.y)) - 1) + (_k * 8);
                        }
                        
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
        
        _k++;
    }
}
