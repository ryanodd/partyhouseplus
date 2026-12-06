SUB_INIT = 0;
SUB_TURN_START = 1;
SUB_CHOOSE = 2;
SUB_AIM_START = 3;
SUB_AIM = 4;
SUB_CHARGE_START = 5;
SUB_CHARGE = 6;
SUB_ACTION = 7;
SUB_ACTION_END = 8;
SUB_SHOT_END = 9;
SUB_TURN_END = 10;

if (subState != SUB_INIT)
{
    if (aiTurn)
        scrGetInput(0);
    
    if (fire1)
        scout = true;
    else
        scout = false;
    
    if (fire1released)
        snapback = true;
    
    if (aiTurn)
        scrInputClear();
}

if (subState == SUB_INIT)
{
    scrBGM(bgm33_gameplay);
    scrTransition(14, 32, 0, -1, true);
    crystalX = 0;
    crystalY = 0;
    crystalTotal = 0;
    crystalTimer = 0;
    goldX = 0;
    goldY = 0;
    goldTotal = 0;
    goldTimer = 0;
    noCrystalMsgFlag[1] = false;
    noCrystalMsgFlag[2] = false;
    blocking = -4;
    msgContent = "";
    msgTimer = 0;
    winner = false;
    scout = false;
    snapback = false;
    turnsWithoutDamage = 0;
    damageThisTurn = false;
    uIndex[1] = 0;
    uIndex[2] = 0;
    player = attacker;
    currUnit = ds_list_find_value(battleList[player], uIndex[player]);
    futureSubState = SUB_TURN_START;
}

if (subState == SUB_TURN_START)
{
    currUnit = ds_list_find_value(battleList[player], uIndex[player]);
    projectile = -4;
    shotStep = 0;
    damageThisTurn = false;
    
    with (o33__Unit)
        visible = true;
    
    if (!aiTurn)
    {
        with (currUnit)
        {
            scrFlickerInit(id);
            flickerFlag = false;
            selected = true;
        }
    }
    
    if (scrTransitionDone() && msgTimer == 0)
        futureSubState = SUB_CHOOSE;
}

if (subState == SUB_CHOOSE)
{
    if (aiTurn)
    {
        event_user(14);
        
        with (currUnit)
            selected = true;
        
        fire2pressed = true;
    }
    
    with (o33__Unit)
        showStun = true;
    
    with (o33__Unit)
        showHP = true;
    
    if ((pressRight || pressLeft) && !scout && !aiTurn)
    {
        scrSfx(soundDiskNavi, 40);
        
        with (currUnit)
            selected = false;
        
        var currLeadership = leadership[player];
        
        if (mode == MODE_WAR && inCastle == player)
            currLeadership++;
        
        var maxUnit = min(currLeadership - 1, ds_list_size(battleList[player]) - 1);
        
        if (pressLeft || pressUp)
            uIndex[player]--;
        
        if (uIndex[player] < 0)
            uIndex[player] = maxUnit;
        
        if (pressRight || pressDown)
            uIndex[player]++;
        
        if (uIndex[player] > maxUnit)
            uIndex[player] = 0;
        
        currUnit = ds_list_find_value(battleList[player], uIndex[player]);
        
        with (currUnit)
        {
            scrFlickerInit(id);
            selected = true;
        }
    }
    
    if (fire2pressed && instance_exists(currUnit))
    {
        scrSfx(soundDiskSelect, 40);
        
        with (o33__Unit)
            selected = false;
        
        futureSubState = SUB_AIM_START;
    }
}

if (subState == SUB_AIM_START)
{
    with (o33__Unit)
        showStun = true;
    
    with (o33__Unit)
        showHP = true;
    
    aimerAngle = currUnit.prevAimAngle;
    aimX = scr33_GetAimX(currUnit, aimerAngle);
    aimY = scr33_GetAimY(currUnit, aimerAngle);
    pressTimer = 0;
    shotMode = currUnit.shotSequence[shotStep];
    ballInfo = array_create(0);
    var _index = 0;
    
    with (o33___Ball)
    {
        other.ballInfo[_index][0] = id;
        other.ballInfo[_index][1] = pX;
        other.ballInfo[_index][2] = pY;
        other.ballInfo[_index][3] = radius;
        other.ballInfo[_index][4] = ghost;
        _index++;
    }
    
    ballInfoMax = _index;
    
    if (shotMode == UnknownEnum.Value_2 && crystals[player] < currUnit.projCost)
    {
        if (!noCrystalMsgFlag[player])
        {
            msgTimer = NO_CRYSTALS_MESSAGE_TIME;
            msgContent = scrStringExt("no_crystals", "*", 40, 4);
        }
        
        noCrystalMsgFlag[player] = true;
        futureSubState = SUB_SHOT_END;
        exit;
    }
    
    if (upgrades[player][UP_AIMING] && !aiTurn)
    {
        if (shotMode == UnknownEnum.Value_1)
            maxPow = currUnit.meleePow;
        
        if (shotMode == UnknownEnum.Value_2)
            maxPow = currUnit.rangePow;
        
        if (currUnit.stunned)
            maxPow = STUN_POW;
        
        var maxSpeed = maxPow * GC_SPEED_PER_POW;
        
        with (o33_Ray)
            instance_destroy();
        
        var r = scr33_PredictShot(currUnit, aimerAngle, maxSpeed, shotMode, 2, ray_bounce_list, wallStack);
        
        with (r)
            visible = true;
    }
    
    if (aiTurn)
        event_user(15);
    
    futureSubState = SUB_AIM;
}

