if (subState == 0)
{
    subState++;
    stateTimer = 0;
    
    if (numPlayers == 1)
    {
        if (!turnTimerActive)
            stateBGM = 1;
        else
            stateBGM = 2;
        
        scrBGM(playerTurnBGM[currRobberType][stateBGM]);
    }
    else if (stateBGM == 0)
    {
        stateBGM = 2;
        scrBGM(versusBGM);
    }
    
    with (activeChar)
    {
        active = true;
        
        if (!dizzyTimer && !loading)
            disableMovement = false;
    }
    
    turnTimer = TURN_GO_TIME;
    
    with (o13__Character)
    {
        if (id != other.activeChar)
        {
            disableMovement = true;
            active = false;
        }
        
        if (team != other.player)
            onWatch = true;
        else
            onWatch = false;
        
        if (controller == 0 && sawPlayer)
        {
            sawPlayer--;
            
            if (sawPlayer == 0 && mode == CHASE)
                mode = PATROL;
        }
        
        if (controller == 0 && mode == CHASE && !sawPlayer)
        {
            chaseTime++;
            
            if (chaseTime >= 2)
                mode = PATROL;
        }
        
        if (controller == 0 && sawPlayer && abs(chaseTargetY - y) <= 8)
            chaseX = true;
        
        chaseY = true;
    }
    
    with (o13__Pickup)
        objOnWatch = true;
    
    with (o13__Character)
        objOnWatch = true;
    
    if (numPlayers == 2 && player == 1)
    {
        if (turnCounter == TURN_COUNT_2P)
        {
            messageTimer = 120;
            messageContent = "time_warning";
        }
        
        if (turnCounter == (TURN_COUNT_2P - 1))
        {
            messageTimer = 120;
            messageContent = "time_warning2";
        }
    }
    
    timePassed = 0;
}

