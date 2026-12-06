if (subState == 0)
{
    subState++;
    cameraMode = CAM_GOTO;
    camTargetX = room_width - LEVEL_RIGHT - 192;
    camTargetY = cameraY;
    cameraSpeed = 3;
}

if (subState == 1)
{
    if (scr13_CameraDone())
        subState++;
    
    if (fire2pressed)
        p1Skip = true;
    
    if (numPlayers == 2 && bFire2pressed[1])
        p2Skip = true;
    
    if ((numPlayers == 1 && p1Skip) || (numPlayers == 2 && p1Skip && p2Skip))
    {
        cameraMode = CAM_STOP;
        futureState = STATE_TURN_READY;
    }
}

if (subState == 2)
{
    if (stateTimer++ >= 120 || fire2pressed)
    {
        cameraMode = CAM_STOP;
        futureState = STATE_TURN_READY;
    }
}