if (subState == SUB_AIM || subState == SUB_CHARGE)
{
    if (aiTurn)
        event_user(15);
    
    if (!scout)
    {
        blocking = -4;
        
        if (shotMode == UnknownEnum.Value_2)
        {
            with (o33_TestProjectile)
                other.blocking = scr33_BallCollision(other.aimX, other.aimY);
        }
        
        var targetAngle = aimerAngle;
        
        if (holdRight && holdUp)
            targetAngle = 45;
        else if (holdLeft && holdUp)
            targetAngle = 135;
        else if (holdLeft && holdDown)
            targetAngle = 225;
        else if (holdRight && holdDown)
            targetAngle = 315;
        else if (holdRight)
            targetAngle = 0;
        else if (holdUp)
            targetAngle = 90;
        else if (holdLeft)
            targetAngle = 180;
        else if (holdDown)
            targetAngle = 270;
        
        var angleDiff = angle_difference(aimerAngle, targetAngle);
        
        if (targetAngle != aimerAngle)
            pressTimer++;
        else
            pressTimer = 0;
        
        if (pressTimer >= 8)
        {
            if (abs(angleDiff) < 15)
                aimerSpeed = 0.5;
            else if (abs(angleDiff) < 30)
                aimerSpeed = 1;
            else if (abs(angleDiff) < 90)
                aimerSpeed = 2;
            else
                aimerSpeed = 4;
        }
        else if (pressTimer > 0)
        {
            aimerSpeed = 0.5;
        }
        else
        {
            aimerSpeed = 0;
        }
        
        if (abs(angleDiff) < aimerSpeed)
            aimerAngle = targetAngle;
        else if (angleDiff < 0)
            aimerAngle += aimerSpeed;
        else if (angleDiff > 0)
            aimerAngle -= aimerSpeed;
        
        if (aimerAngle >= 360)
            aimerAngle -= 360;
        else if (aimerAngle < 0)
            aimerAngle += 360;
        
        if (instance_exists(currUnit))
        {
            aimX = scr33_GetAimX(currUnit, aimerAngle);
            aimY = scr33_GetAimY(currUnit, aimerAngle);
        }
        
        if (upgrades[player][UP_AIMING] && !instance_exists(blocking))
        {
            if (subState == SUB_AIM)
            {
                if (holdUp || holdDown || holdRight || holdLeft)
                {
                    if (shotMode == UnknownEnum.Value_1)
                        maxPow = currUnit.meleePow;
                    else if (shotMode == UnknownEnum.Value_2)
                        maxPow = currUnit.rangePow;
                    
                    if (currUnit.stunned)
                        maxPow = STUN_POW;
                    
                    var maxSpeed = maxPow * GC_SPEED_PER_POW;
                    
                    with (o33_Ray)
                        instance_destroy();
                    
                    var r = scr33_PredictShot(currUnit, aimerAngle, maxSpeed, shotMode, 2, ray_bounce_list, wallStack);
                    
                    with (r)
                        visible = true;
                }
            }
        }
        
        if (upgrades[player][UP_AIMING] && instance_exists(blocking) && !aiTurn && subState == SUB_AIM)
        {
            with (o33_Ray)
                instance_destroy();
        }
    }
}

if (subState == SUB_AIM)
{
    if (fire2pressed && !instance_exists(blocking))
    {
        with (o33_Ray)
            instance_destroy();
        
        futureSubState = SUB_CHARGE_START;
    }
    else if (fire2pressed && instance_exists(blocking))
    {
        scrSfx(soundNope, 50);
    }
}

