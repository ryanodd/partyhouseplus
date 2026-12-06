if (frozen)
    exit;

if (mode == CHASE && !fireTimer && !punching && active)
{
    inCrouch = false;
    aimDirection = AIM_STRAIGHT;
}

if (mode == STOP)
{
    if (!onGround)
    {
        mode = PATROL;
        inCrouch = false;
    }
}

if (disableMovement)
    exit;

if (hp <= 0)
    exit;

aiTimer++;

if (throwDelay)
    throwDelay--;

if (mode == CHASE)
{
    var pickup = collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom + 4, o13__Pickup, 0, 0);
    
    if (verify(pickup) && scr13_HandsFree())
    {
        if (pickup.objHasMoney == 0)
        {
            holdDown = true;
            fire1pressed = true;
        }
    }
}

if (objIndex != -4 && mode == CHASE)
{
    oldAutoFireRange = AUTO_FIRE_RANGE;
    AUTO_FIRE_RANGE = AUTO_THROW_RANGE;
    
    if (objWeakThrow)
        AUTO_FIRE_RANGE = AUTO_THROW_RANGE_WEAK;
    else if (objVolatile)
        AUTO_FIRE_RANGE = AUTO_THROW_RANGE_DYNAMITE;
    
    var target = scr13_AutoFireCheck(xF, yF, angleF, team);
    
    if (!verify(target))
        target = scr13_AutoFireCheck(xF, ORIGIN_CROUCH_Y, angleF, team);
    
    AUTO_FIRE_RANGE = oldAutoFireRange;
    
    if (verify(target))
    {
        if (objWeakThrow || (objVolatile && point_distance(x, y, target.x, target.y) >= AUTO_THROW_RANGE_MIN_DYNAMITE) || (!objWeakThrow && !objVolatile && point_distance(x, y, target.x, target.y) >= AUTO_THROW_RANGE_MIN))
        {
            with (o13_Game)
                scrSfx(soundObjectThrow, 30);
            
            if (objVolatile)
                holdUp = true;
            
            if (!onGround)
                holdDown = true;
            
            scr13_ThrowObject();
            throwDelay = 80;
            deltaX = 0;
            scr13_FreezeFrame(8, -4, false);
            scr13_CameraGotoAction(x, y);
            scr13_SpottedPlayer(false, target);
        }
    }
}

if (scr13_ReadyToShoot())
{
    scr13_SetGunOrigin();
    var target = scr13_AutoFireCheck(xF, yF, angleF, team);
    
    if (onGround && sawPlayer && !verify(target))
    {
        if (faceDirection == RIGHT)
            target = scr13_AutoFireCheck(ORIGIN_UP_RIGHT_X, ORIGIN_UP_RIGHT_Y, ORIGIN_UP_RIGHT_ANG, team);
        
        if (faceDirection == LEFT)
            target = scr13_AutoFireCheck(ORIGIN_UP_LEFT_X, ORIGIN_UP_LEFT_Y, ORIGIN_UP_LEFT_ANG, team);
        
        if (verify(target))
        {
            aimDirection = AIM_ANGLE_UP;
            deltaX = 0;
            scr13_SetGunOrigin();
        }
    }
    
    if (onGround && mode == CHASE && !verify(target))
    {
        inCrouch = true;
        scr13_SetAimAngle();
        scr13_SetGunOrigin();
        target = scr13_AutoFireCheck(xF, yF, angleF, team);
        
        if (!verify(target))
        {
            inCrouch = false;
            scr13_SetAimAngle();
            scr13_SetGunOrigin();
        }
        else
        {
            deltaX = 0;
        }
    }
    
    if (verify(target))
    {
        with (o13_Game)
        {
            if (stateBGM < 10)
            {
                muteBGM();
                stateBGM = 11;
            }
        }
        
        scr13_Fire(x + xF, y + yF, angleF, 8, powerUps[PU_EXPLODE], 2, true);
        scr13_CameraGotoAction(x, y);
        
        if (target.type == OBJ_CHARACTER)
            scr13_SpottedPlayer(false, target);
        else
            scr13_BecomeAlert(false, target.x, target.y);
    }
}

