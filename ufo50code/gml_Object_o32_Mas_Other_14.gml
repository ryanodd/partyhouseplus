generalTimer = (99 - TIMER_START) * 60;
onionsDelivered[dayNumber] = 0;
returnToBase = false;
statePortrait = PORTRAIT_STATIC;
stepPortrait = 0;
tPortrait = 0;
turnPortrait = 0;
checkpointRadiusMin = 0;
checkpointRadiusMax = 1024 + (dayNumber * 256);
checkpointActive = 0;
checkPointActiveName1 = checkpointName[checkpointActive][0];
checkPointActiveName2 = checkpointName[checkpointActive][1];
scr32_Checkpoint(true);
tPointer = 0;
event_user(USER_UPDATE_HUD_TIMER);
player = instance_create(x + 8, y + 8, o32_Player);
cameraCenterX = (x + 8) - 144;
cameraCenterY = (y + 8) - 108;
cameraOffsetAimX = lengthdir_x(cameraThreshold, 0);
cameraOffsetAimY = lengthdir_y(cameraThreshold, 0);
cameraOffsetX = cameraOffsetAimX;
cameraOffsetY = cameraOffsetAimY;
set_view(cameraCenterX + cameraOffsetX, cameraCenterY + cameraOffsetY);

if (dayEvent == EVENT_RAIN)
    instance_create(0, 0, o32_FxRain);

with (o32_dRoad)
{
    var _r = 0;
    
    if (image_xscale > image_yscale)
    {
        _r++;
        
        if (_r > 80)
            break;
        
        for (var _x = 0; _x < image_xscale; _x++)
        {
            var _xx = x + (_x * 16);
            
            if (scrChoose(0, 1) && !position_meeting(_xx, y - 16, oBlockPar) && !position_meeting(_xx, y - 16, o32_dRoad) && position_meeting(_xx + 8, y - 32, oBlockPar) ^^ position_meeting(_xx - 8, y - 32, oBlockPar))
                instance_create(_xx, y - 16, o32_Hydrant);
        }
    }
}