if (subState == SUB_CHARGE_START)
{
    with (currUnit)
        showStun = false;
    
    with (currUnit)
        showHP = false;
    
    pow = 0;
    timeoutTimer = 0;
    
    if (shotMode == UnknownEnum.Value_1)
        maxPow = currUnit.meleePow;
    
    if (shotMode == UnknownEnum.Value_2)
        maxPow = currUnit.rangePow;
    
    if (currUnit.stunned)
        maxPow = STUN_POW;
    
    powBallX = false;
    powBallY = false;
    powBallCharge = false;
    
    for (var i = 0; i < maxPow; i++)
    {
        var ballNum = floor(i / 3);
        var ballDist = currUnit.radius + (ballNum * 12);
        powBallX[ballNum] = currUnit.pX + (dcos(aimerAngle) * ballDist);
        powBallY[ballNum] = currUnit.pY + (-dsin(aimerAngle) * ballDist);
        
        if (i < pow)
            powBallCharge[ballNum] = true;
        else
            powBallCharge[ballNum] = false;
    }
    
    futureSubState = SUB_CHARGE;
}

if (subState == SUB_CHARGE)
{
    if (fire2)
    {
        stateTimer++;
        
        if (stateTimer >= GC_CHARGE_TIME)
        {
            pow++;
            stateTimer = 0;
            
            if (pow > maxPow)
                pow = maxPow;
        }
        
        powBallX = false;
        powBallY = false;
        powBallCharge = false;
        var ballNum = 0;
        
        for (var i = 0; i < maxPow; i++)
        {
            if ((i % 3) == 0)
            {
                var ballDist = currUnit.radius + (ballNum * 12);
                powBallX[ballNum] = currUnit.pX + (dcos(aimerAngle) * ballDist);
                powBallY[ballNum] = currUnit.pY + (-dsin(aimerAngle) * ballDist);
                
                if ((pow - i) >= 3)
                    powBallCharge[ballNum] = 3;
                else if ((pow - i) >= 0 && (pow - i) < 3)
                    powBallCharge[ballNum] = pow % 3;
                else
                    powBallCharge[ballNum] = false;
                
                ballNum++;
            }
        }
        
        if (holdUp || holdLeft || holdRight || holdDown || fire1)
            timeoutTimer = 0;
        else if (pow == maxPow)
            timeoutTimer++;
        
        if (timeoutTimer >= TIMEOUT_LENGTH)
        {
            currUnit.prevAimAngle = aimerAngle;
            futureSubState = SUB_AIM_START;
            exit;
        }
    }
    
    if (fire2released && !instance_exists(blocking))
    {
        if (pow >= 2)
        {
            var maxSpeed = maxPow * GC_SPEED_PER_POW;
            shotSpeed = GC_MIN_SPEED + ((maxSpeed - GC_MIN_SPEED) * (pow / maxPow));
            
            if (shotMode == UnknownEnum.Value_1)
            {
                scrSfx(soundDiskShoot, 50);
                currUnit.vX = dcos(aimerAngle) * shotSpeed;
                currUnit.vY = -dsin(aimerAngle) * shotSpeed;
                unitsInAction[0] = currUnit;
            }
            
            if (shotMode == UnknownEnum.Value_2)
            {
                var _projType = currUnit.projType;
                
                with (o33_Game)
                    scrSfx(soundProjectile[_projType], 50);
                
                crystals[player] -= currUnit.projCost;
                projectile = scr33_CreateProjectile(currUnit, _projType, player, aimX, aimY);
                
                if (instance_exists(projectile))
                {
                    projectile.vX = dcos(aimerAngle) * shotSpeed;
                    projectile.vY = -dsin(aimerAngle) * shotSpeed;
                }
                
                unitsInAction[0] = projectile;
            }
            
            camFollowTimer = 0;
            
            with (o33___Ball)
                hasBounced = false;
            
            with (o33__Unit)
                showStun = false;
            
            with (o33__Unit)
                showHP = false;
            
            currUnit.prevAimAngle = aimerAngle;
            futureSubState = SUB_ACTION;
        }
        else
        {
            if (shotMode == UnknownEnum.Value_1)
                futureSubState = SUB_AIM;
            
            if (shotMode == UnknownEnum.Value_2)
            {
                msgTimer = CANCEL_MESSAGE_TIME;
                msgContent = scrStringExt("cancel_shot", "*", 40, 4);
                futureSubState = SUB_SHOT_END;
            }
        }
    }
    else if (fire2released && instance_exists(blocking))
    {
        scrSfx(soundNope, 50);
        futureSubState = SUB_AIM;
    }
}

