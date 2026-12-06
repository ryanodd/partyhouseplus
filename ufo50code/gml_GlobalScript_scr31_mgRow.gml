function scr31_mgRow(arg0, arg1)
{
    var _row = arg0;
    var _rule = arg1;
    var _rowType = -1;
    var n = 0;
    var _TILE_VOID = n++;
    var _TILE_FLOOR = n++;
    var _TILE_BRIDGE = n++;
    var _TILE_COIN = n++;
    var _TILE_SPIKES = n++;
    var _TILE_LIPS = n++;
    
    while (_rowType == -1)
    {
        for (var i = 0; i < MAP_WIDTH; i++)
            levelMap[i][_row] = _TILE_VOID;
        
        if (scrIRandomRange(0, 6) == 0 && latestRowType != ROW_TYPE_CHASM && _rule != ROW_GENERATE_EMPTY)
        {
            var i = scrIRandomRange(0, 6);
            
            while (levelMap[i][_row + 1] == _TILE_SPIKES)
                i = scrIRandomRange(0, 6);
            
            levelMap[i][_row] = _TILE_BRIDGE;
            
            if (scrIRandomRange(0, 2) == 0)
            {
                var j = scrIRandomRange(0, 6);
                
                while (abs(i - j) < 2)
                    j = scrIRandomRange(0, 6);
                
                levelMap[j][_row] = _TILE_BRIDGE;
            }
            
            _rowType = ROW_TYPE_CHASM;
            break;
        }
        
        var _spikesSpawned = 0;
        
        for (var i = 0; i < 7; i++)
        {
            levelMap[i][_row] = _TILE_FLOOR;
            
            if (_rule != ROW_GENERATE_EMPTY)
            {
                if (scrIRandomRange(0, 12) == 0)
                {
                    levelMap[i][_row] = _TILE_COIN;
                }
                else if (scrIRandomRange(0, 6) == 0 && latestRowType != ROW_TYPE_CHASM && _spikesSpawned < 4)
                {
                    _spikesSpawned++;
                    levelMap[i][_row] = _TILE_SPIKES;
                }
                else if (scrIRandomRange(0, 10) == 0)
                {
                    levelMap[i][_row] = _TILE_LIPS;
                }
                else
                {
                }
            }
        }
        
        _rowType = ROW_TYPE_NORMAL;
        break;
    }
    
    var _pathClear = false;
    var _pathCheckDone = false;
    var _pathLength = 0;
    var _stepsTotal = 0;
    n = 0;
    var _TILE_NOT_FLAGGED = n++;
    var _TILE_INSIDE = n++;
    var _TILE_OUTSIDE = n++;
    var _xOffset;
    _xOffset[0] = 0;
    var _yOffset;
    _yOffset[0] = -1;
    _xOffset[1] = -1;
    _yOffset[1] = 0;
    _xOffset[2] = 1;
    _yOffset[2] = 0;
    _xOffset[3] = 0;
    _yOffset[3] = 1;
    
    for (var i = 0; i < MAP_WIDTH; i++)
    {
        for (var j = 0; j < MAP_HEIGHT; j++)
            levelPath[i][j] = _TILE_NOT_FLAGGED;
    }
    
    levelPath[xPathCheck[0]][yPathCheck[0]] = _TILE_INSIDE;
    
    while (!_pathCheckDone)
    {
        var _tileFlagged = false;
        
        for (var i = 0; i < 4; i++)
        {
            var _x = xPathCheck[_pathLength] + _xOffset[i];
            var _y = yPathCheck[_pathLength] + _yOffset[i];
            
            if (_x < 0 || _x >= MAP_WIDTH)
                continue;
            
            if (_y < 0 || _y >= MAP_HEIGHT)
                continue;
            
            if (levelPath[_x][_y] == _TILE_NOT_FLAGGED)
            {
                var _tile = levelMap[_x][_y];
                
                if (_tile != _TILE_VOID && _tile != _TILE_SPIKES)
                {
                    levelPath[_x][_y] = _TILE_INSIDE;
                    _pathLength++;
                    xPathCheck[_pathLength] = _x;
                    yPathCheck[_pathLength] = _y;
                }
                else
                {
                    levelPath[_x][_y] = _TILE_OUTSIDE;
                }
                
                _tileFlagged = true;
                break;
            }
        }
        
        if (yPathCheck[_pathLength] == _row)
        {
            xPathCheck[0] = xPathCheck[_pathLength];
            yPathCheck[0] = yPathCheck[_pathLength];
            _pathClear = true;
            _pathCheckDone = true;
            break;
        }
        
        if (++_stepsTotal >= 32)
        {
            _pathCheckDone = true;
            break;
        }
        
        if (!_tileFlagged)
        {
            if (_pathLength > 0)
            {
                _pathLength--;
            }
            else
            {
                _pathCheckDone = true;
                break;
            }
        }
    }
    
    if (!_pathClear)
    {
        for (var i = 0; i < MAP_WIDTH; i++)
            levelMap[i][_row] = _TILE_FLOOR;
    }
    
    var _rowY = _row * 16;
    
    for (var i = 0; i < MAP_WIDTH; i++)
    {
        var _tile = levelMap[i][_row];
        var _rowX = i * 16;
        
        if (_tile == _TILE_VOID)
            continue;
        
        var _ground = instance_create(_rowX, _rowY, o31_mgFloor);
        _ground.image_index = (rowOddEven + _row + i) % 2;
        _ground.depth = 1000 - i - (_row * 10);
        
        switch (_tile)
        {
            case _TILE_BRIDGE:
                _ground.sprite_index = s31_mgBridge;
                _ground.image_index = 0;
                break;
            
            case _TILE_COIN:
                instance_create(_rowX, _rowY, o31_mgCoin);
                break;
            
            case _TILE_SPIKES:
                instance_create(_rowX, _rowY, o31_mgSpikes);
                break;
            
            case _TILE_LIPS:
                instance_create(_rowX, _rowY, o31_mgLips);
                break;
        }
    }
    
    return _rowType;
}
