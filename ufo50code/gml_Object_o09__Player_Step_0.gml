if (!instance_exists(oGame))
    exit;

if (!instance_exists(o09__Game))
    exit;

if (oGame.fadeOut || oGame.fadeIn)
{
    zeroSpeed();
    exit;
}

if (!visible)
{
    if (o09__Game.numPlayers == 2 && !instance_exists(o09_PlayerEnter) && !instance_exists(o09_PlayerAbduct))
    {
        if (player == 0 && o09__Game.p1_hp == 0 && o09__Game.p2_hp > 0)
        {
            scrGetInput(player);
            moveSpeed = walkSpeed;
            
            if (holdUp)
            {
                vspd = -moveSpeed;
                dashCount = 0;
            }
            else if (holdDown)
            {
                vspd = moveSpeed;
                dashCount = 0;
            }
            else
            {
                vspd = 0;
            }
            
            if (holdLeft)
            {
                hspd = -moveSpeed;
                faceLeft = true;
            }
            else if (holdRight)
            {
                hspd = moveSpeed;
                faceLeft = false;
            }
            else
            {
                hspd = 0;
            }
            
            if (hspd != 0 && vspd != 0)
                event_user(3);
            
            if (!instance_exists(ghost))
                exit;
            
            if (fire2pressed && ghost.waitTimer == 0)
            {
                if (o09__Game.p2_hp > o09__Game.playerReviveThreshHP && o09__Game.sector != 15)
                {
                    with (o09__Game)
                        scrSfx(soundPlayerActivate[p1_type], 70);
                    
                    o09__Game.p2_hp = ceil(o09__Game.p2_hp / 2);
                    
                    with (o09__Player)
                    {
                        hp = o09__Game.p2_hp;
                        
                        if (player == 0)
                        {
                            visible = true;
                            blinkToggle = false;
                            alarm[11] = -1;
                            event_user(EVENT_SUPERJOY);
                        }
                    }
                    
                    with (ghost)
                        instance_destroy();
                    
                    ghost = -4;
                }
            }
        }
        else if (player == 1 && o09__Game.p1_hp > 0 && o09__Game.p2_hp == 0)
        {
            scrGetInput(player);
            moveSpeed = walkSpeed;
            
            if (holdUp)
            {
                vspd = -moveSpeed;
                dashCount = 0;
            }
            else if (holdDown)
            {
                vspd = moveSpeed;
                dashCount = 0;
            }
            else
            {
                vspd = 0;
            }
            
            if (holdLeft)
            {
                hspd = -moveSpeed;
                faceLeft = true;
            }
            else if (holdRight)
            {
                hspd = moveSpeed;
                faceLeft = false;
            }
            else
            {
                hspd = 0;
            }
            
            if (hspd != 0 && vspd != 0)
                event_user(EVENT_DIAGONAL_MOVEMENT);
            
            if (!instance_exists(ghost))
                exit;
            
            if (fire2pressed && ghost.waitTimer == 0)
            {
                if (o09__Game.p1_hp > o09__Game.playerReviveThreshHP && o09__Game.sector != 15)
                {
                    with (o09__Game)
                        scrSfx(soundPlayerActivate[p2_type], 70);
                    
                    o09__Game.p1_hp = ceil(o09__Game.p1_hp / 2);
                    
                    with (o09__Player)
                    {
                        hp = o09__Game.p1_hp;
                        
                        if (player == 1)
                        {
                            visible = true;
                            blinkToggle = false;
                            alarm[11] = -1;
                            event_user(EVENT_SUPERJOY);
                        }
                    }
                    
                    with (ghost)
                        instance_destroy();
                    
                    ghost = -4;
                }
            }
        }
        
        event_user(EVENT_WALL_COLLISIONS);
        var _min = max(camera_get_view_x(view_get_camera(0)), o09__Game.areaX);
        var _max = o09__Game.areaX + o09__Game.areaWidth;
        x = clamp(x, _min, _max);
    }
    
    exit;
}

if (grabbing && z == 0)
{
    if (grabCount > 0)
        grabCount -= 1;
    else
        event_user(0);
}

if (jumpAgainCount > 0)
    jumpAgainCount -= 1;

if (animState == UnknownEnum.Value_24)
{
    z = 0;
    zeroSpeed();
    exit;
}

if (animState == UnknownEnum.Value_20)
{
    if (animStart == 61)
        hspd = approach(hspd, 0, 0.5);
    else
        hspd = approach(hspd, 0, 0.1);
    
    event_user(EVENT_WALL_COLLISIONS);
    exit;
}

if (animState == UnknownEnum.Value_21)
{
    if (spinCount > 0)
    {
        spinCount -= 1;
    }
    else
    {
        scr09_SetAnim(UnknownEnum.Value_9, 19, 19, -1);
        floorCount = 10;
        superJoyEnabled = false;
    }
    
    exit;
}

