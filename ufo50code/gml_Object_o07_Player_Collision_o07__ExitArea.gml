if (state == -99)
    exit;

yLandPrev = yLand;
var exiting = false;

if (o07__Game.state == 0)
{
    if (place_meeting(x, y, o07_zDoor))
    {
        repeat (16)
        {
            var _b = false;
            
            with (obj_floor)
            {
                if (object_index != o07_zDoorBlock)
                {
                    if (place_meeting(x, y - other.yscale, other.id))
                    {
                        _b = true;
                        break;
                    }
                }
            }
            
            if (_b)
                break;
            
            if (!place_meeting(x, y + yscale, obj_jumpthrubox))
                y += yscale;
            else
                break;
        }
    }
    
    scr07_RoomCleanupOnExit();
    instance_activate_object(obj_jumpthrubox);
    instance_activate_object(o07__eAcid);
    instance_activate_object(o07_DoorPadBot);
    instance_activate_object(o07_eSpikesRed);
    instance_activate_object(o07_NoFlipZone);
    instance_activate_object(o07_SaveStation);
    o07__Game.state = 1;
    
    if (o07__Game.bossActive)
    {
        muteBGM();
        o07__Game.tBgm = 60;
        o07__Game.bossActive = false;
    }
    
    hspd = 0;
    vspd = 0;
    
    with (o07_pShadow)
        instance_destroy();
    
    other.active = true;
    
    with (o07_DoorPadBot)
        active = false;
    
    if (x < (other.x + 16))
    {
        other.moveLeft = false;
        o07__Game.nextArea = other.rightArea;
        exiting = true;
    }
    else
    {
        other.moveLeft = true;
        o07__Game.nextArea = other.leftArea;
        exiting = true;
    }
}

if (exiting)
{
    with (o07__Game)
    {
        currArea = nextArea;
        
        if (room == rm07_GravGuns)
        {
            areaX = ds_grid_value_x(areaGrid, 0, 0, 11, 11, currArea);
            areaY = ds_grid_value_y(areaGrid, 0, 0, 11, 11, currArea);
            var _w = 0;
            
            repeat (10 - areaX)
            {
                if (ds_grid_get(areaGrid, areaX + _w, areaY) == currArea)
                    _w++;
                else
                    break;
            }
            
            areaWidth = _w;
            var _h = 0;
            
            repeat (10 - areaY)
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
            areaY = ceil(areaY * screenHeight);
        }
        else
        {
            areaX = ds_grid_value_x(areaGrid, 0, 0, 11, 11, currArea);
            areaY = ds_grid_value_y(areaGrid, 0, 0, 11, 11, currArea);
            var _w = 0;
            
            repeat (10 - areaX)
            {
                if (ds_grid_get(areaGrid, areaX + _w, areaY) == currArea)
                    _w++;
                else
                    break;
            }
            
            areaWidth = _w;
            var _h = 0;
            
            repeat (10 - areaY)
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
    }
}
