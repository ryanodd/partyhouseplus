if (room == rm07_GravGuns)
{
    currArea = ds_grid_get(areaGrid, o07_Player.x div screenWidth, o07_Player.y div screenHeight);
    areaX = ds_grid_value_x(areaGrid, 0, 0, 11, 11, currArea);
    areaY = ds_grid_value_y(areaGrid, 0, 0, 11, 11, currArea);
    var _w = 0;
    
    repeat (11 - areaX)
    {
        if (ds_grid_get(areaGrid, areaX + _w, areaY) == currArea)
            _w++;
        else
            break;
    }
    
    areaWidth = _w;
    var _h = 0;
    
    repeat (11 - areaY)
    {
        if (ds_grid_get(areaGrid, areaX, areaY + _h) == currArea)
            _h++;
        else
            break;
    }
    
    areaHeight = _h;
    areaWidth *= screenWidth;
    areaHeight *= screenHeight;
    areaX *= screenWidth;
    areaY *= screenHeight;
}
else
{
    currArea = ds_grid_get(areaGrid, o07_Player.x div screenWidth, o07_Player.y div screenHeightEx);
    areaX = ds_grid_value_x(areaGrid, 0, 0, 11, 11, currArea);
    areaY = ds_grid_value_y(areaGrid, 0, 0, 11, 11, currArea);
    var _w = 0;
    
    repeat (11 - areaX)
    {
        if (ds_grid_get(areaGrid, areaX + _w, areaY) == currArea)
            _w++;
        else
            break;
    }
    
    areaWidth = _w;
    var _h = 0;
    
    repeat (11 - areaY)
    {
        if (ds_grid_get(areaGrid, areaX, areaY + _h) == currArea)
            _h++;
        else
            break;
    }
    
    areaHeight = _h;
    areaWidth *= screenWidth;
    areaHeight *= lerp(screenHeight, screenHeightEx, _h > 1);
    areaX *= screenWidth;
    areaY *= screenHeightEx;
}

scrDeactivateOutsideArea(areaX, areaY, areaWidth, areaHeight);
instance_activate_object(o07_DoorIn);
ds_grid_destroy(tile_grid);
tile_grid = ds_grid_create(room_width div 16, room_height div 16);
alarm[1] = 2;
tileFlicker = 50;
alarm[2] = 1;