if (animState == UnknownEnum.Value_17)
{
    if (floorCount > 0)
        floorCount -= 1;
    else
        scr09_SetAnim(UnknownEnum.Value_0, 0, 0, -1);
    
    event_user(EVENT_WALL_COLLISIONS);
    event_user(EVENT_BOUNDARY_CLAMP);
    exit;
}

if (deathDrop && hp > 0)
{
    if (zVel > -6)
        zVel -= grav;
    
    z += zVel;
    
    if (z < -128)
    {
        hp = 0;
        zeroSpeed();
        z = 0;
        visible = false;
        deathDrop = false;
        
        if (o09__Game.numPlayers == 2)
        {
            obj = instance_create(x, y, o09__pGhost);
            obj.player = self;
            
            if (sprite_index == s09_pAmy)
                obj.sprite_index = s09_pAmyGhost;
            else if (sprite_index == s09_pCat)
                obj.sprite_index = s09_pCatGhost;
            else if (sprite_index == s09_pJay)
                obj.sprite_index = s09_pJayGhost;
            else if (sprite_index == s09_pVictor)
                obj.sprite_index = s09_pVictorGhost;
            
            ghost = obj;
        }
    }
    
    event_user(EVENT_WALL_COLLISIONS);
    exit;
}

if (animState != UnknownEnum.Value_13 && stunCount > 0)
{
    scr09_SetAnim(UnknownEnum.Value_14, 29, 29, -1);
    stunCount -= 1;
    
    if (stunCount == 0)
    {
        scr09_SetAnim(UnknownEnum.Value_0, 0, 0, -1);
    }
    else
    {
        scrGetInput(player);
        
        if (fire1pressed)
            fire1pressedTimer = firePressedTimerMax;
        
        if (fire2pressed)
            fire2pressedTimer = firePressedTimerMax;
        
        exit;
    }
}

if (animState != UnknownEnum.Value_13 && animState != UnknownEnum.Value_14)
{
    if (fallCount > 0)
        fallCount -= 1;
}

if (animState == UnknownEnum.Value_13 || animState == UnknownEnum.Value_14)
{
    scrGetInput(player);
    
    if (fire1pressed)
        fire1pressedTimer = firePressedTimerMax;
    
    if (fire2pressed)
        fire2pressedTimer = firePressedTimerMax;
    
    if (fire1pressedTimer > 0 && fire2pressedTimer > 0 && hp > 4 && z < 16 && zVel >= 0 && !grabbing)
    {
        with (o09__Game)
            scrSfx(soundSpinAttack, 70);
        
        superJoyEnabled = true;
        fire1pressedTimer = 0;
        fire2pressedTimer = 0;
        event_user(EVENT_SUPERJOY);
        event_user(EVENT_DROP_EVERYTHING);
    }
    
    exit;
}

if (animState == UnknownEnum.Value_11 && animStart == 11)
{
    zeroSpeed();
    exit;
}

if (z == 0 && o09__Game.stageEnd && animState != UnknownEnum.Value_24 && animState != UnknownEnum.Value_21)
{
    scr09_SetAnim(UnknownEnum.Value_24, 70, 71, 30);
    hspd = 0;
    vspd = 0;
    event_user(6);
    exit;
}

scrGetInput(player);

if (fire1pressedTimer > 0)
    fire1pressedTimer -= 1;

if (fire2pressedTimer > 0)
    fire2pressedTimer -= 1;

if (fire1pressed)
    fire1pressedTimer = firePressedTimerMax;

if (fire2pressed)
    fire2pressedTimer = firePressedTimerMax;

if (fire1pressedTimer > 0 && fire2pressedTimer > 0)
{
    if (hp > 4 && z < 16 && zVel >= 0 && !grabbing && animState != UnknownEnum.Value_12 && animState != UnknownEnum.Value_15 && animState != UnknownEnum.Value_16 && animState != UnknownEnum.Value_4 && animState != UnknownEnum.Value_5 && animState != UnknownEnum.Value_6 && animState != UnknownEnum.Value_10)
    {
        with (o09__Game)
            scrSfx(soundSpinAttack, 70);
        
        superJoyEnabled = true;
        fire1pressedTimer = 0;
        fire2pressedTimer = 0;
        event_user(EVENT_SUPERJOY);
        event_user(EVENT_DROP_EVERYTHING);
    }
}

if (chargeCount > -1)
{
    if (fire1 && chargeCount < 360)
    {
        if (chargeCount < ((chargeCountMax - (myRecov * 20)) + 1))
            chargeCount += 1;
        
        if (chargeCount == (chargeCountMax - (myRecov * 20)))
        {
            with (o09__Game)
                scrSfx(soundChargeReady, 50);
            
            alarm[2] = 1;
        }
    }
    else
    {
        if (chargeCount >= (chargePunchThresh - (myRecov * 20)))
        {
            with (o09__Game)
                scrSfx(soundChargedPunch, 65);
            
            scr09_SetAnim(UnknownEnum.Value_20, 61, 64, 4);
            
            if (faceLeft)
                hspd = -6;
            else
                hspd = 6;
            
            vspd = 0;
        }
        else if (chargeCount >= chargePunchKickInThresh)
        {
            with (o09__Game)
                scrSfx(soundJab, 40);
            
            scr09_SetAnim(UnknownEnum.Value_4, 12, 13, 5);
            zeroSpeed();
        }
        else if (animState != UnknownEnum.Value_4)
        {
            scr09_SetAnim(UnknownEnum.Value_0, 0, 0, -1);
            zeroSpeed();
        }
        
        endCharge();
        exit;
    }
}

