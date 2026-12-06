function scr35_MobSpawn()
{
    with (o35__EnemyMap)
    {
        if (doDestroy)
        {
            if (((!seen && mobAge > 8) || mobAge > (32 + (16 * mobType))) && (abs(mx - o35_Game.pX) > 6 && abs(my - o35_Game.pY) > 6))
            {
                instance_destroy();
                o35_Game.mapEnemies--;
            }
        }
    }
    
    if (mapEnemies >= 5)
        exit;
    
    var _fillx = ds_queue_create();
    var _filly = ds_queue_create();
    var _spawnlocx = ds_list_create();
    var _spawnlocy = ds_list_create();
    ds_grid_clear(o35_Game.mobGrid, 1);
    
    for (var _yy = 0; _yy < (o35_Game.mapSize - 1); _yy++)
    {
        for (var _xx = 0; _xx < (o35_Game.mapSize - 1); _xx++)
        {
            if (!scr35_TileCheckSolid(o35_Game.map[_xx][_yy]) || o35_Game.map[_xx][_yy] == "5" || o35_Game.map[_xx][_yy] == "8")
                ds_grid_set(o35_Game.mobGrid, _xx, _yy, 0);
        }
    }
    
    ds_queue_enqueue(_fillx, pX);
    ds_queue_enqueue(_filly, pY);
    
    while (ds_queue_size(_fillx) > 0)
    {
        var _xcheck = ds_queue_dequeue(_fillx);
        var _ycheck = ds_queue_dequeue(_filly);
        
        if ((memory[_xcheck][_ycheck] == "1" || ((abs(_xcheck - pX) > 3 || abs(_ycheck - pY) > 3) && angle_difference(point_direction(pX, pY, _xcheck, _ycheck), pDir) != 0) || (abs(_xcheck - pX) > 5 || abs(_ycheck - pY) > 5)) && o35_Game.map[_xcheck][_ycheck] != "5" && o35_Game.map[_xcheck][_ycheck] != "8")
        {
            ds_list_add(_spawnlocx, _xcheck);
            ds_list_add(_spawnlocy, _ycheck);
        }
        
        if (_xcheck > 0 && _xcheck < (o35_Game.mapSize - 1) && _ycheck > 0 && _ycheck < (o35_Game.mapSize - 1))
        {
            for (var d = 0; d < 360; d += 90)
            {
                var _xx = _xcheck + lengthdir_x(1, d);
                var _yy = _ycheck + lengthdir_y(1, d);
                
                if (_xx > max(0, o35_Game.pX - 6) && _xx < min(o35_Game.mapSize - 1, o35_Game.pX + 6) && _yy > max(0, o35_Game.pY - 6) && _yy < min(o35_Game.mapSize - 1, o35_Game.pY + 6) && ds_grid_get(o35_Game.mobGrid, _xx, _yy) == 0)
                {
                    ds_queue_enqueue(_fillx, _xx);
                    ds_queue_enqueue(_filly, _yy);
                    ds_grid_set(o35_Game.mobGrid, _xx, _yy, 1);
                }
            }
        }
    }
    
    if (ds_list_size(_spawnlocx) > 0)
    {
        repeat (min(ds_list_size(_spawnlocx), 5))
        {
            var _spawnOkay = true;
            var _r = scrIRandom(ds_list_size(_spawnlocx) - 1);
            var _tx = ds_list_find_value(_spawnlocx, _r);
            var _ty = ds_list_find_value(_spawnlocy, _r);
            
            with (o35__EnemyMap)
            {
                if (mx == _tx && my == _ty)
                    _spawnOkay = false;
            }
            
            if (!_spawnOkay)
                continue;
            
            var obj = instance_create(0, 0, o35__EnemyMap);
            obj.mx = _tx;
            obj.my = _ty;
            o35_Game.mapEnemies++;
            break;
        }
    }
    
    ds_queue_destroy(_fillx);
    ds_queue_destroy(_filly);
    ds_list_destroy(_spawnlocx);
    ds_list_destroy(_spawnlocy);
}
