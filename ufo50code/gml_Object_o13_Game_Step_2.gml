if (cameraMode == CAM_STOP && !camDelay)
{
    cameraX = scr13_CameraXLimit(cameraX);
    cameraY = scr13_CameraYLimit(cameraY);
}

if (cameraMode == CAM_GOTO && !camDelay)
{
    __view_set(e__VW.VBorder, 0, 108);
    camTargetX = scr13_CameraXLimit(camTargetX);
    camTargetY = scr13_CameraYLimit(camTargetY);
    camTargetX = scrQuantize(camTargetX, 8);
    camTargetY = scrQuantize(camTargetY, 8) - 4;
    var dist = point_distance(cameraX, cameraY, camTargetX, camTargetY);
    
    if (dist <= cameraSpeed)
    {
        cameraX = camTargetX;
        cameraY = camTargetY;
    }
    else
    {
        var cameraDir = point_direction(cameraX, cameraY, camTargetX, camTargetY);
        cameraX += (cameraSpeed * dcos(cameraDir));
        cameraY += (-cameraSpeed * dsin(cameraDir));
    }
}

if (cameraMode == CAM_FOLLOW && !camDelay)
{
    if (verify(camTargetObj))
    {
        __view_set(e__VW.VBorder, 0, 100);
        camTargetX = camTargetObj.x;
        camTargetY = camTargetObj.y;
        camTargetX = scr13_CameraXLimit(camTargetX);
        camTargetY = scr13_CameraYLimit(camTargetY);
        var dist = point_distance(cameraX, cameraY, camTargetX, camTargetY);
        
        if (dist <= cameraSpeed)
        {
            cameraX = camTargetX;
            cameraY = camTargetY;
        }
        else
        {
            var cameraDir = point_direction(cameraX, cameraY, camTargetX, camTargetY);
            cameraX += (cameraSpeed * dcos(cameraDir));
            cameraY += (-cameraSpeed * dsin(cameraDir));
        }
    }
}

if (cameraMode == CAM_ACTION && !camDelay)
{
    if (camFailSafe++ >= 300)
        camState = 2;
    
    if (camState == 0)
    {
        var saveDontFreeze = dontFreeze;
        dontFreeze = -4;
        scr13_Freeze();
        dontFreeze = saveDontFreeze;
        __view_set(e__VW.VBorder, 0, 108);
        camTargetX = scr13_CameraXLimit(camTargetX);
        camTargetY = scr13_CameraYLimit(camTargetY);
        camTargetX = scrQuantize(camTargetX, 8);
        camTargetY = scrQuantize(camTargetY, 8) - 4;
        var dist = point_distance(cameraX, cameraY, camTargetX, camTargetY);
        
        if (dist <= cameraSpeed)
        {
            cameraX = camTargetX;
            cameraY = camTargetY;
        }
        else
        {
            var cameraDir = point_direction(cameraX, cameraY, camTargetX, camTargetY);
            cameraX += (cameraSpeed * dcos(cameraDir));
            cameraY += (-cameraSpeed * dsin(cameraDir));
        }
        
        if (scr13_CameraDone())
            camState = 1;
    }
    
    if (camState == 1)
    {
        with (dontFreeze)
            scr13_UnfreezeObject(false);
        
        if (state == STATE_TURN_GO)
        {
            var gearsTurning = false;
            
            with (o13_Gear)
            {
                if (opening)
                    gearsTurning = true;
            }
            
            with (o13_GearBG)
            {
                if (closing)
                    gearsTurning = true;
            }
            
            var horseApproaching = false;
            
            with (o13_Horse)
            {
                if (moveDirection != 0)
                    horseApproaching = true;
            }
            
            var explosionsHappening = false;
            
            with (o13__Pickup)
            {
                if (objVolatile && objHP == 0)
                    explosionsHappening = true;
            }
            
            var cowsRunning = false;
            
            with (o13_Cow)
            {
                if (spooked)
                    cowsRunning = true;
            }
            
            if (gearsTurning || horseApproaching || explosionsHappening || cowsRunning)
            {
            }
            else
            {
                camTimer++;
            }
            
            if (!freezeFrame && camTimer >= 24)
                camState = 2;
        }
        else
        {
            camState = 2;
        }
    }
    
    if (camState == 2)
    {
        focusCharIsDead = false;
        
        if (oldCameraMode == CAM_FOLLOW)
        {
            if (!verify(oldCamTargetObj))
                focusCharIsDead = true;
            else if (oldCamTargetObj.hp <= 0)
                focusCharIsDead = true;
        }
        
        if (!focusCharIsDead && state == STATE_TURN_GO)
        {
            cameraMode = oldCameraMode;
            camTargetX = oldCamTargetX;
            camTargetY = oldCamTargetY;
            camTargetObj = oldCamTargetObj;
            cameraSpeed = oldCameraSpeed;
        }
        else
        {
            cameraMode = CAM_STOP;
            cameraSpeed = 0;
            camTargetObj = -4;
            camTargetX = 0;
            camTargetY = 0;
        }
        
        if (is_array(camDisabledList))
        {
            for (var i = 0; i < array_length(camDisabledList); i++)
            {
                with (camDisabledList[i])
                    disableMovement = false;
            }
        }
    }
}

if (camDelay)
    camDelay--;

if (screenShake)
{
    screenShake--;
    cameraX += scrIRandomRange(-2, 2);
    cameraY += scrIRandomRange(-2, 2);
}

if (blackScreen)
{
    with (o13_BlackScreenFX)
        visible = true;
}
else
{
    with (o13_BlackScreenFX)
        visible = false;
}

if (cameraMode == CAM_ACTION && camState == 0)
{
}
else if (freezeFrame)
{
    freezeFrame--;
    scr13_Freeze();
    
    if (freezeFailSafe++ >= 300)
        freezeFrame = 0;
    
    if (freezeFrame == 0)
        scr13_Unfreeze();
}
else
{
    freezeFailSafe = 0;
}

camera.x = true_round(cameraX);
camera.y = true_round(cameraY);

enum e__VW
{
    XView,
    YView,
    WView,
    HView,
    Angle,
    HBorder,
    VBorder,
    HSpeed,
    VSpeed,
    Object,
    Visible,
    XPort,
    YPort,
    WPort,
    HPort,
    Camera,
    SurfaceID
}
