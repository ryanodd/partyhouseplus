function scr07_PlayerTraverseDoor()
{
    scr07_RoomCleanupOnExit();
    var _doorThru = instance_place(x, y, o07_DoorIn);
    var _lArea;
    
    if (!verify(_doorThru))
    {
        if (o07__Game.debugOn)
        {
            if (o07__Game.debugWarpTo == -1)
            {
                exit;
            }
            else
            {
                _lArea = currArea;
                currArea = o07__Game.debugWarpTo;
                o07__Game.debugWarpTo = -1;
            }
        }
        else
        {
            exit;
        }
    }
    else
    {
        _lArea = o07__Game.currArea;
        o07__Game.currArea = _doorThru.areaTo;
    }
    
    var _x = x;
    var _y = y;
    var _areaYBuffer = 0;
    var _screenHeight = o07__Game.screenHeightEx;
    
    if (room == rm07_GravGuns)
    {
        _screenHeight = o07__Game.screenHeight;
        
        if ((floor(o07__Game.areaY / o07__Game.screenHeightEx) % 2) == 1)
            _areaYBuffer = 8;
    }
    
    with (o07__Game)
    {
        instance_activate_object(o07_DoorIn);
        var _areaX = ds_grid_value_x(areaGrid, 0, 0, 11, 11, currArea);
        var _areaY = ds_grid_value_y(areaGrid, 0, 0, 11, 11, currArea);
        var _w = 0;
        
        repeat (11 - _areaX)
        {
            if (ds_grid_get(areaGrid, _areaX + _w, _areaY) == currArea)
                _w++;
            else
                break;
        }
        
        var _areaWidth = _w;
        var _h = 0;
        
        repeat (11 - _areaY)
        {
            if (ds_grid_get(areaGrid, _areaX, _areaY + _h) == currArea)
                _h++;
            else
                break;
        }
        
        var _areaHeight = _h;
        trace("SEARCHING AREA FOR DOOR", currArea, _areaX, _areaY, _areaWidth, _areaHeight);
        var _doorOut = -4;
        
        with (o07_DoorIn)
        {
            trace("DOOR", x, y);
            
            if (ds_grid_get(o07__Game.areaGrid, floor(x / o07__Game.screenWidth), floor(y / _screenHeight)) == o07__Game.currArea)
            {
                _doorOut = id;
                trace("DOOR FOUND!");
            }
        }
        
        if (_doorOut != -4)
        {
            areaWidth = _areaWidth * screenWidth;
            areaHeight = _areaHeight * _screenHeight;
            areaX = _areaX * screenWidth;
            areaY = _areaY * _screenHeight;
            scrDeactivateOutsideArea(areaX, areaY, areaWidth, areaHeight);
            trace("DEACTIVATED OUTSIDE AREA", _areaX, _areaY, _areaWidth, _areaHeight);
            _x = _doorOut.x + 16;
            _y = _doorOut.y + 33;
        }
        else
        {
            currArea = _lArea;
        }
        
        if (currArea == 4000)
        {
            muteBGM();
            var obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + 32, oDCut);
            
            with (obj)
            {
                image = s07_cutBoss;
                imageEnd = 2;
                imageLen[0] = 1;
                imageLen[1] = 4;
                autoPlay = false;
                skippable = false;
                var _str = scrStringSplit("boss_final_intro_1", 42, 3);
                str1[1] = _str[0];
                str2[1] = _str[1];
                str3[1] = _str[2];
                _str = scrStringSplit("boss_final_intro_2", 42, 3);
                str1[2] = _str[0];
                str2[2] = _str[1];
                str3[2] = _str[2];
                _str = scrStringSplit("boss_final_intro_3", 42, 3);
                str1[3] = _str[0];
                str2[3] = _str[1];
                str3[3] = _str[2];
                _str = scrStringSplit("boss_final_intro_4", 42, 3);
                str1[4] = _str[0];
                str2[4] = _str[1];
                str3[4] = _str[2];
            }
        }
        
        instance_activate_object(o07_Player);
        instance_activate_object(o07_pDrone);
        instance_activate_object(o07_zDoorBlock);
        instance_activate_object(o07__Game);
        set_view(clamp((_x div o07__Game.screenWidth) * screenWidth, areaX, (areaX + areaWidth) - screenWidth), clamp((_y div _screenHeight) * _screenHeight, areaY + _areaYBuffer, (areaY + areaHeight) - _screenHeight));
        o07_Player.image_speed = 0;
        tileFlicker = 50;
        alarm[1] = 1;
        alarm[2] = 20;
        tile_layer_hide(2000000);
        tile_layer_hide(200000);
        tile_layer_hide(200001);
        tile_layer_hide(200002);
        tile_layer_hide(200003);
        tile_layer_hide(100000);
        tile_layer_hide(10000);
        
        if (layer_exists("TileCorrections"))
            layer_set_visible("TileCorrections", false);
    }
    
    var pos;
    pos[0] = _x;
    pos[1] = _y;
    return pos;
}
