function scr13_CameraDone()
{
    if (cameraMode == CAM_STOP)
    {
        return true;
    }
    else if (cameraMode == CAM_GOTO || cameraMode == CAM_ACTION)
    {
        if (cameraX == camTargetX && cameraY == camTargetY)
            return true;
        else
            return false;
    }
    else if (cameraMode == CAM_FOLLOW)
    {
        if (verify(camTargetObj))
        {
            if (cameraX == scr13_CameraXLimit(camTargetObj.x) && cameraY == scr13_CameraYLimit(camTargetObj.y))
                return true;
            else
                return false;
        }
        else
        {
            return false;
        }
    }
    else
    {
        return false;
    }
}
