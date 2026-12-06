function scr13_CameraGotoAction(arg0, arg1)
{
    var horseAppears = false;
    
    with (o13_Horse)
    {
        if (moveDirection != false)
            horseAppears = true;
    }
    
    with (o13_Game)
    {
        if (abs(arg0 - cameraX) < 176 && abs(arg1 - cameraY) < 80 && state == STATE_TURN_GO)
        {
            if (!horseAppears)
                return false;
        }
        
        if (cameraMode != CAM_ACTION)
        {
            oldCameraMode = cameraMode;
            oldCamTargetX = camTargetX;
            oldCamTargetY = camTargetY;
            oldCamTargetObj = camTargetObj;
            oldCameraSpeed = cameraSpeed;
        }
        
        camState = 0;
        camTimer = 0;
        camDelay = 0;
        cameraSpeed = 8;
        cameraMode = CAM_ACTION;
        camFailSafe = 0;
        
        if (abs(arg0 - cameraX) < 176 && abs(arg1 - cameraY) < 80 && !horseAppears)
        {
            camTargetX = cameraX;
            camTargetY = cameraY;
        }
        else
        {
            camTargetX = arg0;
            camTargetY = arg1;
        }
        
        if (is_array(camDisabledList))
        {
            for (var i = 0; i < array_length(camDisabledList); i++)
            {
                with (camDisabledList[i])
                    disableMovement = false;
            }
        }
        
        var camDisabledIndex = 0;
        camDisabledList = false;
        
        with (o13__Character)
        {
            if (!disableMovement)
            {
                disableMovement = true;
                other.camDisabledList[camDisabledIndex] = id;
                camDisabledIndex++;
            }
        }
        
        return true;
    }
}