if (subState == SUB_ACTION)
{
    var inMotion = false;
    
    with (o33___Ball)
    {
        if (vX != 0 || vY != 0)
            inMotion = true;
    }
    
    var explosions;
    
    if (instance_number(o33_Explosion) > 0)
        explosions = true;
    else
        explosions = false;
    
    var deathAnim = false;
    
    with (o33__Unit)
    {
        if (dead && deadTimer < 100)
            deathAnim = true;
        
        if (drowned && drownTimer < 100)
            deathAnim = true;
        
        if (hurtTimer)
            deathAnim = true;
    }
    
    if (!inMotion && !explosions && !deathAnim)
        futureSubState = SUB_ACTION_END;
}

if (subState == SUB_ACTION_END)
{
    unitsInAction = false;
    scr33_ClearDeadUnits();
    
    if (scr33_BattleVictoryCheck())
    {
        futureState = STATE_MATCH_OVER;
        exit;
    }
    
    futureSubState = SUB_SHOT_END;
}

if (subState == SUB_SHOT_END)
{
    stateTimer++;
    
    if (stateTimer >= END_SHOT_TIME)
    {
        with (o33__Unit)
            hurtTotal = 0;
        
        goldTotal = 0;
        goldTimer = 0;
        crystalTotal = 0;
        crystalTimer = 0;
        
        if (!instance_exists(currUnit))
        {
            futureSubState = SUB_TURN_END;
            exit;
        }
        
        shotStep++;
        
        if (currUnit.stunned)
        {
            currUnit.stunned = false;
            shotStep = array_length(currUnit.shotSequence);
        }
        
        if (shotStep >= array_length(currUnit.shotSequence))
        {
            futureSubState = SUB_TURN_END;
            exit;
        }
        
        shotMode = currUnit.shotSequence[shotStep];
        futureSubState = SUB_AIM_START;
    }
}

if (subState == SUB_TURN_END)
{
    if (stateTimer == 0)
    {
        stateTimer = 2;
        
        if (fogMargin > 0 && instance_exists(currUnit))
        {
            if (currUnit.vX == 0 && currUnit.vY == 0 && !point_in_rectangle(currUnit.pX, currUnit.pY, fogMargin, fogMargin, room_width - fogMargin - 1, room_height - fogMargin - 1))
            {
                scrSfx(soundDiskDieFog, 65, false, false);
                currUnit.fogged = true;
                stateTimer = 1;
            }
        }
    }
    
    if (stateTimer == 1)
    {
        var fogDeathInProgress = false;
        
        with (currUnit)
        {
            if (fogged && fogTimer < 100)
                fogDeathInProgress = true;
        }
        
        if (!fogDeathInProgress)
        {
            stateTimer = 2;
            scr33_ClearDeadUnits();
            
            if (scr33_BattleVictoryCheck())
            {
                futureState = STATE_MATCH_OVER;
                exit;
            }
        }
    }
    
    if (stateTimer >= 2)
    {
        stateTimer++;
        
        if (stateTimer >= END_TURN_TIME && !msgTimer)
        {
            turnCount++;
            
            if (turnCount == fogTurnStart)
            {
                fogMargin = FOG_MARGIN_START;
                
                if (!lvlLateFogWarning)
                {
                    msgTimer = FOG_MESSAGE_TIME;
                    msgContent = scrStringExt("fog_appears", "*", 40, 2);
                }
            }
            
            if (lvlLateFogWarning && turnCount == (fogTurnStart + 8))
            {
                msgTimer = FOG_MESSAGE_TIME;
                msgContent = scrStringExt("fog_appears", "*", 40, 2);
            }
            
            if (turnCount > fogTurnStart && ((turnCount - fogTurnStart) % FOG_TURN_DELTA) == 0)
            {
                fogMargin += FOG_MARGIN_DELTA;
                
                if (fogMargin > ((room_height - 128) / 2))
                    fogMargin = (room_height - 128) / 2;
            }
            
            if (!damageThisTurn)
                turnsWithoutDamage++;
            else
                turnsWithoutDamage = 0;
            
            if (turnsWithoutDamage >= TURNS_UNTIL_STALEMATE)
            {
                winner = -1;
                futureState = STATE_MATCH_OVER;
                exit;
            }
            
            var currIndex = ds_list_find_index(battleList[player], currUnit);
            
            if (instance_exists(currUnit))
            {
                ds_list_delete(battleList[player], currIndex);
                ds_list_add(battleList[player], currUnit);
            }
            else
            {
                ds_list_delete(battleList[player], currIndex);
            }
            
            if (player == 1)
                player = 2;
            else
                player = 1;
            
            var currLeadership = leadership[player];
            
            if (mode == MODE_WAR && inCastle == player)
                currLeadership++;
            
            var maxUnit = min(currLeadership - 1, ds_list_size(battleList[player]) - 1);
            uIndex[player] = scrIRandomRange(0, maxUnit);
            futureSubState = SUB_TURN_START;
        }
    }
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_2
}