if (animState == UnknownEnum.Value_9)
{
    zeroSpeed();
    dashing = false;
    
    if (z == 0 && zVel == 0)
    {
        if (floorCount > 0)
            floorCount -= 1;
        else if (hasWeapon && itemType == ITEM_SHOTGUN)
            scr09_SetAnim(UnknownEnum.Value_0, 53, 53, -1);
        else if (carrying)
            scr09_SetAnim(UnknownEnum.Value_1, 1, 1, -1);
        else
            scr09_SetAnim(UnknownEnum.Value_0, 0, 0, -1);
    }
    else
    {
        scr09_SetAnim(UnknownEnum.Value_15, 30, 30, -1);
    }
    
    if (grabbing)
    {
        if (pileCharge > -1)
        {
            if (fire2 && pileCharge < 360)
            {
                grabCount += 1;
                
                if (pileCharge < ((pileChargeMax - (myRecov * 20)) + 1))
                    pileCharge += 1;
                
                if (pileCharge == (pileChargeMax - (myRecov * 20)))
                {
                    with (o09__Game)
                        scrSfx(soundChargeReady, 50);
                    
                    with (grabbee)
                        alarm[2] = 1;
                }
            }
            else
            {
                if (pileCharge >= (pileChargeMax - (myRecov * 20)))
                {
                    with (o09__Game)
                        scrSfx(soundChargedPiledriver, 60);
                    
                    scr09_SetAnim(UnknownEnum.Value_7, 56, 59, 3);
                    zVel = 8;
                    
                    with (grabbee)
                    {
                        chargeBlink = false;
                        blinkCount = 0;
                        alarm[2] = -1;
                    }
                    
                    pileCharge = -2;
                }
                else
                {
                    with (o09__Game)
                        scrSfx(soundPiledriver, 60);
                    
                    scr09_SetAnim(UnknownEnum.Value_7, 50, 50, 3);
                    zVel = 6;
                }
                
                z = 1;
                moveSpeed = 1;
                
                if (holdLeft)
                    hspd = moveSpeed * -1;
                else if (holdRight)
                    hspd = moveSpeed;
                else
                    hspd = 0;
                
                if (holdUp)
                    vspd = ceil(moveSpeed / 2) * -1;
                else if (holdDown)
                    vspd = ceil(moveSpeed / 2);
                else
                    vspd = 0;
                
                event_user(EVENT_DIAGONAL_MOVEMENT);
                event_user(EVENT_WALL_COLLISIONS);
            }
        }
    }
    else if (instance_exists(grabbee))
    {
        with (grabbee)
        {
            if (place_meeting(x, y, obj_floor))
            {
                if (instance_exists(grabber))
                {
                    x = grabber.x;
                    y = grabber.y;
                }
            }
            
            image_yscale = 1;
            grabbed = false;
            grabber = -4;
            event_user(3);
        }
        
        grabbee = -4;
        grabCount = 0;
    }
    else if (pileCharge > -1)
    {
        scr09_SetAnim(UnknownEnum.Value_0, 0, 0, -1);
        grabbee = -4;
        grabCount = 0;
    }
    
    exit;
}
else if (z == 0 && zVel == 0 && animState == UnknownEnum.Value_25)
{
    moveSpeed = 0.5;
    
    if (dashing)
        moveSpeed = dashSpeed;
    
    if (holdUp)
    {
        vspd = -moveSpeed;
        dashCount = 0;
    }
    else if (holdDown)
    {
        vspd = moveSpeed;
        dashCount = 0;
    }
    else
    {
        vspd = 0;
    }
    
    if (holdLeft)
        hspd = -moveSpeed;
    else if (holdRight)
        hspd = moveSpeed;
    else
        hspd = 0;
    
    if (isMoving() && animStart == 60)
        scr09_SetAnim(UnknownEnum.Value_25, 66, 69, 20);
    else if (!isMoving() && animStart == 66)
        scr09_SetAnim(UnknownEnum.Value_25, 60, 60, -1);
    
    event_user(EVENT_WALL_COLLISIONS);
    exit;
}
else if (pileCharge > -1)
{
    pileCharge = 0;
}

