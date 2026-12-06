if (subState == 0)
{
    if (numPlayers == 1 && player == 1)
    {
        muteBGM();
        stateBGM = 0;
    }
    
    subState++;
    stateTimer = 0;
    messageTimer = 0;
}

if (subState == 1)
{
    with (o13__Character)
        disableMovement = true;
    
    if ((!scr13_ActionOngoing() && cameraMode != CAM_ACTION) || stateTimer++ >= 600)
    {
        with (o13__Character)
        {
            pushing = false;
            pushBlock = -4;
            pushTimer = 0;
        }
        
        with (o13__Character)
            throwDelay = 0;
        
        with (o13__Pickup)
            objOnWatch = false;
        
        with (o13__Character)
            objOnWatch = false;
        
        if (numPlayers == 2)
        {
            if (player == 2 && turnCounter < TURN_COUNT_2P)
                turnCounter++;
            else if (player == 1 && turnCounter == TURN_COUNT_2P)
                turnCounter++;
        }
        
        subState++;
        stateTimer = 0;
    }
}

if (subState == 2)
{
    stateTimer++;
    
    if (stateTimer >= 64)
        subState++;
    
    if (numPlayers == 1 && player == 2)
        subState++;
}

if (subState == 3)
{
    if (scr13_CheckForVictory())
    {
        futureState = STATE_MATCH_OVER;
    }
    else
    {
        ds_list_delete(teamList[player], 0);
        
        if (verify(activeChar))
            ds_list_add(teamList[player], activeChar);
        
        for (var p = 1; p <= 2; p++)
        {
            if (!ds_list_empty(teamList[p]))
            {
                var i = ds_list_size(teamList[p]) - 1;
                
                while (i >= 0)
                {
                    if (!verify(ds_list_find_value(teamList[p], i)))
                        ds_list_delete(teamList[p], i);
                    
                    i--;
                }
            }
        }
        
        if (player == 1)
            player = 2;
        else
            player = 1;
        
        if (numPlayers == 1)
        {
            if (player == 1)
                futureState = STATE_TURN_READY;
            else if (player == 2)
                futureState = STATE_AI_TURN_GO;
        }
        else
        {
            futureState = STATE_TURN_READY;
        }
    }
}