if (scr13_HandsFree() && !invincibleTimer && !alreadyPunched)
{
    var punchTarget = scr13_PunchCheck(o13__Character);
    
    if (onGround && mode == CHASE && !verify(punchTarget))
    {
        inCrouch = true;
        punchTarget = scr13_PunchCheck(o13__Character);
        
        if (verify(punchTarget))
        {
            if (!punchTarget.touchCeiling || sawPlayer == SIGHT_MEMORY)
            {
                inCrouch = true;
            }
            else
            {
                punchTarget = -4;
                inCrouch = false;
            }
        }
        else
        {
            punchTarget = -4;
            inCrouch = false;
        }
    }
    
    if (verify(punchTarget))
    {
        if (punchTarget.team != team && (!punchTarget.hiddenInObj || inRoll || sawPlayer))
        {
            var punchBack = false;
            
            with (punchTarget)
            {
                if (onWatch && scr13_HandsFree())
                {
                    if (verify(scr13_PunchCheck(other.id)))
                        punchBack = true;
                }
            }
            
            if (!punchBack)
            {
                with (o13_Game)
                    scrSfx(soundCharacterPunch, 25);
                
                punching = true;
                animationTimer = 0;
                scr13_FreezeFrame(PUNCH_TIME, id, true);
                scr13_CameraGotoAction(x, y);
                alreadyPunched = true;
                scr13_SpottedPlayer(false, punchTarget);
            }
        }
    }
}

if (mode == PATROL && ladderClimber && !fireTimer)
{
    inCrouch = false;
    
    if (!onLadder)
    {
        ladderOffTime++;
        
        if (objIndex == -4 && !punching && !inCrouch)
        {
            var ladderBelow = instance_position(x, bboxBottom() + 1 + ADDITIONAL_HEIGHT, oJPlat_Ladder);
            var ladderAbove = instance_position(x, (bboxBottom() - 1) + ADDITIONAL_HEIGHT, oJPlat_Ladder);
            var forceRight = instance_position(x, bboxBottom() + ADDITIONAL_HEIGHT, o13_ForceRight);
            var forceLeft = instance_position(x, bboxBottom() + ADDITIONAL_HEIGHT, o13_ForceLeft);
            
            if (verify(ladderBelow) && ladderYDir != -1)
            {
                pressDown = true;
                holdDown = true;
                ladderYDir = 1;
                ladderOffTime = 0;
            }
            else if (verify(ladderAbove) && ladderYDir != 1 && !touchCeiling)
            {
                pressUp = true;
                holdUp = true;
                ladderYDir = -1;
                ladderOffTime = 0;
            }
            else if (!verify(ladderBelow) && !verify(ladderAbove))
            {
                if (ladderOffTime >= 120)
                    ladderYDir = 0;
                
                if (verify(forceRight))
                    faceDirection = RIGHT;
                
                if (verify(forceLeft))
                    faceDirection = LEFT;
            }
        }
    }
    else
    {
        if (ladderYDir == -1 && collision_rectangle(bbox_left, bbox_top - 1, bbox_right, bbox_top + 2, o13__Pickup, 0, 1))
            ladderYDir = 1;
        
        if (ladderYDir == 1 && collision_rectangle(bbox_left, bbox_bottom - 2, bbox_right, bbox_bottom + 1 + 1, o13__Pickup, 0, 1))
            ladderYDir = -1;
        
        if (ladderYDir == 1)
            holdDown = true;
        
        if (ladderYDir == -1)
            holdUp = true;
    }
}