if (throwCharge > -1)
{
    if (fire1 && throwCharge < 360)
    {
        if (throwCharge < ((throwChargeMax - (myRecov * 20)) + 1))
            throwCharge += 1;
        
        if (throwCharge == (throwChargeMax - (myRecov * 20)))
        {
            with (o09__Game)
                scrSfx(soundChargeReady, 50);
            
            with (grabbee)
            {
                blinkCount = 999;
                alarm[2] = 1;
            }
        }
    }
    else
    {
        var _throwSpd = clamp(20 - (myThrow * 2) - throwCharge, 1, 10);
        scr09_SetAnim(UnknownEnum.Value_12, 24, 26, 1, _throwSpd);
        
        if (throwCharge >= (throwChargeMax - (myRecov * 20)))
        {
            with (o09__Game)
                scrSfx(soundChargedThrow, 65);
            
            with (grabbee)
            {
                chargeBlink = false;
                explodeOnLanding = true;
            }
        }
        
        with (grabbee)
        {
            blinkCount = 0;
            alarm[2] = -1;
        }
        
        throwCharge = -1;
    }
}

if (animState == UnknownEnum.Value_16)
{
    if (z == 0 && zVel == 0)
    {
        if (abs(hspd) < 0.2)
            hspd = 0;
        else
            hspd = approach(hspd, 0, 0.5);
        
        vspd = 0;
        
        if (floorCount > 0)
        {
            floorCount -= 1;
        }
        else if (hp <= 0)
        {
            if (o09__Game.numPlayers == 2)
            {
                obj = instance_create(x, y, o09__pGhost);
                obj.player = self;
                
                if (sprite_index == s09_pAmy)
                    obj.sprite_index = s09_pAmyGhost;
                else if (sprite_index == s09_pCat)
                    obj.sprite_index = s09_pCatGhost;
                else if (sprite_index == s09_pJay)
                    obj.sprite_index = s09_pJayGhost;
                else if (sprite_index == s09_pVictor)
                    obj.sprite_index = s09_pVictorGhost;
                
                ghost = obj;
            }
            
            visible = false;
        }
        else if (holdUp)
        {
            scr09_SetAnim(UnknownEnum.Value_17, 32, 35, 5);
            floorCount = rollTime;
            vspd = -rollSpeed;
        }
        else if (holdDown)
        {
            scr09_SetAnim(UnknownEnum.Value_17, 32, 35, 5);
            floorCount = rollTime;
            vspd = rollSpeed;
        }
        else if (holdLeft)
        {
            scr09_SetAnim(UnknownEnum.Value_17, 32, 35, 5);
            floorCount = rollTime;
            hspd = -rollSpeed;
            faceLeft = true;
        }
        else if (holdRight)
        {
            scr09_SetAnim(UnknownEnum.Value_17, 32, 35, 5);
            floorCount = rollTime;
            hspd = rollSpeed;
        }
        else
        {
            scr09_SetAnim(UnknownEnum.Value_9, 19, 19, -1);
            floorCount = 10;
        }
        
        if (animState == UnknownEnum.Value_17)
        {
            with (o09__Game)
                scrSfx(soundRoll, 50, false, false);
            
            event_user(EVENT_WALL_COLLISIONS);
            exit;
        }
    }
}
else
{
    blinkToggle = false;
}

if (z == 0 && zVel == 0 && animFree())
{
    moveSpeed = walkSpeed;
    
    if (dashing)
        moveSpeed = dashSpeed;
    
    if (holdUp)
    {
        vspd = -moveSpeed;
        dashCount = 0;
    }
    else if (holdDown)
    {
        vspd = moveSpeed;
        dashCount = 0;
    }
    else
    {
        vspd = 0;
    }
    
    if (holdLeft)
    {
        hspd = -moveSpeed;
        
        if (!grabbing && chargeCount < 0)
            faceLeft = true;
    }
    else if (holdRight)
    {
        hspd = moveSpeed;
        
        if (!grabbing && chargeCount < 0)
            faceLeft = false;
    }
    else
    {
        hspd = 0;
    }
}

if (dashing)
{
    if (dashDir == 0 && !holdRight)
        dashing = false;
    else if (dashDir == 180 && !holdLeft)
        dashing = false;
    else if (dashDir == 90 && !holdUp)
        dashing = false;
    else if (dashDir == 270 && !holdDown)
        dashing = false;
    
    dashCount = 0;
}
else if (z == 0 && zVel == 0 && animFree())
{
    if (dashCount > 0)
        dashCount -= 1;
    
    if (hopCount > 0)
        hopCount -= 1;
    
    if (pressLeft)
    {
        if (dashCount > 0 && dashDir == 180)
        {
            dashing = true;
            scr09_SetAnim(UnknownEnum.Value_19, 38, 41, 5);
        }
        else
        {
            dashCount = 15;
            dashDir = 180;
        }
        
        hopCount = 0;
    }
    else if (pressRight)
    {
        if (dashCount > 0 && dashDir == 0)
        {
            dashing = true;
            scr09_SetAnim(UnknownEnum.Value_19, 38, 41, 5);
        }
        else
        {
            dashCount = 15;
            dashDir = 0;
        }
        
        hopCount = 0;
    }
    else if (pressUp && !grabbing && animState != UnknownEnum.Value_25)
    {
        if (hopCount > 0 && hopDir == 90)
        {
            with (o09__Game)
                scrSfx(soundHop, 40, false, false);
            
            zVel = 2;
            z = 1;
            scr09_SetAnim(UnknownEnum.Value_7, 17, 17, -1);
            vspd = -2;
            hspd = 0;
            hopCount = 0;
        }
        else
        {
            hopCount = 15;
            hopDir = 90;
        }
    }
    else if (pressDown && !grabbing && animState != UnknownEnum.Value_25)
    {
        if (hopCount > 0 && hopDir == 270)
        {
            with (o09__Game)
                scrSfx(soundHop, 40, false, false);
            
            zVel = 2;
            z = 1;
            scr09_SetAnim(UnknownEnum.Value_7, 17, 17, -1);
            vspd = 2;
            hspd = 0;
            hopCount = 0;
        }
        else
        {
            hopCount = 15;
            hopDir = 270;
        }
    }
    
    if (dashing && carrying)
    {
        if (faceLeft)
            scr09_DropItem(0, 0, id, itemHP, x, y, 48, 1, 0, 0, 0.25);
        else
            scr09_DropItem(0, 0, id, itemHP, x, y, 48, -1, 0, 0, 0.25);
        
        obj.bounceSound = 1;
        carrying = false;
        itemType = -1;
    }
}

