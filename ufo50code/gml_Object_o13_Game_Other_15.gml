if (subState == 0)
{
    subState++;
    scrBGM(bgm13_stingLawmen, false);
    stateBGM = 5;
    
    if (instance_number(o13_Officer) == 0)
    {
        player = 1;
        futureState = STATE_TURN_READY;
        exit;
    }
    
    turnTimer = TURN_AI_TIME;
    
    with (o13_Officer)
    {
        disableMovement = false;
        active = true;
        alreadyPunched = false;
        
        if (mode == CHASE && !loaded && bullets > 0)
            loaded = true;
    }
    
    with (o13_Robber)
        onWatch = true;
    
    with (o13__Pickup)
        objOnWatch = true;
    
    with (o13__Pickup)
        objOnWatch = true;
    
    with (o13_Robber)
        objOnWatch = true;
    
    with (o13_Officer)
        objOnWatch = true;
    
    var closestOfficer = -4;
    var closestDistance = 999999;
    
    with (o13_Officer)
    {
        if (mode == PATROL || mode == CHASE)
        {
            var dist = point_distance(x, y, other.cameraX, other.cameraY);
            
            if (dist < closestDistance)
            {
                closestDistance = dist;
                closestOfficer = id;
            }
        }
    }
    
    if (!verify(closestOfficer))
    {
        player = 1;
        futureState = STATE_TURN_READY;
        muteBGM();
        exit;
    }
    else
    {
        activeChar = closestOfficer;
    }
    
    cameraMode = CAM_FOLLOW;
    camTargetObj = activeChar;
    cameraSpeed = 20;
    camDelay = 2;
}

if (subState == 1)
{
    if (!lawmenTurnNotification)
    {
        scr13_OnScreenMessage("lawmen_turn", 96);
        lawmenTurnNotification = true;
    }
    
    if (freezeFrame)
        exit;
    
    if (turnTimer > 0)
        turnTimer--;
    
    if (turnTimer <= 0)
    {
        with (o13_Officer)
        {
            disableMovement = true;
            active = false;
        }
        
        with (o13__Character)
            onWatch = false;
        
        camDisabledList = false;
        futureState = STATE_TURN_END;
    }
}
