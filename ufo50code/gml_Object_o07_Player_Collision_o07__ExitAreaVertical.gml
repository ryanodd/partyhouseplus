if (state == -99)
    exit;

if (o07__Game.state == 1)
    exit;

yLandPrev = yLand;
var exiting = false;
flipped = false;
lookCount = 0;

if (other.y < o07__Game.areaY && !flip)
{
    if (y <= (o07__Game.areaY - 16))
        flip = true;
    else
        exit;
}

if ((other.y + 32) > (o07__Game.areaY + o07__Game.areaHeight) && flip)
{
    if (y >= (o07__Game.areaY + o07__Game.areaHeight + 16))
        flip = false;
    else
        exit;
}

if (o07__Game.state == 0)
{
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
    
    if (y < (other.y + 16))
    {
        other.moveUp = false;
        o07__Game.nextArea = other.downArea;
        exiting = true;
    }
    else
    {
        other.moveUp = true;
        o07__Game.nextArea = other.upArea;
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
            areaY *= screenHeight;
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