if (animState == UnknownEnum.Value_10 || animState == UnknownEnum.Value_12)
{
    hspd *= 0.5;
    vspd *= 0.5;
}

if (animFree())
{
    if (fire2pressed)
    {
        if (z == 0 || jumpAgainCount > 0)
        {
            dashCount = 0;
            
            if (grabbing)
            {
                if (sprite_index == s09_pJay)
                {
                    scr09_SetAnim(UnknownEnum.Value_9, 19, 19, -1);
                    floorCount = 999;
                    pileCharge = 0;
                }
                else
                {
                    with (o09__Game)
                        scrSfx(soundPiledriver, 60);
                    
                    zVel = 6;
                    z = 1;
                    scr09_SetAnim(UnknownEnum.Value_7, 50, 50, -1);
                    
                    if (dashing)
                        moveSpeed = 2;
                    else
                        moveSpeed = 1;
                    
                    if (holdLeft)
                        hspd = moveSpeed * -1;
                    else if (holdRight)
                        hspd = moveSpeed;
                    else
                        hspd = 0;
                    
                    if (hspd != 0)
                    {
                        if (holdUp)
                            vspd = abs(hspd) * -1;
                        else if (holdDown)
                            vspd = abs(hspd);
                    }
                    
                    event_user(EVENT_DIAGONAL_MOVEMENT);
                }
            }
            else if (carrying || hasWeapon)
            {
                hspd = 0;
                vspd = 0;
                scr09_SetAnim(UnknownEnum.Value_12, 24, 26, throwWindupTime[myThrow], 5);
            }
            else if (jumpAgainCount > 0)
            {
                with (o09__Game)
                    scrSfx(soundDoubleJump, 60);
                
                jumpAgainCount = 0;
                zVel = 4;
                
                if (z == 0)
                    z = 1;
                
                scr09_SetAnim(UnknownEnum.Value_7, 32, 35, 5);
                
                if (dashing)
                    moveSpeed = 3;
                else
                    moveSpeed = 2;
                
                if (holdLeft)
                {
                    faceLeft = true;
                    hspd = moveSpeed * -1;
                }
                else if (holdRight)
                {
                    faceLeft = false;
                    hspd = moveSpeed;
                }
                else
                {
                    hspd = 0;
                }
                
                if (holdUp)
                    vspd = ceil(moveSpeed / 2) * -1;
                else if (holdDown)
                    vspd = ceil(moveSpeed / 2);
                else
                    vspd = 0;
                
                event_user(EVENT_DIAGONAL_MOVEMENT);
            }
            else
            {
                zVel = 4;
                z = 1;
                scr09_SetAnim(UnknownEnum.Value_7, 17, 17, -1);
                
                if (dashing)
                    moveSpeed = 3;
                else
                    moveSpeed = 2;
                
                if (holdLeft)
                    hspd = moveSpeed * -1;
                else if (holdRight)
                    hspd = moveSpeed;
                else
                    hspd = 0;
                
                if (hspd != 0)
                {
                    if (holdUp)
                        vspd = abs(hspd) * -1;
                    else if (holdDown)
                        vspd = abs(hspd);
                }
                
                event_user(EVENT_DIAGONAL_MOVEMENT);
            }
        }
    }
    
    if (fire1pressed)
    {
        if (animState == UnknownEnum.Value_7)
        {
            if (!grabbing && z > 8)
            {
                with (o09__Game)
                    scrSfx(soundJumpKick, 40);
                
                scr09_SetAnim(UnknownEnum.Value_8, 18, 18, -1);
                scr09_PlayerHit(1, x, y, 16, true, myPower + 1, 1, true);
            }
        }
        else if (z == 0)
        {
            dashCount = 0;
            var _throwThing = false;
            
            if (carrying)
            {
                _throwThing = true;
            }
            else if (hasWeapon)
            {
                if (itemType == ITEM_MOLOTOV)
                    _throwThing = true;
                else if (itemType == ITEM_HEAD)
                    _throwThing = true;
                else if (itemType == ITEM_KNIFE)
                    _throwThing = true;
            }
            
            if (grabbing)
            {
                if (holdLeft || holdRight)
                {
                    if (animState != UnknownEnum.Value_19)
                    {
                        hspd = 0;
                        vspd = 0;
                    }
                    
                    if (myThrow == 2)
                    {
                        scr09_SetAnim(UnknownEnum.Value_12, 24, 26, 999);
                        throwCharge = 0;
                    }
                    else
                    {
                        scr09_SetAnim(UnknownEnum.Value_12, 24, 26, throwWindupTime[myThrow], 5);
                    }
                    
                    if (holdLeft)
                        faceLeft = true;
                    else if (holdRight)
                        faceLeft = false;
                    
                    dashing = false;
                }
                else
                {
                    with (o09__Game)
                        scrSfx(soundJab, 40);
                    
                    hspd = 0;
                    vspd = 0;
                    image_index = 0;
                    scr09_SetAnim(UnknownEnum.Value_4, 51, 52, 5);
                }
            }
            else if (_throwThing)
            {
                if (animState != UnknownEnum.Value_19)
                {
                    hspd = 0;
                    vspd = 0;
                }
                
                scr09_SetAnim(UnknownEnum.Value_12, 24, 26, throwWindupTime[myThrow], 5);
                dashing = false;
            }
            else if (hasWeapon && itemType == ITEM_SHOTGUN)
            {
                with (o09__Game)
                    scrSfx(soundShotgunFire, 70);
                
                scr09_SetAnim(UnknownEnum.Value_22, 54, 54, 10);
                dashing = false;
                hspd = 0;
                vspd = 0;
                
                if (faceLeft)
                    instance_create(x - 32, y - 24, oFX_ExplosionSmall);
                else
                    instance_create(x + 32, y - 24, oFX_ExplosionSmall);
                
                for (i = 0; i < 6; i++)
                {
                    obj = instance_create(x, y, o09_iBullet);
                    obj.z = 20;
                    obj.zVel = (rand(0, 3) - rand(0, 3)) / 3;
                    obj.vspd = (rand(0, 3) - rand(0, 3)) / 9;
                    
                    if (faceLeft)
                        obj.hspeed = -6 - rand(0, 3);
                    else
                        obj.hspeed = 6 + rand(0, 3);
                    
                    obj.grav = 0.01;
                    obj.thrower = id;
                    obj.hp = 9999;
                    
                    if (faceLeft)
                        obj.x = x - 20;
                    else
                        obj.x = x + 20;
                    
                    obj.y = y + randSpace(3);
                    obj.spinning = true;
                }
                
                itemHP -= 1;
                
                if (itemHP < 1)
                {
                    obj = instance_create(x, y, o09_iShotgun);
                    obj.thrower = id;
                    obj.hp = itemHP;
                    obj.grav = 0.1;
                    
                    if (faceLeft)
                        obj.x = x - 16;
                    else
                        obj.x = x + 16;
                    
                    if (faceLeft)
                        obj.hspeed = 3;
                    else
                        obj.hspeed = -3;
                    
                    obj.y = y + 16;
                    obj.z = 32;
                    obj.zVel = 3;
                    obj.spinning = true;
                    obj.floorCount = obj.floorCountDead;
                    obj.alarm[11] = obj.blinkTime;
                    hasWeapon = false;
                    itemType = -1;
                    scr09_SetAnim(UnknownEnum.Value_0, 0, 0, -1);
                    
                    if (player == 0)
                        o09__Game.p1_item = -1;
                    else
                        o09__Game.p2_item = -1;
                }
            }
            else if (hasWeapon)
            {
                if (animState != UnknownEnum.Value_19)
                {
                    hspd = 0;
                    vspd = 0;
                }
                
                scr09_SetAnim(UnknownEnum.Value_10, 20, 22, 12, 6);
                scr09_PlayerHit(1, x, y, 32, false, myPower + 1, 1, false);
                obj.isItem = true;
                
                if (itemType == ITEM_CHAINSAW)
                {
                    with (o09__Game)
                        scrSfx(soundSwingWeapon[other.itemType], 50);
                    
                    obj.damage = 10;
                }
                
                dashing = false;
            }
            else if (animState != UnknownEnum.Value_4 && animState != UnknownEnum.Value_5 && animState != UnknownEnum.Value_6 && z == 0)
            {
                obj = instance_nearest(x, y, o09__Item);
                pickup = false;
                
                if (instance_exists(obj))
                {
                    if (abs(x - obj.x) <= 16 && abs(y - obj.y) <= 8 && obj.hp > 0 && obj.type != 4)
                        pickup = true;
                    
                    if (obj.sprite_index == s09_iZap)
                        pickup = false;
                }
                
                enemyDist = 999;
                enemy = instance_place(x, y, o09__eGrunt);
                
                if (instance_exists(enemy))
                {
                    if (enemy.hp > 0 && enemy.animState != UnknownEnum.Value_16)
                        enemyDist = 0;
                }
                
                enemy = instance_place(x - 32, y, o09__eGrunt);
                
                if (instance_exists(enemy))
                {
                    if (enemy.hp > 0 && enemy.animState != UnknownEnum.Value_16)
                        enemyDist = 0;
                }
                
                enemy = instance_place(x + 32, y, o09__eGrunt);
                
                if (instance_exists(enemy))
                {
                    if (enemy.hp > 0 && enemy.animState != UnknownEnum.Value_16)
                        enemyDist = 0;
                }
                
                if (obj.type == 1 && obj.subtype != 7 && obj.subtype != 8 && enemyDist < 32)
                    enemyDist = 0;
                else
                    enemyDist = 999;
                
                if (pickup && !dashing && enemyDist > 16)
                {
                    if (obj.type == 0)
                    {
                        with (o09__Game)
                            scrSfx(soundGrabObject, 50, false, false);
                        
                        carrying = true;
                    }
                    else if (obj.type == 1)
                    {
                        with (o09__Game)
                            scrSfx(soundGrabObject, 50, false, false);
                        
                        hasWeapon = true;
                    }
                    else if (obj.type == 2)
                    {
                        if (hp >= hpMax)
                        {
                            with (o09__Game)
                                scrSfx(soundItemMoney, 60);
                            
                            cash += ceil(obj.value / 10);
                        }
                        else
                        {
                            with (o09__Game)
                                scrSfx(soundItemHealth, 60);
                            
                            hp += obj.value;
                            
                            if (hp > hpMax)
                                hp = hpMax;
                        }
                    }
                    else if (obj.type == 3)
                    {
                        with (o09__Game)
                            scrSfx(soundItemMoney, 60);
                        
                        cash += obj.value;
                    }
                    
                    itemType = obj.subtype;
                    itemHP = obj.hp;
                    scr09_SetAnim(UnknownEnum.Value_9, 19, 19, -1);
                    floorCount = pickupTime;
                    
                    with (obj)
                        instance_destroy();
                    
                    dashing = false;
                }
                else if (dashing)
                {
                    with (o09__Game)
                        scrSfx(soundDashAttack, 40);
                    
                    scr09_SetAnim(UnknownEnum.Value_20, 42, 45, 5);
                    
                    if (faceLeft)
                        hspd = -4;
                    else
                        hspd = 4;
                }
                else
                {
                    zeroSpeed();
                    image_index = 0;
                    
                    if (combo < 3)
                    {
                        with (o09__Game)
                            scrSfx(soundJab, 40);
                        
                        scr09_SetAnim(UnknownEnum.Value_4, 10, 11, 3, 7);
                        chargeCount = 0;
                    }
                    else if (combo == 3)
                    {
                        with (o09__Game)
                            scrSfx(soundJab, 40);
                        
                        scr09_SetAnim(UnknownEnum.Value_5, 12, 13, 3, 7);
                    }
                    else
                    {
                        scr09_SetAnim(UnknownEnum.Value_6, 14, 16, 5, 7);
                        combo = 0;
                    }
                }
            }
        }
    }
}

