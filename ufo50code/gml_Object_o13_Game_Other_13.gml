if (subState == 0)
{
    subState++;
    turnReadySoundTrig = false;
    activeChar = ds_list_find_value(teamList[player], 0);
    
    if (!verify(activeChar))
    {
        futureState = STATE_TURN_END;
        exit;
    }
    
    if (numPlayers == 1)
        currRobberType = activeChar.robberType;
    
    cameraMode = CAM_FOLLOW;
    camTargetObj = activeChar;
    cameraSpeed = 20;
}

if (subState == 1)
{
    if (scr13_CameraDone())
        subState++;
}

if (subState == 2)
{
    if (!turnReadySoundTrig)
    {
        scrSfx(soundTurnReady, 10);
        turnReadySoundTrig = true;
    }
    
    if (fire2pressed || fire1pressed || pressRight || pressLeft || pressUp || pressDown)
    {
        savePressUp = pressUp;
        saveFire1pressed = fire1pressed;
        saveFire2pressed = fire2pressed;
        futureState = STATE_TURN_GO;
    }
}
