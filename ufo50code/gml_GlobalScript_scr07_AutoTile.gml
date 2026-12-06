function scr07_AutoTile(arg0, arg1, arg2, arg3)
{
    var _setx = 0;
    var _sety = 3;
    tile_layer_hide(1000000);
    var _sh = o07__Game.screenHeight;
    
    if (room != rm07_GravGuns)
        _sh = o07__Game.screenHeightEx;
    
    var xx = max(0, arg0);
    
    while (xx < min(arg0 + arg2, room_width div 16))
    {
        var yy = max(0, arg1);
        
        for (; yy < min(arg1 + arg3, room_width div 16); yy++)
        {
            var _area = ds_grid_get(o07__Game.areaGrid, (xx * 16) div o07__Game.screenWidth, (yy * 16) div _sh);
            
            if (is_undefined(_area) || _area < 0 || _area > (array_length(o07__Game.tileSet) - 1))
                continue;
            
            if (position_meeting((xx * 16) - 8, (yy * 16) - 8, o07_eBossX_MeatWall) || position_meeting((xx * 16) - 8, (yy * 16) + 8, o07_eBossX_MeatWall) || position_meeting((xx * 16) + 8, (yy * 16) - 8, o07_eBossX_MeatWall))
                continue;
            
            var _tileSet = o07__Game.tileSet[_area];
            _setx = _tileSet[0];
            _sety = _tileSet[1];
            
            if (ds_grid_get(tile_grid, xx, yy) == 0)
            {
                if (tile_layer_find(100000, xx * 16, yy * 16) != -1 || position_meeting((xx * 16) + 8, (yy * 16) + 8, o07_Terminal) || position_meeting((xx * 16) + 8, (yy * 16) + 8, o07_SaveStation))
                {
                }
                else
                {
                    ds_grid_set(tile_grid, xx, yy, 1);
                    var _tilex = 2;
                    var _tiley = 1;
                    
                    if (position_meeting((xx * 16) + 8, (yy * 16) + 8, obj_floor) && !position_meeting((xx * 16) + 8, (yy * 16) + 8, o07_WallExplode) && !position_meeting((xx * 16) + 8, (yy * 16) + 8, o07_WallBreak) && !position_meeting((xx * 16) + 8, (yy * 16) + 8, o07_WallBlock) && !position_meeting((xx * 16) + 8, (yy * 16) + 8, o07_zDoorBlock))
                    {
                        if (position_meeting((xx * 16) + 8, (yy * 16) + 8, o07_SwitchWall_Permanent))
                        {
                            var _cont = false;
                            var _sw = instance_position((xx * 16) + 8, (yy * 16) + 8, o07_SwitchWall_Permanent);
                            
                            with (_sw)
                            {
                                if (place_meeting(x, y, obj_floor))
                                {
                                    _cont = true;
                                    break;
                                }
                            }
                            
                            if (!_cont)
                            {
                                ds_grid_set(o07__Game.tile_grid, xx, yy, 1);
                                tile_add(bg07_GravGuns, 32, 64, 16, 16, xx * 16, yy * 16, 200002);
                                continue;
                            }
                        }
                        
                        if (position_meeting((xx * 16) + 8, (yy * 16) + 8, o07_SwitchWall))
                        {
                            var _cont = false;
                            var _sw = instance_position((xx * 16) + 8, (yy * 16) + 8, o07_SwitchWall);
                            
                            with (_sw)
                            {
                                if (place_meeting(x, y, obj_floor))
                                {
                                    _cont = true;
                                    break;
                                }
                            }
                            
                            if (!_cont)
                            {
                                ds_grid_set(o07__Game.tile_grid, xx, yy, 1);
                                tile_add(bg07_GravGuns, 32, 64, 16, 16, xx * 16, yy * 16, 200002);
                                continue;
                            }
                        }
                        
                        if (position_meeting((xx * 16) + 8, (yy * 16) + 8, o07_EnemyWall))
                        {
                            var _cont = false;
                            var _sw = instance_position((xx * 16) + 8, (yy * 16) + 8, o07_EnemyWall);
                            
                            with (_sw)
                            {
                                if (place_meeting(x, y, obj_floor))
                                {
                                    _cont = true;
                                    break;
                                }
                            }
                            
                            if (!_cont)
                            {
                                ds_grid_set(o07__Game.tile_grid, xx, yy, 1);
                                tile_add(bg07_GravGuns, 32, 64, 16, 16, xx * 16, yy * 16, 200002);
                                continue;
                            }
                        }
                        
                        if ((position_meeting(((xx - 1) * 16) + 8, (yy * 16) + 8, obj_floor) && !position_meeting(((xx - 1) * 16) + 8, (yy * 16) + 8, o07_EnemyWall)) && (position_meeting(((xx + 1) * 16) + 8, (yy * 16) + 8, obj_floor) && !position_meeting(((xx + 1) * 16) + 8, (yy * 16) + 8, o07_EnemyWall)) && (position_meeting((xx * 16) + 8, ((yy - 1) * 16) + 8, obj_floor) && !position_meeting((xx * 16) + 8, ((yy + 1) * 16) + 8, o07_EnemyWall)) && (position_meeting((xx * 16) + 8, ((yy + 1) * 16) + 8, obj_floor) && !position_meeting((xx * 16) + 8, ((yy + 1) * 16) + 8, o07_EnemyWall)))
                        {
                            if (!position_meeting(((xx - 1) * 16) + 8, ((yy - 1) * 16) + 8, obj_floor) || position_meeting(((xx - 1) * 16) + 8, ((yy - 1) * 16) + 8, o07_EnemyWall))
                            {
                                _tilex = 1;
                                _tiley = 0;
                            }
                            else if (!position_meeting(((xx + 1) * 16) + 8, ((yy - 1) * 16) + 8, obj_floor) || position_meeting(((xx + 1) * 16) + 8, ((yy - 1) * 16) + 8, o07_EnemyWall))
                            {
                                _tilex = 3;
                                _tiley = 0;
                            }
                            else if (!position_meeting(((xx - 1) * 16) + 8, ((yy + 1) * 16) + 8, obj_floor) || position_meeting(((xx - 1) * 16) + 8, ((yy + 1) * 16) + 8, o07_EnemyWall))
                            {
                                _tilex = 1;
                                _tiley = 2;
                            }
                            else if (!position_meeting(((xx + 1) * 16) + 8, ((yy + 1) * 16) + 8, obj_floor) || position_meeting(((xx + 1) * 16) + 8, ((yy + 1) * 16) + 8, o07_EnemyWall))
                            {
                                _tilex = 3;
                                _tiley = 2;
                            }
                        }
                        
                        if (!position_meeting(((xx - 1) * 16) + 8, (yy * 16) + 8, obj_floor) || position_meeting(((xx - 1) * 16) + 8, (yy * 16) + 8, o07_EnemyWall))
                            _tilex = 0;
                        else if ((!position_meeting(((xx + 1) * 16) + 8, (yy * 16) + 8, obj_floor) || position_meeting(((xx + 1) * 16) + 8, (yy * 16) + 8, o07_EnemyWall)) && ds_grid_get(o07__Game.areaGrid, ((xx + 1) * 16) div o07__Game.screenWidth, (yy * 16) div _sh) != -1)
                            _tilex = 4;
                        
                        if (!position_meeting((xx * 16) + 8, ((yy - 1) * 16) + 8, obj_floor) || position_meeting((xx * 16) + 8, ((yy - 1) * 16) + 8, o07_EnemyWall))
                            _tiley = 0;
                        else if ((!position_meeting((xx * 16) + 8, ((yy + 1) * 16) + 8, obj_floor) || position_meeting((xx * 16) + 8, ((yy + 1) * 16) + 8, o07_EnemyWall)) && ds_grid_get(o07__Game.areaGrid, (xx * 16) div o07__Game.screenWidth, ((yy + 1) * 16) div _sh) != -1)
                            _tiley = 2;
                        
                        tile_add(bg07_GravGuns, (_setx * 16) + (_tilex * 16), (_sety * 16) + (_tiley * 16), 16, 16, xx * 16, yy * 16, 200000);
                    }
                    
                    if (position_meeting((xx * 16) + 8, (yy * 16) + 8, obj_jumpthrubox))
                    {
                        _tilex = 1;
                        _tiley = 2;
                        
                        if (!position_meeting(((xx - 1) * 16) + 8, (yy * 16) + 8, obj_jumpthrubox))
                            _tilex = 0;
                        else if (!position_meeting(((xx + 1) * 16) + 8, (yy * 16) + 8, obj_jumpthrubox))
                            _tilex = 2;
                        
                        tile_add(bg07_GravGuns, _tilex * 16, _tiley * 16, 16, 16, xx * 16, yy * 16, 200000);
                    }
                    
                    if (position_meeting((xx * 16) + 8, (yy * 16) + 8, o07__eSpikes))
                    {
                        _tilex = 1;
                        _tiley = 1;
                        tile_add(bg07_GravGuns, _tilex * 16, _tiley * 16, 16, 16, xx * 16, yy * 16, 200000);
                    }
                    
                    if (position_meeting((xx * 16) + 8, (yy * 16) + 8, o07__eAcid))
                    {
                        _tilex = 3;
                        _tiley = 2;
                        
                        if (!position_meeting((xx * 16) + 8, (yy * 16) - 8, o07__eAcid) && !position_meeting((xx * 16) + 8, (yy * 16) - 8, obj_floor))
                        {
                            _tiley = 1;
                            instance_create(xx * 16, yy * 16, o07_AcidSurfUp);
                        }
                        
                        if (!position_meeting((xx * 16) + 8, (yy * 16) + 24, o07__eAcid) && !position_meeting((xx * 16) + 8, (yy * 16) + 24, obj_floor))
                        {
                            _tilex = 8;
                            _tiley = 1;
                            instance_create(xx * 16, yy * 16, o07_AcidSurfDown);
                        }
                        
                        if (position_meeting((xx * 16) + 8, (yy * 16) + 24, o07__eAcid) && !position_meeting((xx * 16) + 8, (yy * 16) + 48, obj_floor) && !position_meeting((xx * 16) + 8, (yy * 16) + 48, o07__eAcid))
                        {
                            _tilex = 8;
                            _tiley = 0;
                        }
                        
                        tile_add(bg07_GravGuns, _tilex * 16, _tiley * 16, 16, 16, xx * 16, yy * 16, 200000);
                    }
                    
                    if (position_meeting((xx * 16) - 8, (yy * 16) - 8, obj_floor) || position_meeting((xx * 16) - 8, (yy * 16) + 8, obj_floor) || position_meeting((xx * 16) + 8, (yy * 16) - 8, obj_floor) || position_meeting((xx * 16) + 8, (yy * 16) - 8, obj_jumpthrubox))
                    {
                        _tilex = 2;
                        _tiley = 4;
                        tile_add(bg07_GravGuns, _tilex * 16, _tiley * 16, 16, 16, xx * 16, yy * 16, 200002);
                    }
                    
                    if (position_meeting((xx * 16) + 8, (yy * 16) + 8, o07_NoFlipZone))
                    {
                        _tilex = scrChoose(13, 14);
                        _tiley = 10;
                        tile_add(bg07_GravGuns, _tilex * 16, _tiley * 16, 16, 16, xx * 16, yy * 16, 200003);
                    }
                }
            }
        }
        
        xx++;
    }
}
