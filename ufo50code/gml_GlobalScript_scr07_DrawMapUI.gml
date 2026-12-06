function scr07_DrawMapUI(arg0, arg1)
{
    var _interest = ds_map_find_value(areaInterestMap, mapRoom);
    var _doors = ds_map_find_value(doorGridMap, mapRoom);
    draw_sprite(s07__GravGunsMenu, menuFrame, arg0, arg1);
    
    if (menuFrame < 4)
    {
        menuFrame = min(menuFrame + 0.8, 4);
        exit;
    }
    
    scrSetFont(global.fontTall);
    draw_text((arg0 + 144) - 104, arg1 + 16, scrString("ui_level") + string(clearanceLevel));
    draw_text(arg0 + 144, arg1 + 16, string(shields));
    draw_text(arg0 + 144, arg1 + 16 + 128, string(modLimit - 2));
    
    for (var i = 0; i < 4; i++)
    {
        if (codes[i] > 0)
            draw_sprite(s07_Codes, i * 2, arg0 + 31 + (32 * i), (arg1 + 192) - 3);
    }
    
    draw_set_halign(fa_center);
    var _locationName = "";
    var _zoneColor = global.palette[13];
    var teleportUpList = array_create(10);
    var teleportDownList = array_create(10);
    
    switch (mapRoom)
    {
        case rm07_GravGuns:
            _locationName = scrString("ui_location_zone1");
            break;
        
        case rm07_GravGuns2:
            _locationName = scrString("ui_location_zone2");
            _zoneColor = global.palette[11];
            break;
        
        case rm07_GravGuns3:
            _locationName = scrString("ui_location_zone3");
            _zoneColor = global.palette[10];
            break;
        
        case rm07_GravGuns4:
            _locationName = scrString("ui_location_zone4");
            _zoneColor = global.palette[9];
            break;
    }
    
    draw_text(arg0 + 264, arg1 + 16, _locationName);
    draw_set_halign(fa_left);
    scrSetFont(global.fontTerminal);
    draw_text_ext(arg0 + 172, arg1 + 140, scrString("ui_objective"), 10, 192);
    draw_text_ext(arg0 + 172, arg1 + 158, missionText, 10, 188);
    scrSetFont(global.fontNoShadow);
    var _height = o07__Game.screenHeightEx;
    
    if (room == rm07_GravGuns)
        _height = o07__Game.screenHeight;
    
    var _scol = (floor(current_time div 120) % 3) == 0;
    var _dfls = (floor(current_time div 120) % 4) < 2;
    
    if (room == rm07_GravGuns4)
    {
        arg0 += 16;
        arg1 += 24;
    }
    
    for (var _xx = 0; _xx < ds_grid_width(areaGrid); _xx++)
    {
        for (var _yy = 0; _yy < ds_grid_height(areaGrid); _yy++)
        {
            var _area = ds_grid_get(areaGrid, _xx, _yy);
            
            if (is_undefined(_area) || _area == -1 || _area > 200)
                continue;
            
            if (areaVisited[_area])
            {
                if (ds_grid_get(areaGrid, _xx, _yy) == currArea && mapRoom == room)
                {
                    if (_scol)
                        draw_set_color(c_white);
                    else
                        draw_set_color(global.palette[4]);
                }
                else
                {
                    draw_set_color(_zoneColor);
                }
                
                var _w = 1;
                var _h = 1;
                
                if (_yy < (ds_grid_height(areaGrid) - 1) && ds_grid_get(areaGrid, _xx, _yy + 1) == ds_grid_get(areaGrid, _xx, _yy))
                    _h++;
                
                if (_xx < (ds_grid_width(areaGrid) - 1) && ds_grid_get(areaGrid, _xx + 1, _yy) == ds_grid_get(areaGrid, _xx, _yy))
                    _w++;
                
                draw_rectangle((_xx * 16) + arg0 + 185, (_yy * 8) + arg1 + 44, (_xx * 16) + arg0 + 182 + (16 * _w), (_yy * 8) + arg1 + 42 + (8 * _h), 0);
                
                if (ds_grid_get(_interest, _xx, _yy) == 1)
                {
                    if (ds_grid_get(areaGrid, _xx, _yy) == currArea && mapRoom == room)
                    {
                        draw_set_color(global.palette[14]);
                        draw_text((_xx * 16) + arg0 + 188, (_yy * 8) + arg1 + 44, scrString("ui_save_pod"));
                    }
                    else
                    {
                        draw_set_color(global.palette[14]);
                        draw_roundrect((_xx * 16) + arg0 + 187, (_yy * 8) + arg1 + 43, (_xx * 16) + arg0 + 188 + 7, (_yy * 8) + arg1 + 44 + 6, false);
                        draw_set_color(global.palette[22]);
                        draw_text((_xx * 16) + arg0 + 188, (_yy * 8) + arg1 + 44, scrString("ui_save_pod"));
                    }
                }
                
                if (ds_grid_get(_interest, _xx, _yy) == 2)
                {
                    draw_set_color(global.palette[21]);
                    draw_text((_xx * 16) + arg0 + 188, (_yy * 8) + arg1 + 43, ".");
                }
                
                if (ds_grid_get(_interest, _xx, _yy) == 3)
                {
                    draw_set_color(global.palette[0]);
                    draw_text((_xx * 16) + arg0 + 188, (_yy * 8) + arg1 + 44, scrString("ui_teleporter"));
                    
                    if (_yy < 5)
                        teleportUpList[_xx] = true;
                    else
                        teleportDownList[_xx] = true;
                }
                
                if (ds_grid_get(_interest, _xx, _yy) == 4)
                {
                    draw_set_color(global.palette[21]);
                    draw_text((_xx * 16) + arg0 + 188, (_yy * 8) + arg1 + 44, scrString("ui_exit"));
                }
                
                if ((ds_grid_get(_doors, _xx, _yy) % 10) > 0)
                {
                    var _doorCol = global.palette[2];
                    var _locked = 0;
                    
                    if (floor(ds_grid_get(_doors, _xx, _yy) % 10) == 2)
                    {
                        _doorCol = global.palette[11];
                        
                        if (o07__Game.clearanceLevel < 1)
                            _locked = 1;
                        else
                            _locked = 2;
                    }
                    else if (floor(ds_grid_get(_doors, _xx, _yy) % 10) == 3)
                    {
                        _doorCol = global.palette[13];
                        
                        if (o07__Game.clearanceLevel < 2)
                            _locked = 1;
                        else
                            _locked = 2;
                    }
                    else if (floor(ds_grid_get(_doors, _xx, _yy) % 10) == 4)
                    {
                        _doorCol = global.palette[14];
                        
                        if (o07__Game.clearanceLevel < 3)
                            _locked = 1;
                        else
                            _locked = 2;
                    }
                    
                    draw_sprite_ext(s07_UIMapDoor, 0, (_xx * 16) + arg0 + 184, (_yy * 8) + arg1 + 47, 1, 1, 0, _doorCol, 1);
                    
                    if (_locked == 1)
                        draw_sprite_ext(s07_UIMapDoor, 1, (_xx * 16) + arg0 + 184, (_yy * 8) + arg1 + 47, 1, 1, 0, c_white, 1);
                    
                    if (_locked == 2 && _dfls)
                        draw_sprite_ext(s07_UIMapDoor, 1, (_xx * 16) + arg0 + 184, (_yy * 8) + arg1 + 47, 1, 1, 0, c_white, 1);
                }
                
                if ((floor(ds_grid_get(_doors, _xx, _yy) / 10) % 10) > 0)
                {
                    var _doorCol = global.palette[2];
                    var _locked = 0;
                    
                    if (floor(ds_grid_get(_doors, _xx, _yy) / 10) == 2)
                    {
                        _doorCol = global.palette[11];
                        
                        if (o07__Game.clearanceLevel < 1)
                            _locked = 1;
                        else
                            _locked = 2;
                    }
                    else if (floor(ds_grid_get(_doors, _xx, _yy) / 10) == 3)
                    {
                        _doorCol = global.palette[13];
                        
                        if (o07__Game.clearanceLevel < 2)
                            _locked = 1;
                        else
                            _locked = 2;
                    }
                    else if (floor(ds_grid_get(_doors, _xx, _yy) / 10) == 4)
                    {
                        _doorCol = global.palette[14];
                        
                        if (o07__Game.clearanceLevel < 3)
                            _locked = 1;
                        else
                            _locked = 2;
                    }
                    
                    draw_sprite_ext(s07_UIMapDoor, 0, (_xx * 16) + arg0 + 200, (_yy * 8) + arg1 + 47, 1, 1, 0, _doorCol, 1);
                    
                    if (_locked == 1)
                        draw_sprite_ext(s07_UIMapDoor, 1, (_xx * 16) + arg0 + 200, (_yy * 8) + arg1 + 47, 1, 1, 0, c_white, 1);
                    else if (_locked == 2 && _dfls)
                        draw_sprite_ext(s07_UIMapDoor, 1, (_xx * 16) + arg0 + 200, (_yy * 8) + arg1 + 47, 1, 1, 0, c_white, 1);
                }
                
                if ((floor(ds_grid_get(_doors, _xx, _yy) / 100) % 10) > 0)
                {
                    var _doorCol = global.palette[2];
                    draw_sprite_ext(s07_UIMapDoor, 0, (_xx * 16) + arg0 + 192, (_yy * 8) + arg1 + 43, 1, 0.3, 0, _doorCol, 1);
                }
                
                if ((floor(ds_grid_get(_doors, _xx, _yy) / 1000) % 10) > 0)
                {
                    var _doorCol = global.palette[2];
                    draw_sprite_ext(s07_UIMapDoor, 0, (_xx * 16) + arg0 + 192, (_yy * 8) + arg1 + 51, 1, 0.3, 0, _doorCol, 1);
                }
            }
            else if (ds_grid_get(_interest, _xx, _yy) != 0)
            {
                draw_set_color(global.palette[3]);
                draw_text((_xx * 16) + arg0 + 188, (_yy * 8) + arg1 + 44, "?");
            }
        }
    }
    
    if (mapRoom == rm07_GravGuns || mapRoom == rm07_GravGuns2)
        draw_sprite_ext(sArrowMore, 0, arg0 + 184, arg1 + 44, 1, -1, 0, c_white, 1);
    
    if (mapRoom == rm07_GravGuns || mapRoom == rm07_GravGuns3)
        draw_sprite(sArrowMore, 0, arg0 + 184, arg1 + 123);
    
    draw_set_color(c_white);
    scrSetFont(global.fontTerminal);
}
