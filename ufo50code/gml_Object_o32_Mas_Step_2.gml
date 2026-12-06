if (instance_exists(player))
{
    cameraCenterX = player.x - 192 - 48;
    cameraCenterY = player.y - 108;
    
    if (abs(angle_difference(player.dirCam, cameraDirection)) > 45)
    {
        cameraDirection = player.dirCam;
        cameraOffsetAimX = lengthdir_x(cameraThreshold, player.dirCam);
        cameraOffsetAimY = lengthdir_y(cameraThreshold, player.dirCam);
    }
}

if (cameraDelay > 0)
{
    cameraDelay--;
}
else if (cameraOffsetX != cameraOffsetAimX || cameraOffsetY != cameraOffsetAimY)
{
    cameraSpeed += 0.01;
    cameraSpeed = min(cameraSpeed, cameraSpeedMax);
}
else
{
    cameraSpeed = 0;
    cameraDelay = 30;
}

if ((cameraOffsetX + cameraSpeed) < cameraOffsetAimX)
    cameraOffsetX += cameraSpeed;
else if ((cameraOffsetX - cameraSpeed) > cameraOffsetAimX)
    cameraOffsetX -= cameraSpeed;
else
    cameraOffsetX = cameraOffsetAimX;

if ((cameraOffsetY + cameraSpeed) < cameraOffsetAimY)
    cameraOffsetY += cameraSpeed;
else if ((cameraOffsetY - cameraSpeed) > cameraOffsetAimY)
    cameraOffsetY -= cameraSpeed;
else
    cameraOffsetY = cameraOffsetAimY;

var _xv = floor(cameraCenterX + cameraOffsetX);
var _yv = floor(cameraCenterY + cameraOffsetY);
set_view(_xv, _yv);
xPlayfield = _xv + 96;
yPlayfield = _yv;

if (state == GAMESTATE_PLAY)
    event_user(USER_REGION_BASED_SPAWNING);