if (mode == CHASE && !fireTimer && !punching && !throwDelay)
{
    if (sawPlayer)
    {
        if (verify(sawPlayerID))
        {
            chaseTargetX = sawPlayerID.x;
            chaseTargetY = sawPlayerID.y;
        }
    }
    
    if (!onLadder && chaseX && onGround)
    {
        if (chaseTargetX < x)
            faceDirection = LEFT;
        else
            faceDirection = RIGHT;
        
        chaseX = false;
    }
    else if (onLadder && chaseY && abs(chaseTargetX - x) <= 24)
    {
        if (chaseTargetY < y)
            ladderYDir = -1;
        else
            ladderYDir = 1;
        
        chaseY = false;
    }
    
    deltaX += (MOVE_ACCELERATION * faceDirection);
    
    if (deltaX >= MOVE_SPEED_COMPUTER_CHASE)
        deltaX = MOVE_SPEED_COMPUTER_CHASE;
    
    if (deltaX <= -MOVE_SPEED_COMPUTER_CHASE)
        deltaX = -MOVE_SPEED_COMPUTER_CHASE;
    
    if (!onGround && !jumping)
    {
        if (faceDirection == RIGHT && !ver(collision_rectangle(bbox_right, bbox_bottom, bbox_right + 8, bbox_bottom + 64, oJPlat____Floor, false, true)))
            deltaX = 0;
        
        if (faceDirection == LEFT && !ver(collision_rectangle(bbox_left - 8, bbox_bottom, bbox_left, bbox_bottom + 64, oJPlat____Floor, false, true)))
            deltaX = 0;
    }
    
    if (sawPlayer && onGround && prevY != y)
        chaseX = true;
    
    if (onGround)
        prevY = y;
    
    directionChanged--;
    
    if (!directionChanged && onGround && !sawPlayer)
    {
        var rightFT = collision_rectangle(bbox_right, bbox_top - 16, bbox_right + 4, bbox_bottom, o13_ForceTurnaround, 0, 1);
        
        if (!verify(rightFT))
            rightFT = instance_place(x, y, o13_ForceLeft);
        
        if (verify(rightFT))
        {
            faceDirection = LEFT;
            directionChanged = 5;
            chaseX = false;
            
            with (rightFT)
                instance_destroy();
        }
        
        var leftFT = collision_rectangle(bbox_left - 4, bbox_top - 16, bbox_left, bbox_bottom, o13_ForceTurnaround, 0, 1);
        
        if (!verify(leftFT))
            leftFT = instance_place(x, y, o13_ForceRight);
        
        if (verify(leftFT))
        {
            faceDirection = RIGHT;
            directionChanged = 5;
            chaseX = false;
            
            with (leftFT)
                instance_destroy();
        }
    }
    
    if (!directionChanged && onGround)
    {
        if (touchRight && faceDirection == RIGHT)
        {
            if ((!ver(collision_rectangle(bbox_right - 15, y - 56, bbox_right + 16, y - 25, oJPlat___Wall, 0, 1)) || !ver(collision_rectangle(bbox_right - 15, y - 40, bbox_right + 16, y - 9, oJPlat___Wall, 0, 1))) && !touchCeiling && object_index != o13_Sheriff)
            {
                fire2pressed = true;
            }
            else if (sawPlayer && scr13_HandsFree() && chaseTargetX > x && (ver(collision_rectangle(bbox_right + 1, y - 24, bbox_right + 16, y + 7, o13__Destructible, 0, 1)) || ver(collision_rectangle(bbox_right + 1, y - 24, bbox_right + 16, y + 7, o13__Pickup, 0, 1))))
            {
                fire1pressed = true;
            }
            else
            {
                faceDirection = LEFT;
                directionChanged = 5;
                chaseX = false;
            }
        }
        else if (touchLeft && faceDirection == LEFT)
        {
            if ((!ver(collision_rectangle(bbox_left - 16, y - 56, bbox_left - 1, y - 25, oJPlat___Wall, 0, 1)) || !ver(collision_rectangle(bbox_left - 16, y - 40, bbox_left - 1, y - 9, oJPlat___Wall, 0, 1))) && !touchCeiling && object_index != o13_Sheriff)
            {
                fire2pressed = true;
            }
            else if (sawPlayer && scr13_HandsFree() && chaseTargetX < x && (ver(collision_rectangle(bbox_left - 16, y - 24, bbox_left - 1, y + 7, o13__Destructible, 0, 1)) || ver(collision_rectangle(bbox_left - 16, y - 24, bbox_left - 1, y + 7, o13__Pickup, 0, 1))))
            {
                fire1pressed = true;
            }
            else
            {
                faceDirection = RIGHT;
                directionChanged = 5;
                chaseX = false;
            }
        }
    }
    
    if (onGround && !directionChanged)
    {
        if (faceDirection == LEFT)
        {
            if (!ver(collision_rectangle(bbox_left, bbox_bottom, bbox_left + 3, bbox_bottom + 1, oJPlat____Floor, false, true)))
            {
                if (abs(chaseTargetY - y) <= 8 && onGround && chaseTargetX < x)
                {
                    fire2pressed = true;
                }
                else if (!ver(collision_rectangle(bbox_left - 8, bbox_bottom, bbox_left + 3, bbox_bottom + 240, oJPlat____Floor, false, true)))
                {
                    faceDirection = RIGHT;
                    directionChanged = 5;
                    chaseX = false;
                }
                else
                {
                }
            }
        }
        else if (faceDirection == RIGHT)
        {
            if (!ver(collision_rectangle(bbox_right - 3, bbox_bottom, bbox_right, bbox_bottom + 1, oJPlat____Floor, false, true)))
            {
                if (abs(chaseTargetY - y) <= 8 && onGround && chaseTargetX > x)
                {
                    fire2pressed = true;
                }
                else if (!ver(collision_rectangle(bbox_right - 3, bbox_bottom, bbox_right + 8, bbox_bottom + 240, oJPlat____Floor, false, true)))
                {
                    faceDirection = LEFT;
                    directionChanged = 5;
                    chaseX = false;
                }
                else
                {
                }
            }
        }
    }
    
    if (ladderClimber)
    {
        if (!onLadder)
        {
            ladderOffTime++;
            
            if (objIndex == -4 && !punching && !inCrouch)
            {
                var ladderBelow = instance_position(x, bbox_bottom + 1 + ADDITIONAL_HEIGHT, oJPlat_Ladder);
                var ladderAbove = instance_position(x, (bbox_bottom - 1) + ADDITIONAL_HEIGHT, oJPlat_Ladder);
                
                if (verify(ladderBelow) && ladderYDir != -1 && chaseTargetY > y)
                {
                    pressDown = true;
                    holdDown = true;
                    ladderYDir = 1;
                    ladderOffTime = 0;
                }
                else if (verify(ladderAbove) && ladderYDir != 1 && chaseTargetY < y && !touchCeiling)
                {
                    pressUp = true;
                    holdUp = true;
                    ladderYDir = -1;
                    ladderOffTime = 0;
                }
                else if (!verify(ladderAbove) && !verify(ladderBelow) && ladderOffTime >= 120 && ladderYDir != 0)
                {
                    ladderYDir = 0;
                }
            }
        }
        else
        {
            if (ladderYDir == -1 && collision_rectangle(bbox_left, bbox_top - 1, bbox_right, bbox_top + 2, o13__Pickup, 0, 1))
                ladderYDir = 1;
            
            if (ladderYDir == 1 && collision_rectangle(bbox_left, bbox_bottom - 2, bbox_right, bbox_bottom + 1 + 1, o13__Pickup, 0, 1))
                ladderYDir = -1;
            
            chaseX = true;
            
            if (ladderYDir == 1)
                holdDown = true;
            
            if (ladderYDir == -1)
                holdUp = true;
        }
    }
    
    if (abs(chaseTargetX - x) <= 8 && abs(chaseTargetY - y) <= 16 && !collision_rectangle(x - 12, y - 12, x + 12, y + 12, o13_Robber, 0, 1) && !punching && !fireTimer && !onLadder && !sawPlayer && onGround)
    {
        mode = PATROL;
        sawPlayer = false;
        chaseTargetX = -1;
        chasetargetY = -1;
        chaseX = false;
        chaseTime = 0;
    }
}

if (mode == CHASE && (punching || fireTimer))
{
    if (inCrouch)
        holdDown = true;
}

if (mode == STOP)
{
    if (inCrouch)
        holdDown = true;
    
    if (aimDirection == AIM_ANGLE_UP)
        holdUp = true;
    
    if (aimDirection == AIM_ANGLE_DOWN)
        holdDown = true;
}
