function scr45_RescuePlayerBump()
{
    var RESCUE = o45_rescueController;
    var _q = ds_queue_create();
    var _e = -4;
    var _p = id;
    
    with (o45_rescueEntity)
    {
        if (id != _p.id && x == _p.x && y == _p.y && image_index != RESCUE.SPRITE_RESCUE_SNIPER_HIDE)
        {
            if (type == UnknownEnum.Value_1)
            {
                with (o45__Game)
                    scrSfx(soundDoorUnlock, 70, false, false);
                
                repeat (8)
                {
                    if (ds_grid_value_exists(RESCUE.MAP, 0, 0, RESCUE.MAP_WIDTH, RESCUE.MAP_HEIGHT, -3))
                    {
                        var _xx = ds_grid_value_x(RESCUE.MAP, 0, 0, RESCUE.MAP_WIDTH, RESCUE.MAP_HEIGHT, -3);
                        var _yy = ds_grid_value_y(RESCUE.MAP, 0, 0, RESCUE.MAP_WIDTH, RESCUE.MAP_HEIGHT, -3);
                        ds_grid_set(RESCUE.MAP, _xx, _yy, 0.5);
                    }
                }
                
                instance_destroy();
            }
            else if (type == UnknownEnum.Value_0)
            {
                scrWin(global.GARDEN_WIN);
                o45__Game.state = 100;
                o45__Game.miscCount = 160;
                o45__Game.owlsRescued += 1;
                
                if ((image_index div 3) == 0)
                    o45__Game.missionStatus.octavio.captured = false;
                else if ((image_index div 3) == 1)
                    o45__Game.missionStatus.guin.captured = false;
                else if ((image_index div 3) == 2)
                    o45__Game.missionStatus.engle.captured = false;
                else if ((image_index div 3) == 3)
                    o45__Game.missionStatus.huxley.captured = false;
                
                other.x = other.xprevious;
                other.y = other.yprevious;
                break;
            }
            else if (hp > 0)
            {
                act = true;
                hp = max(hp - other.damage_retaliate, 0);
                
                if (hp == 0)
                {
                    if (other.x != other.xprevious)
                        image_xscale = -(other.x - other.xprevious);
                    
                    xoffset = 0;
                    yoffset = 0;
                }
                
                xoffset = (other.x - other.xstart) * 4;
                yoffset = (other.y - other.ystart) * 4;
                
                if (!asleep)
                {
                }
                
                if (other.special_ready[0] == 0)
                {
                    with (instance_create(camera_get_view_x(view_get_camera(0)) + 72 + (x * TILE_SIZE), camera_get_view_y(view_get_camera(0)) + 8 + (y * TILE_SIZE), oFX_Pow))
                        depth = -99;
                }
                
                other.x = other.xprevious;
                other.y = other.yprevious;
            }
            
            if (_p.special_ready[0] == 1)
            {
                _e = id;
                interp = 0;
                xstart = x;
                ystart = y;
                
                if (type == UnknownEnum.Value_6)
                {
                    type = UnknownEnum.Value_4;
                    image_index_default = 21;
                    image_index = 21;
                }
                
                ds_queue_enqueue(_q, id);
            }
            else if (hp > 0)
            {
                with (o45__Game)
                    scrSfx(soundEnemyDamage, 50, false, false);
            }
            else
            {
                with (o45__Game)
                    scrSfx(soundEnemyDie, 50, false, false);
            }
        }
        
        var _f = 0;
        
        while (ds_queue_size(_q) > 0 && _f < 10)
        {
            _f++;
            _e = ds_queue_dequeue(_q);
            
            with (_e)
            {
                interp = 0;
                xstart = x;
                ystart = y;
                xprevious = x;
                yprevious = y;
                
                repeat (2)
                {
                    if (sign(y - _p.y) != 0)
                        break;
                    
                    if (ds_grid_get(RESCUE.MAP, x + sign(x - _p.x), y) > -1)
                        x += sign(x - _p.x);
                    
                    var _ex = false;
                    
                    with (o45_rescueEntity)
                    {
                        if (id != other.id && x == other.x && y == other.y && image_index != RESCUE.SPRITE_RESCUE_SNIPER_HIDE)
                        {
                            ds_queue_enqueue(_q, id);
                            other.x -= sign(x - _p.x);
                            asleep = 1;
                            hp -= 2;
                            other.hp -= 2;
                            _ex = true;
                        }
                    }
                    
                    if (_ex)
                        break;
                }
                
                repeat (2)
                {
                    if (sign(x - _p.x) != 0)
                        break;
                    
                    if (ds_grid_get(RESCUE.MAP, x, y + sign(y - _p.y)) > -1)
                        y += sign(y - _p.y);
                    
                    var _ex = false;
                    
                    with (o45_rescueEntity)
                    {
                        if (id != other.id && x == other.x && y == other.y && image_index != RESCUE.SPRITE_RESCUE_SNIPER_HIDE)
                        {
                            ds_queue_enqueue(_q, id);
                            other.y -= sign(y - _p.y);
                            asleep = 1;
                            hp -= 2;
                            other.hp -= 2;
                            _ex = true;
                        }
                    }
                    
                    if (_ex)
                        break;
                }
                
                with (instance_create(camera_get_view_x(view_get_camera(0)) + 72 + (x * TILE_SIZE), camera_get_view_y(view_get_camera(0)) + 8 + (y * TILE_SIZE), oFX_Pow))
                    depth = -99;
                
                asleep = 1;
            }
        }
    }
    
    if (_p.subtype == "octavio")
    {
        if (_p.special_ready[0] > 0)
        {
            _p.special_ready[0] = 0;
            _p.x = _p.xprevious;
            _p.y = _p.yprevious;
            _p.damage_retaliate = 5;
        }
    }
    
    ds_queue_destroy(_q);
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_4 = 4,
    Value_6 = 6
}