event_user(EVENT_WALL_COLLISIONS);

if (zVel > -6)
    zVel -= grav;

z += zVel;

if (z <= 0 && !instance_place(x, y, o09___Hole))
{
    z = 0;
    zVel = 0;
    
    if (animState == UnknownEnum.Value_7 || animState == UnknownEnum.Value_8)
    {
        zVel = 0;
        scr09_SetAnim(UnknownEnum.Value_9, 19, 19, -1);
        hspd = 0;
        
        if (dashing || grabbing)
            floorCount = landTime * 2;
        else
            floorCount = landTime;
        
        if (grabbing)
        {
            with (o09__Game)
                scrSfx(soundPiledriverLand, 80);
            
            var _pow = myPower + 1;
            
            if (pileCharge == -2)
            {
                with (o09__Game)
                {
                    shakeCount = 4;
                    shakeY = 4;
                    alarm[3] = 1;
                }
                
                scr09_ShakeItems(x, y, 96);
                _pow = ceil(myPower * 2.5) + 1;
                scr09_PlayerHit(1, x + 12, y, 12, true, _pow, 2, false);
                scr09_PlayerHit(1, x - 12, y, -12, false, _pow, 2, false);
                scr09_PlayerHit(1, x + 8, y - 8, 8, true, _pow, 2, false);
                scr09_PlayerHit(1, x - 8, y - 8, -8, false, _pow, 2, false);
                scr09_PlayerHit(1, x + 8, y + 8, 8, true, _pow, 2, false);
                scr09_PlayerHit(1, x - 8, y + 8, -8, false, _pow, 2, false);
                scr09_PlayerHit(1, x, y - 12, 0, true, _pow, 2, false);
                scr09_PlayerHit(1, x, y + 12, 0, false, _pow, 2, false);
                instance_create(x - 24, y, oFX_CloudPuff);
                instance_create(x - 12, y - 8, oFX_CloudPuff);
                instance_create(x - 12, y + 8, oFX_CloudPuff);
                instance_create(x + 24, y, oFX_CloudPuff);
                instance_create(x + 12, y - 8, oFX_CloudPuff);
                instance_create(x + 12, y + 8, oFX_CloudPuff);
                
                if (instance_exists(grabbee) && myPower >= 2)
                {
                    with (grabbee)
                    {
                        if (hp <= 10)
                        {
                            event_user(0);
                            instance_destroy();
                        }
                    }
                }
            }
            else
            {
                with (o09__Game)
                {
                    shakeCount = 2;
                    shakeY = 2;
                    alarm[3] = 1;
                }
                
                scr09_PlayerHit(1, x + 8, y, 8, true, _pow, 1, false);
                scr09_PlayerHit(1, x - 8, y, -8, false, _pow, 1, false);
                instance_create(x - 16, y, oFX_CloudPuff);
                instance_create(x + 16, y, oFX_CloudPuff);
            }
            
            if (instance_exists(grabbee))
            {
                grabbee.hp -= _pow;
                
                if (!faceLeft)
                    grabbee.hspeed = 1;
                else
                    grabbee.hspeed = -1;
                
                with (grabbee)
                {
                    if (place_meeting(x, y, obj_floor))
                    {
                        if (instance_exists(grabber))
                        {
                            x = grabber.x;
                            y = grabber.y;
                        }
                    }
                    
                    image_yscale = 1;
                    grabbed = false;
                    grabber = -4;
                    
                    if (o09__Game.hitStopCount == 0)
                    {
                        o09__Game.hitStopCount = o09__Game.hitStopCountMax;
                        scrFFrame(8);
                    }
                    
                    event_user(3);
                }
            }
            
            grabbee = -4;
            grabbing = false;
            grabCount = 0;
        }
        
        pileCharge = -1;
    }
    else if (abs(zVel) < 2)
    {
        zVel = 0;
    }
    else
    {
        zVel = -zVel * 0.5;
    }
    
    if (animState == UnknownEnum.Value_15)
        scr09_SetAnim(UnknownEnum.Value_16, 31, 31, -1);
}
else if (animState == UnknownEnum.Value_16)
{
    scr09_SetAnim(UnknownEnum.Value_15, 30, 30, -1);
}