if (subState == 1)
{
    if (tHorseStinger > 0)
        tHorseStinger--;
    
    if (freezeFrame)
        exit;
    
    if (cameraMode == CAM_ACTION)
        exit;
    
    if (verify(activeChar))
    {
        if (activeChar.controller != 0 && scr13_OffScreen(activeChar) && activeChar.y >= 0)
        {
            if (stateTimer++ >= 120 && (cameraMode != CAM_FOLLOW || camTargetObj != activeChar))
            {
                cameraMode = CAM_FOLLOW;
                camTargetObj = activeChar;
                cameraSpeed = 20;
            }
            
            exit;
        }
    }
    
    if (scr13_CheckForVictory())
    {
        futureState = STATE_MATCH_OVER;
        exit;
    }
    
    stateTimer = 0;
    
    if (numPlayers == 1 && ceil(matchTimer / 60) == (currLevel.timeLimit - 9))
    {
        messageTimer = 120;
        messageContent = "time_warning";
    }
    
    if (currLevel.horse != false && ((stolenMoney >= currLevel.moneyGoal && currLevel.moneyGoal > 0) || (instance_number(o13_Officer) == 0 && currLevel.killMission == KILL_ALL) || (instance_number(o13_Sheriff) == 0 && currLevel.killMission == KILL_SHERIFF) || (hitSwitch && currLevel.killMission == KILL_SWITCH) || (bulletSupply[1] == bulletMax && currLevel.killMission == KILL_AMMO)) && instance_number(o13_Horse) == 0)
    {
        scrBGM(bgm13_stingEscape, false);
        stateBGM = 20;
        tHorseStinger = 480;
        var horseObj = instance_create(horseX + (256 * currLevel.horse), HORSE_Y, o13_Horse);
        horseObj.moveDirection = -1 * currLevel.horse;
        
        if (currLevel.horseRider != -4)
        {
            horseObj.riderSprite[horseObj.riderIndex] = currLevel.horseRider;
            horseObj.riderIndex++;
        }
        
        scr13_CameraGotoAction(horseX, HORSE_Y);
        
        if (point_distance(cameraX, cameraY, horseX, HORSE_Y) > 192)
            scr13_FreezeFrame(32, horseObj, false);
        else
            scr13_FreezeFrame(200, horseObj, false);
        
        scr13_OnScreenMessage("escape_to_horse", 120);
    }
    
    var activeCharDead = false;
    
    with (activeChar)
    {
        if (hp <= 0)
            activeCharDead = true;
    }
    
    var prevTurnTimerActive = turnTimerActive;
    turnTimerActive = false;
    
    if (numPlayers == 2)
        turnTimerActive = true;
    
    if (numPlayers == 1 && !activeCharDead)
    {
        with (o13_Officer)
        {
            if (hp > 0)
            {
                if (mode == PATROL || mode == CHASE)
                    other.turnTimerActive = true;
                
                if (dizzyTimer)
                    other.turnTimerActive = true;
            }
        }
        
        if (instance_number(o13_Robber) > 1)
            turnTimerActive = true;
    }
    
    if (prevTurnTimerActive != turnTimerActive)
    {
        if (instance_number(o13_Bullet) > 0)
        {
            turnTimerActive = false;
        }
        else
        {
            if (turnTimerActive)
                scr13_OnScreenMessage("timer_started", 96);
            else if (!activeCharDead)
                scr13_OnScreenMessage("timer_stopped", 96);
            
            matchTimer = floor(matchTimer / 60) * 60;
            turnTimer = TURN_GO_TIME;
        }
    }
    
    if (numPlayers == 1)
    {
        if (stateBGM == 1 && turnTimerActive)
        {
            stateBGM = 2;
            scrBGM(playerTurnBGM[currRobberType][stateBGM]);
        }
        else if (stateBGM == 2 && !turnTimerActive)
        {
            stateBGM = 1;
            scrBGM(playerTurnBGM[currRobberType][stateBGM]);
        }
        else if (stateBGM == 10 && !instance_exists(o13_Bullet) && !instance_exists(o13_Explosion))
        {
            if (!turnTimerActive)
                stateBGM = 1;
            else
                stateBGM = 2;
            
            scrBGM(playerTurnBGM[currRobberType][stateBGM]);
        }
        else if (stateBGM == 20 && tHorseStinger == 0)
        {
            if (!turnTimerActive)
                stateBGM = 1;
            else
                stateBGM = 2;
            
            if (!turnTimerActive)
                scrBGM(playerTurnBGM[currRobberType][stateBGM]);
        }
    }
    
    if (turnTimer > ((currLevel.timeLimit * 60) - matchTimer))
        turnTimer = (currLevel.timeLimit * 60) - matchTimer;
    
    if (turnTimerActive)
    {
        if (turnTimer == 180 || turnTimer == 120 || turnTimer == 60)
            scrSfx(soundTimeLow, 50);
    }
    
    if (turnTimer > 0)
    {
        if (turnTimerActive)
            turnTimer--;
        
        if (verify(currLevel) && numPlayers == 1)
            matchTimer = min(matchTimer + 1, currLevel.timeLimit * 60);
    }
    
    if (turnTimerActive)
    {
        var activeDisabled = false;
        
        with (activeChar)
            activeDisabled = disableMovement;
        
        if (!pressUp && !pressDown && !pressRight && !pressLeft && !holdRight && !holdLeft && !fire1 && !fire2 && !fire1pressed && !fire2pressed && !activeDisabled)
            timePassed++;
        else
            timePassed = 0;
    }
    
    if (!verify(activeChar))
        turnTimer = 0;
    
    if (turnTimer <= 0)
    {
        var midJump = false;
        
        with (activeChar)
        {
            if (!onGround && !ignoreFloor)
                midJump = true;
        }
        
        if (!midJump)
            subState++;
    }
    else if (timePassed >= TURN_PASS_TIME && (turnTimer % 60) == 0)
    {
        matchTimer += turnTimer;
        subState++;
    }
    
    global.solutionState = false;
    
    with (o13_Robber)
    {
        if (hp > 0)
        {
            var _wheelL = instance_place(x, y, o13_WheelsLeft);
            var _wheelR = instance_place(x, y, o13_WheelsRight);
            
            if (verify(_wheelL) || verify(_wheelR))
                global.solutionState = true;
        }
    }
}

if (subState == 2)
{
    trainSpeed = TRAIN_SPEED;
    
    with (o13__Character)
    {
        disableMovement = true;
        onWatch = false;
        active = false;
    }
    
    camDisabledList = false;
    futureState = STATE_TURN_END;
}