if (z == 0)
{
    if (!dashing && vspd != 0 && hspd != 0)
        event_user(EVENT_DIAGONAL_MOVEMENT);
}

if (comboCount > 0)
    comboCount -= 1;
else
    combo = 0;

if (animState == UnknownEnum.Value_0 || UnknownEnum.Value_2)
{
    if (chargeCount >= chargePunchKickInThresh)
    {
        if (isMoving())
            scr09_SetAnim(UnknownEnum.Value_25, 66, 69, 20);
        else
            scr09_SetAnim(UnknownEnum.Value_25, 60, 60, -1);
        
        floorCount = 999;
    }
}

if (isMoving())
{
    if (animState == UnknownEnum.Value_19 && !dashing)
    {
        scr09_SetAnim(UnknownEnum.Value_2, 2, 5, 10);
    }
    else if (animState == UnknownEnum.Value_0 || animState == UnknownEnum.Value_1)
    {
        if (carrying)
            scr09_SetAnim(UnknownEnum.Value_3, 6, 9, 10);
        else
            scr09_SetAnim(UnknownEnum.Value_2, 2, 5, 10);
    }
    else if (animState == UnknownEnum.Value_11)
    {
        image_speed = 0.1;
        scr09_SetAnim(UnknownEnum.Value_2, 2, 5, 10);
    }
}
else if (animState == UnknownEnum.Value_19 && !dashing)
{
    if (hasWeapon && itemType == ITEM_SHOTGUN)
        scr09_SetAnim(UnknownEnum.Value_0, 53, 53, -1);
    else
        scr09_SetAnim(UnknownEnum.Value_0, 0, 0, -1);
}
else if (animState == UnknownEnum.Value_2 || animState == UnknownEnum.Value_3)
{
    image_speed = 0.1;
    
    if (grabbing)
        scr09_SetAnim(UnknownEnum.Value_11, 23, 23, -1);
    else if (hasWeapon && itemType == ITEM_SHOTGUN)
        scr09_SetAnim(UnknownEnum.Value_0, 53, 53, -1);
    else if (carrying)
        scr09_SetAnim(UnknownEnum.Value_1, 1, 1, -1);
    else
        scr09_SetAnim(UnknownEnum.Value_0, 0, 0, -1);
}
else if (animState == UnknownEnum.Value_11 && !grabbing)
{
    scr09_SetAnim(UnknownEnum.Value_0, 0, 0, -1);
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3,
    Value_4,
    Value_5,
    Value_6,
    Value_7,
    Value_8,
    Value_9,
    Value_10,
    Value_11,
    Value_12,
    Value_13,
    Value_14,
    Value_15,
    Value_16,
    Value_17,
    Value_19 = 19,
    Value_20,
    Value_21,
    Value_22,
    Value_24 = 24,
    Value_25
}
