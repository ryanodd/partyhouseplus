if (!verify(global.mmObj))
    exit;

if (!verify(o41_Game))
    exit;

if (false && debugJump)
{
    alreadyDoubleJumped = false;
    ALLOW_DOUBLE_JUMP = true;
}

timer++;

if (postPutDownTimer)
    postPutDownTimer--;

if (verify(oTransition))
{
    deltaX = 0;
    gravityOn = false;
}
else if (!disableMovement)
{
    gravityOn = true;
}

var _jumpingPrev = jumping;

if (global.mmLevel == LEVEL_REGULAR)
{
    JUMP_STRENGTH = JUMP_STRENGTH_REGULAR_SIZE;
}
else
{
    if (superJumpTimer)
        superJumpTimer--;
    
    if (onGround || deltaY > 0)
        superJumpTimer = 0;
    
    if (global.mmUpgrades[UP_HIGHERJUMP] == 2 && onGround && holdUp)
    {
        superJumpTimer = 50;
        JUMP_STRENGTH = JUMP_STRENGTH_SUPER_2;
        trailX[0] = -32;
        trailY[0] = -32;
        trailImage[0] = 0;
        trailX[1] = -32;
        trailY[1] = -32;
        trailImage[1] = 0;
    }
    else if (global.mmUpgrades[UP_HIGHERJUMP] == 1 && onGround && holdUp)
    {
        superJumpTimer = 50;
        JUMP_STRENGTH = JUMP_STRENGTH_SUPER_1;
        trailX[0] = -32;
        trailY[0] = -32;
        trailImage[0] = 0;
        trailX[1] = -32;
        trailY[1] = -32;
        trailImage[1] = 0;
    }
    else
    {
        JUMP_STRENGTH = JUMP_STRENGTH_DEFAULT;
    }
}

if (superSmall)
    ALLOW_JUMPING_WHILE_HOLDING_DOWN = true;
else
    ALLOW_JUMPING_WHILE_HOLDING_DOWN = false;

if (global.mmObj.on && global.mmObj.parachute)
    TERMINAL_VELOCITY = 1;
else
    TERMINAL_VELOCITY = 5;

event_user(0);

if (global.mmUpgrades[UP_SPRINT] && global.mmLevel != LEVEL_REGULAR)
{
    var _sprintingPrev = sprinting;
    
    if (sprinting && !holdRight && sprintTimer > 0)
    {
        sprintTimer = 0;
        sprinting = false;
    }
    
    if (sprinting && !holdLeft && sprintTimer < 0)
    {
        sprintTimer = 0;
        sprinting = false;
    }
    
    if (pressRight && sprintTimer > 0 && onGround)
    {
        sprinting = true;
        deltaX = 2.5;
    }
    
    if (pressLeft && sprintTimer < 0 && onGround)
    {
        sprinting = true;
        deltaX = -2.5;
    }
    
    if (pressRight && sprintTimer <= 0 && onGround)
        sprintTimer = 12;
    
    if (pressLeft && sprintTimer >= 0 && onGround)
        sprintTimer = -12;
    
    if (!sprinting && sprintTimer > 0)
        sprintTimer--;
    
    if (!sprinting && sprintTimer < 0)
        sprintTimer++;
    
    if (sprinting && !_sprintingPrev)
    {
        with (o41_Game)
            scrSfx(soundMiniSprint, 40);
    }
}

if (deltaX != 0 && (holdRight || holdLeft))
{
    if (onGround)
        runTimer++;
}
else
{
    runTimer = 0;
}

if (sprinting)
{
    MOVE_SPEED = 3.3;
    AIR_MOVE_SPEED = 3.3;
}
else
{
    MOVE_SPEED = 2;
    
    if (onGround)
        AIR_MOVE_SPEED = 2;
}

if (skipInputFrame)
{
    skipInputFrame--;
    scrInputClear();
    exit;
}

event_inherited();

if (room == rm41_Regular && ((verify(o41_Game) && o41_Game.eventTracker[o41_Game.EVENT_DOOR_OPENED] == false) || (verify(o41_Door) && o41_Door.image_index == 0)))
{
    while (bbox_right > 256)
    {
        x--;
        aX = x;
    }
    
    while (bbox_left < 128)
    {
        x++;
        aX = x;
    }
    
    while (bbox_top < 80)
    {
        y++;
        aY = y;
    }
    
    while (bbox_bottom > 160)
    {
        y--;
        aY = y;
    }
}

if (global.mmUpgrades[UP_DROPDOWN])
{
    if (pressDown && jumpingDown && onGround && !ver(collision_rectangle(bbox_left, bbox_bottom + 1, bbox_right, bbox_bottom + 2 + ADDITIONAL_HEIGHT, oJPlat___Wall, false, true)) && !ver(collision_rectangle(bbox_left, bbox_bottom + 1, bbox_right, bbox_bottom + 2 + ADDITIONAL_HEIGHT, o41__PickupCreature, false, true)))
    {
        with (o41_Game)
            scrSfx(soundMiniDrop, 50);
        
        jumpDownTimer = 12;
        jumpingDown = false;
        ignoreFloor = true;
    }
    
    if (pressDown && !jumpingDown && onGround)
        jumpingDown = 12;
    
    if (jumpingDown)
        jumpingDown--;
}

if (deltaY >= TERMINAL_VELOCITY && TERMINAL_VELOCITY > 1)
    fallTimer++;

if (onGround && fallTimer < 100)
    fallTimer = 0;

if (superSmall)
    inCrouch = false;

if (global.mmObj.on)
{
    with (o41_MiniPlatform)
    {
        deltaX = other.deltaX;
        deltaY = other.deltaY;
    }
}

if (jumping && !_jumpingPrev)
{
    if (superSmall)
    {
        with (o41_Game)
            scrSfx(soundMiniJumpMicro, 20);
    }
    else if (JUMP_STRENGTH == JUMP_STRENGTH_REGULAR_SIZE)
    {
        with (o41_Game)
            scrSfx(soundMiniJumpLow, 20);
    }
    else if (JUMP_STRENGTH == JUMP_STRENGTH_DEFAULT)
    {
        with (o41_Game)
            scrSfx(soundMiniJumpHigh, 20);
    }
    else if (JUMP_STRENGTH == JUMP_STRENGTH_SUPER_1)
    {
        with (o41_Game)
            scrSfx(soundMiniJumpSuper1, 50);
    }
    else if (JUMP_STRENGTH == JUMP_STRENGTH_SUPER_2)
    {
        with (o41_Game)
            scrSfx(soundMiniJumpSuper2, 50);
    }
}

if (o41_Game.timeReversed || room == rm41_RegularEnding)
    exit;

if (flipping)
{
    flipTimer++;
    
    if (flipTimer == 6)
    {
        flipping--;
        flipTimer = 0;
    }
    
    if (flipping == 5 && faceDirection == RIGHT)
        imageAngle = 270;
    
    if (flipping == 4 && faceDirection == RIGHT)
        imageAngle = 180;
    
    if (flipping == 3 && faceDirection == RIGHT)
        imageAngle = 90;
    
    if (flipping == 5 && faceDirection == LEFT)
        imageAngle = 90;
    
    if (flipping == 4 && faceDirection == LEFT)
        imageAngle = 180;
    
    if (flipping == 3 && faceDirection == LEFT)
        imageAngle = 270;
    
    if (flipping == 2)
        imageAngle = 0;
    
    if (flipping == 1)
        imageAngle = 0;
    
    if (flipping == 0 || onGround)
    {
        flipping = false;
        flipTimer = 0;
        imageAngle = 0;
        hurtTimer = 0;
    }
}

if (onGround)
    alreadyFlipped = false;

if (pressUp && !disableMovement && onGround && commandTimer <= 0 && !superSmall)
{
    var creatureBelow = collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom + 1, o41__PickupCreature, 0, 1);
    
    if (verify(creatureBelow))
    {
        if (global.mmUpgrades[UP_CONTROLCREATURES] >= creatureBelow.commandLevel)
        {
            with (o41_Game)
                scrSfx(soundCommandDefault, 60);
            
            creatureBelow.command = true;
            commandTimer = 8;
            whistleTimer = 0;
            growTimer = 0;
        }
    }
}

if (commandTimer)
    commandTimer--;

if (global.mmUpgrades[UP_WHISTLE] && !superSmall && (!o41_Game.eventTracker[o41_Game.EVENT_FIGHT_GEARFACE] || o41_Game.eventTracker[o41_Game.EVENT_DOOR_OPENED]))
{
    if (pressUp && !disableMovement && whistleTimer)
    {
        with (o41_Game)
            scrSfx(soundMiniWhistle, 50);
        
        whistling = true;
        whistleTimer = 16;
        deltaX = 0;
    }
    
    if (pressUp && !whistling && onGround)
        whistleTimer = 12;
    
    if (whistleTimer)
    {
        whistleTimer--;
        
        if (whistling)
            deltaX = 0;
    }
    else
    {
        if (whistling)
        {
            var maxIsBeingThrown = false;
            
            with (o41__Thrown)
            {
                if (type == o41_Max)
                    maxIsBeingThrown = true;
            }
            
            if (!scr41_OnScreen(o41_Max) && global.mmObj.type != o41_Max && global.mmStoreObj[0].type != o41_Max && global.mmStoreObj[1].type != o41_Max && !maxIsBeingThrown && global.mmObjUnder.type != o41_Max)
            {
                instance_activate_object(o41_Max);
                
                with (o41_Max)
                    instance_destroy();
                
                var mx = instance_create(x + (faceDirection * 32), y - 16, o41_Max);
                mx.faceDirection = faceDirection;
                mx.image_index = 1;
                scrJPlat_ObjectExitWall(mx, 1);
                
                with (o41_Game)
                {
                    maxHomeRoom = MAX_DEFAULT_ROOM;
                    maxHomeDir = MAX_DEFAULT_DIR;
                    maxHomeX = MAX_DEFAULT_X;
                    maxHomeY = MAX_DEFAULT_Y;
                    maxRoom = maxHomeRoom;
                    maxDir = maxHomeDir;
                    maxX = maxHomeX;
                    maxY = maxHomeY;
                }
            }
            else
            {
                with (o41_Max)
                    command = true;
            }
        }
        
        whistling = false;
    }
}

aimingUp = false;

if (global.mmObj.on && holdUp && !disableMovement && !superSmall && global.mmLevel != LEVEL_REGULAR)
{
    var door = instance_place(x, y, o41_DoorMicro);
    
    if (!verify(door))
        door = instance_place(x, y, o41_EntranceManual);
    
    if (!verify(door))
        door = instance_place(x, y, o41_ExitManual);
    
    if (!verify(door))
        door = instance_place(x, y, o41__DoorMicroRoom);
    
    if (!verify(door))
        aimingUp = true;
}

if (global.mmObj.on && fire1pressed && !disableMovement && !holdDown && !superSmall)
{
    with (o41_Game)
        scrSfx(soundObjectThrow, 40);
    
    shrinkTimer = 0;
    superShrinkTimer = 0;
    growTimer = 0;
    restoreTimer = 0;
    var projectile;
    
    if (!holdUp)
        projectile = scr41_ObjectThrow(global.mmObj, x + global.mmObj.shiftX, (y - 22) + global.mmObj.shiftY, 4 * faceDirection, -1, faceDirection);
    else
        projectile = scr41_ObjectThrow(global.mmObj, x + global.mmObj.shiftX, (y - 22) + global.mmObj.shiftY, 2 * faceDirection, -5, faceDirection);
    
    if (verify(projectile))
    {
        projectile.owner = id;
        throwStr = scr41_DrawThrowBag();
        
        if (throwStr)
        {
            projectile.throwDamage += throwStr;
            projectile.critical = throwStr;
        }
        
        with (projectile)
        {
            while (ver(collision_rectangle(bbox_left, bbox_top - 1, bbox_right, bbox_top, oJPlat___Wall, 0, 0)) && bbox_top < other.bbox_top)
            {
                y++;
                aY = y;
            }
        }
        
        scrJPlat_ObjectExitWall(projectile, true);
    }
    
    scr41_ObjectClear(global.mmObj);
}
else if (global.mmObj.on && fire1pressed && holdDown && !disableMovement && !superSmall)
{
    with (o41_Game)
        scrSfx(soundObjectPutDown, 50);
    
    shrinkTimer = 0;
    superShrinkTimer = 0;
    growTimer = 0;
    restoreTimer = 0;
    postPutDownTimer = 8;
    scrFFrame(8);
    var _airPutDown;
    
    if (onGround)
        _airPutDown = false;
    else
        _airPutDown = true;
    
    var putDown;
    
    if (!onGround && global.mmObj.category == CAT_PICKUP)
        putDown = instance_create(x + global.mmObj.shiftX, y, o41__Thrown);
    else
        putDown = instance_create(x + global.mmObj.shiftX, y, global.mmObj.type);
    
    if (global.mmUpgrades[UP_BUGSAFE])
        scr41_MakeBugsHarmless();
    
    if (verify(putDown))
    {
        scr41_ObjectCopy(global.mmObj, putDown);
        
        if (global.mmObj.asymmetrical)
            putDown.faceDirection = faceDirection;
        else
            putDown.faceDirection = RIGHT;
        
        if (_airPutDown)
        {
            putDown.deltaX = deltaX;
            putDown.deltaY = deltaY + (16 * putDown.GRAVITY);
            
            if (deltaY > TERMINAL_VELOCITY)
                deltaY = TERMINAL_VELOCITY;
            
            if (deltaY >= TERMINAL_VELOCITY && putDown.deltaY >= TERMINAL_VELOCITY)
            {
                putDown.deltaY = TERMINAL_VELOCITY;
                deltaY = TERMINAL_VELOCITY - (16 * GRAVITY);
                
                if (deltaY < 0)
                    deltaY = 0;
            }
        }
        
        putDown.owner = id;
        var groundY = bboxBottom();
        var objBottomHeight = (bboxBottom(putDown) - putDown.y) + putDown.ADDITIONAL_HEIGHT;
        putDown.y = groundY - objBottomHeight;
        putDown.aY = putDown.y;
        putDown.x = round(putDown.x / 8) * 8;
        putDown.aX = putDown.x;
        
        while (rectangle_in_rectangle(bbox_left, bbox_top, bbox_right, bboxBottom(), putDown.bbox_left, putDown.bbox_top, putDown.bbox_right, putDown.bbox_bottom + putDown.ADDITIONAL_HEIGHT))
        {
            y--;
            aY--;
        }
        
        if (_airPutDown)
        {
            y--;
            aY--;
        }
        
        while (collision_rectangle(bbox_left, bbox_top + global.mmObj.carryHeight, bbox_right, bbox_top + global.mmObj.carryHeight + 1, oJPlat___Wall, false, true))
        {
            y++;
            aY++;
            
            with (putDown)
            {
                y++;
                aY++;
            }
        }
        
        with (putDown)
        {
            while (ver(collision_rectangle(bbox_left, (bbox_bottom - 1) + ADDITIONAL_HEIGHT, bbox_right, bbox_bottom + ADDITIONAL_HEIGHT, oJPlat___Wall, 0, 1)))
            {
                y--;
                aY = y;
            }
        }
        
        scrJPlat_ObjectExitWall(putDown, true);
        
        if (putDown.object_index == o41_Max)
            putDown.mode = putDown.PATROL;
        
        if (putDown.flying)
            putDown.deltaY = 0;
    }
    
    scr41_ObjectClear(global.mmObj);
}
else if (!global.mmObj.on && fire1pressed && !holdUp && !disableMovement && !superSmall && !pickupTimer && !kickTimer && !handsupTimer)
{
    shrinkTimer = 0;
    superShrinkTimer = 0;
    growTimer = 0;
    restoreTimer = 0;
    
    if (global.mmUpgrades[UP_PICKUPSPEED] < 2)
        pickupTimer = 20;
    else
        pickupTimer = 1;
}
else if (global.mmUpgrades[UP_KICK] && !global.mmObj.on && onGround && fire1pressed && holdUp && !disableMovement && !superSmall && !pickupTimer && !kickTimer)
{
    with (o41_Game)
        scrSfx(soundMiniKick, 50);
    
    shrinkTimer = 0;
    superShrinkTimer = 0;
    growTimer = 0;
    restoreTimer = 0;
    kickTimer = 18;
}

if (pickupTimer)
{
    shrinkTimer = 0;
    superShrinkTimer = 0;
    growTimer = 0;
    restoreTimer = 0;
    disableMovement = true;
    deltaX = 0;
    pickupTimer--;
    
    if (pickupTimer == 0)
    {
        disableMovement = false;
        var pickup = -4;
        
        if (collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom + 4, o41__Pickup, 0, 0))
            pickup = collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom + 4, o41__Pickup, 0, 0);
        
        if (global.mmUpgrades[UP_PICKUPSPEED] && collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom + 4, o41__PickupCreature, 0, 0))
            pickup = collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom + 4, o41__PickupCreature, 0, 0);
        
        if (verify(pickup))
        {
            if (pickup.category == CAT_CREATURE)
            {
                if (pickup.highObjectCarrier)
                {
                    if (verify(pickup.obj))
                    {
                        if (pickup.obj.on)
                        {
                            with (o41_Game)
                                scrSfx(soundObjectPickUp, 40);
                            
                            scr41_ObjectCopy(pickup.obj, global.mmObj);
                            scr41_ObjectClear(pickup.obj);
                            pickup = -4;
                        }
                    }
                }
            }
        }
        
        if (verify(pickup))
        {
            if (pickup.canPickup)
            {
                with (o41_Game)
                    scrSfx(soundObjectPickUp, 40);
                
                scr41_ObjectCopy(pickup, global.mmObj);
                
                with (pickup)
                {
                    pickedUp = true;
                    instance_destroy();
                }
                
                while (collision_rectangle(bbox_left, bbox_top - global.mmObj.carryHeight, bbox_right, bbox_top + 1, oJPlat___Wall, false, true))
                {
                    y++;
                    aY++;
                }
            }
            else
            {
                with (o41_Game)
                    scrSfx(soundObjectNoPickUp, 40);
                
                handsupTimer = 12;
            }
        }
        else if (!global.mmObj.on)
        {
            with (o41_Game)
                scrSfx(soundObjectNoPickUp, 40);
            
            handsupTimer = 12;
        }
    }
}

if (handsupTimer)
    handsupTimer--;

if (kickTimer)
{
    shrinkTimer = 0;
    superShrinkTimer = 0;
    growTimer = 0;
    restoreTimer = 0;
    kickTimer--;
    
    if (kickTimer > 6)
        deltaX = 1 * faceDirection;
    
    disableMovement = true;
    
    if (kickTimer == 0)
        disableMovement = false;
    
    var kickTarget = -4;
    var kickRange = 8;
    
    if (faceDirection == RIGHT)
    {
        if (collision_rectangle(bbox_right, bbox_bottom - 1, bbox_right + kickRange, bbox_bottom, o41__Pickup, 0, 0))
            kickTarget = collision_rectangle(bbox_right, bbox_bottom - 1, bbox_right + kickRange, bbox_bottom, o41__Pickup, 0, 0);
        
        if (collision_rectangle(bbox_right, bbox_top, bbox_right + kickRange, bbox_bottom, o41__PickupCreature, 0, 0))
            kickTarget = collision_rectangle(bbox_right, bbox_top, bbox_right + kickRange, bbox_bottom, o41__PickupCreature, 0, 0);
    }
    else
    {
        if (collision_rectangle(bbox_left - kickRange, bbox_bottom - 1, bbox_left, bbox_bottom, o41__Pickup, 0, 0))
            kickTarget = collision_rectangle(bbox_left - kickRange, bbox_bottom - 1, bbox_left, bbox_bottom, o41__Pickup, 0, 0);
        
        if (collision_rectangle(bbox_left - kickRange, bbox_top, bbox_left, bbox_bottom, o41__PickupCreature, 0, 0))
            kickTarget = collision_rectangle(bbox_left - kickRange, bbox_top, bbox_left, bbox_bottom, o41__PickupCreature, 0, 0);
    }
    
    if (verify(kickTarget))
    {
        if (kickTarget.canPickup)
        {
            with (o41_Game)
                scrSfx(soundObjectKick, 50);
            
            var projectile = scr41_ObjectThrow(kickTarget, kickTarget.x, kickTarget.y, 2 * faceDirection, -5, kickTarget.faceDirection);
            
            if (verify(projectile))
            {
                projectile.owner = id;
                throwStr = scr41_DrawThrowBag();
                
                if (throwStr)
                {
                    projectile.throwDamage += throwStr;
                    projectile.critical = throwStr;
                }
                
                if (kickTarget.category == CAT_CREATURE && global.mmUpgrades[UP_KICK] >= 2)
                {
                    if (kickTarget.vulnerable)
                    {
                        projectile.hp -= throwStr + 1;
                        
                        if (!projectile.critical)
                            projectile.critical = true;
                    }
                }
            }
            
            with (kickTarget)
                instance_destroy();
            
            scrJPlat_ObjectExitWall(projectile, true);
            
            if (kickTimer > 6)
                kickTimer = 6;
        }
    }
    else if (global.mmUpgrades[UP_KICK] >= 3)
    {
        var bigBlock;
        
        if (faceDirection == RIGHT)
            bigBlock = collision_rectangle(bbox_right, bbox_bottom - 1, bbox_right + kickRange, bbox_bottom, o41__WallBreakable, 0, 0);
        else
            bigBlock = collision_rectangle(bbox_left - kickRange, bbox_bottom - 1, bbox_left, bbox_bottom, o41__WallBreakable, 0, 0);
        
        with (bigBlock)
        {
            if (!hurtTimer)
            {
                hp -= 0.5;
                hurtTimer = 32;
                childBlockOwner = other.id;
                createChild = false;
            }
        }
    }
}

var returnObj = collision_rectangle(bbox_left, bbox_top - 12, bbox_right, bbox_bottom, o41__Thrown, false, true);

if (!global.mmObj.on && verify(returnObj))
{
    var allowCatch = true;
    
    if (collision_rectangle(bbox_left, bbox_top - returnObj.carryHeight - 1, bbox_right, bbox_bottom, oJPlat___Wall, 0, 0))
        allowCatch = false;
    
    if (returnObj.returning && allowCatch)
    {
        with (o41_Game)
            scrSfx(soundObjectPickUp, 40);
        
        scrFFrame(8);
        returnObj.throwDamage -= throwStr;
        
        if (returnObj.throwDamage < 1)
            returnObj.throwDamage = 1;
        
        scr41_ObjectCopy(returnObj, global.mmObj);
        
        with (returnObj)
            instance_destroy();
    }
}

if (!inCrouch)
    backpackAccessedThisCrouch = false;

if (global.mmUpgrades[UP_BACKPACK] && (global.mmObj.on || global.mmStoreObj[0].on) && holdDown && fire2pressed && !disableMovement && !superSmall)
{
    shrinkTimer = 0;
    superShrinkTimer = 0;
    growTimer = 0;
    restoreTimer = 0;
    var allowBackpack = true;
    
    if (!global.mmObj.on && global.mmStoreObj[0].on)
    {
        if (collision_rectangle(bbox_left, bbox_top - global.mmStoreObj[0].carryHeight - 1 - CROUCH_PIXELS, bbox_right, bbox_bottom, oJPlat___Wall, 0, 0))
            allowBackpack = false;
    }
    else if (global.mmObj.on && global.mmStoreObj[0].on)
    {
        if (collision_rectangle(bbox_left, bbox_top - (global.mmStoreObj[0].carryHeight - global.mmObj.carryHeight) - 1 - CROUCH_PIXELS, bbox_right, bbox_bottom, oJPlat___Wall, 0, 0))
            allowBackpack = false;
    }
    
    if (allowBackpack)
    {
        backpackAccessedThisCrouch = true;
        
        if (global.mmUpgrades[UP_BACKPACK] == 1)
        {
            if (!global.mmStoreObj[0].on)
            {
                with (o41_Game)
                    scrSfx(soundBackPackDeposit, 50);
            }
            else
            {
                with (o41_Game)
                    scrSfx(soundBackpackTakeOut, 50);
            }
            
            scr41_ObjectCopy(global.mmStoreObj[0], tmpObj);
            scr41_ObjectCopy(global.mmObj, global.mmStoreObj[0]);
            scr41_ObjectCopy(tmpObj, global.mmObj);
        }
        
        if (global.mmUpgrades[UP_BACKPACK] == 2)
        {
            if (!global.mmStoreObj[0].on)
            {
                with (o41_Game)
                    scrSfx(soundBackPackDeposit, 50);
                
                scr41_ObjectCopy(global.mmObj, global.mmStoreObj[0]);
                scr41_ObjectClear(global.mmObj);
            }
            else if (global.mmStoreObj[0].on && !global.mmStoreObj[1].on && global.mmObj.on)
            {
                with (o41_Game)
                    scrSfx(soundBackPackDeposit, 50);
                
                scr41_ObjectCopy(global.mmObj, global.mmStoreObj[1]);
                scr41_ObjectClear(global.mmObj);
            }
            else if (global.mmStoreObj[0].on && !global.mmStoreObj[1].on && !global.mmObj.on)
            {
                with (o41_Game)
                    scrSfx(soundBackpackTakeOut, 50);
                
                scr41_ObjectCopy(global.mmStoreObj[0], global.mmObj);
                scr41_ObjectClear(global.mmStoreObj[0]);
            }
            else if (global.mmStoreObj[0].on && global.mmStoreObj[1].on)
            {
                with (o41_Game)
                    scrSfx(soundBackpackTakeOut, 50);
                
                scr41_ObjectCopy(global.mmStoreObj[0], tmpObj);
                scr41_ObjectCopy(global.mmStoreObj[1], global.mmStoreObj[0]);
                scr41_ObjectCopy(global.mmObj, global.mmStoreObj[1]);
                scr41_ObjectCopy(tmpObj, global.mmObj);
            }
        }
    }
}

if (room == rm41_Regular && pressUp && onGround && o41_Game.state == o41_Game.STATE_PLAY && !disableMovement)
{
    var hasItems = false;
    
    for (var i = 0; i < UP_NUM_VISIBLE_UPGRADES; i++)
    {
        if (global.mmUpgrades[i])
            hasItems = true;
    }
    
    if (hasItems)
    {
        with (o41_Game)
        {
            scrSfx(soundMenuInvNavi, 40);
            futureState = STATE_INVENTORY;
        }
        
        exit;
    }
}

var npc = collision_rectangle(bbox_left - 16, bbox_top - 16, bbox_right + 16, bbox_bottom, o41__NPC, false, true);

if (!verify(npc))
    npc = collision_rectangle(bbox_left - 32, bbox_top - 16, bbox_right + 32, bbox_bottom, o41__NPCIncreasedTalkRange, false, true);

if (!verify(npc))
    npc = collision_rectangle(bbox_left - 24, bbox_top - 16, bbox_right + 24, bbox_bottom, o41__NPCNonObject, false, true);

if (verify(npc) && onGround && !superSmall && !disableMovement && !verify(global.mmNPC) && npc.canTalk && ((npc.faceDirection == LEFT && x <= (npc.x + 8)) || (npc.faceDirection == RIGHT && x >= (npc.x - 8)) || npc.biTalk))
{
    if (o41_Game.state != o41_Game.STATE_CUTSCENE && !npc.autoTalk)
    {
        npc.isFlickering = true;
        inRangeOfNPC++;
    }
    else
    {
        npc.isFlickering = false;
        inRangeOfNPC = 0;
    }
    
    if (pressUp || npc.autoTalk)
    {
        if (x >= npc.x)
        {
            faceDirection = LEFT;
            
            if (npc.autoLook)
                npc.faceDirection = RIGHT;
        }
        
        if (x <= npc.x)
        {
            faceDirection = RIGHT;
            
            if (npc.autoLook)
                npc.faceDirection = LEFT;
        }
        
        shrinkTimer = 0;
        superShrinkTimer = 0;
        growTimer = 0;
        restoreTimer = 0;
        aimingUp = false;
        inRangeOfNPC = 0;
        npc.autoTalk = false;
        global.mmNPC = npc;
        
        with (o41_Game)
            scr41_LoadCutScene(-1);
        
        exit;
    }
}
else
{
    with (o41__NPC)
        isFlickering = false;
    
    with (o41__NPCNonObject)
        isFlickering = false;
    
    inRangeOfNPC = 0;
}

if (holdUp && onGround && deltaX == 0 && !commandTimer)
{
    if (!disableMovement)
    {
        if (superSmall && !collision_rectangle(bbox_left, bbox_top - 16, bbox_right, bbox_top - 1, oJPlat___Wall, 0, 1))
            restoreTimer++;
        else if (!superSmall && global.mmLevel == LEVEL_MICRO)
            growTimer++;
        else if (global.mmLevel == LEVEL_SMALL)
            growTimer++;
    }
}
else
{
    growTimer = 0;
    restoreTimer = 0;
}

if (growTimer < 100)
{
    if (growTimer >= 40 && (growTimer % 20) == 0)
    {
        with (o41_Game)
            scrSfx(soundMiniGrow, 40);
    }
    
    if (restoreTimer >= 40 && (restoreTimer % 20) == 0)
    {
        with (o41_Game)
            scrSfx(soundMiniGrow, 40);
    }
}

if (growTimer >= 100)
    o41_Game.futureState = o41_Game.STATE_GROW;

if (restoreTimer >= 100)
{
    superSmall = false;
    restoreTimer = 0;
}

var _projectileApproaching = false;

with (o41__Projectile)
{
    if ((x > other.x && deltaX < 0) || (x < other.x && deltaX > 0))
    {
        if (abs(y - other.y) < 32)
            _projectileApproaching = true;
    }
}

if (_projectileApproaching && shrinkTimer < 40 && superShrinkTimer < 40)
{
    shrinkTimer = 0;
    superShrinkTimer = 0;
}

if (inCrouch)
{
    if (!backpackAccessedThisCrouch)
    {
        if (global.mmLevel == LEVEL_MICRO && global.mmUpgrades[UP_SUPERSHRINK] >= 2)
        {
            superShrinkTimer++;
        }
        else if (global.mmLevel == LEVEL_REGULAR && room != rm41_RegularEnding)
        {
            if (collision_point(x - 2, bboxBottom() + 1, oJPlat____Floor, 0, 1) && collision_point(x + 2, bboxBottom() + 1, oJPlat____Floor, 0, 1))
                shrinkTimer++;
            else if (collision_rectangle(bbox_left, bbox_bottom + 1, x - 2, bbox_bottom + 2, oJPlat____Floor, 0, 1) && !collision_rectangle(x + 2, bbox_bottom + 1, bbox_right, bbox_bottom + 2, oJPlat____Floor, 0, 1))
                deltaX = -1;
            else if (!collision_rectangle(bbox_left, bbox_bottom + 1, x - 2, bbox_bottom + 2, oJPlat____Floor, 0, 1) && collision_rectangle(x + 2, bbox_bottom + 1, bbox_right, bbox_bottom + 2, oJPlat____Floor, 0, 1))
                deltaX = 1;
        }
        else if (global.mmLevel == LEVEL_SMALL && global.mmUpgrades[UP_SUPERSHRINK] >= 1)
        {
            if (collision_point(x - 2, bboxBottom() + 1, oJPlat____Floor, 0, 1) && collision_point(x + 2, bboxBottom() + 1, oJPlat____Floor, 0, 1))
                shrinkTimer++;
            else if (collision_rectangle(bbox_left, bbox_bottom + 1, x - 2, bbox_bottom + 2, oJPlat____Floor, 0, 1) && !collision_rectangle(x + 2, bbox_bottom + 1, bbox_right, bbox_bottom + 2, oJPlat____Floor, 0, 1))
                deltaX = -1;
            else if (!collision_rectangle(bbox_left, bbox_bottom + 1, x - 2, bbox_bottom + 2, oJPlat____Floor, 0, 1) && collision_rectangle(x + 2, bbox_bottom + 1, bbox_right, bbox_bottom + 2, oJPlat____Floor, 0, 1))
                deltaX = 1;
        }
    }
}
else
{
    shrinkTimer = 0;
    superShrinkTimer = 0;
}

if (shrinkTimer < 100)
{
    if (shrinkTimer >= 40 && (shrinkTimer % 20) == 0)
    {
        with (o41_Game)
            scrSfx(soundMiniShrink, 40);
    }
    
    if (superShrinkTimer >= 40 && (superShrinkTimer % 20) == 0)
    {
        with (o41_Game)
            scrSfx(soundMiniShrink, 40);
    }
}

if (shrinkTimer >= 100)
    o41_Game.futureState = o41_Game.STATE_SHRINK;

if (superShrinkTimer >= 100)
{
    superSmall = true;
    superShrinkTimer = 0;
}

if (global.mmLevel == LEVEL_MICRO)
{
    if (x > room_width || x < 0)
    {
        o41_Game.futureState = o41_Game.STATE_TRAVERSE;
        var boomerangActive = -4;
        
        with (o41__Thrown)
        {
            if (willReturn)
                boomerangActive = id;
        }
        
        if (verify(boomerangActive) && !global.mmObj.on)
        {
            scr41_ObjectCopy(boomerangActive, global.mmObj);
            
            with (boomerangActive)
                instance_destroy();
        }
        
        instance_deactivate_object(o41__Projectile);
        instance_deactivate_object(o41__PickupCreature);
        instance_deactivate_object(o41_Explosion);
        instance_deactivate_object(o41__Pickup);
        instance_deactivate_object(o41__Thrown);
        exit;
    }
}

if (global.mmLevel == LEVEL_MICRO)
{
    if (y < 0)
    {
        o41_Game.futureState = o41_Game.STATE_GROW;
        instance_deactivate_object(o41__Projectile);
        instance_deactivate_object(o41__PickupCreature);
        instance_deactivate_object(o41_Explosion);
        instance_deactivate_object(o41__Pickup);
        instance_deactivate_object(o41__Thrown);
        exit;
    }
}

if (global.mmLevel == LEVEL_MICRO)
{
    if (y > room_height)
    {
        o41_Game.futureState = o41_Game.STATE_TRAVERSE;
        instance_deactivate_object(o41__Projectile);
        instance_deactivate_object(o41__PickupCreature);
        instance_deactivate_object(o41_Explosion);
        instance_deactivate_object(o41__Pickup);
        instance_deactivate_object(o41__Thrown);
        exit;
    }
}

if (instance_place(x, y, o41_EntranceManual) && onGround && !disableMovement)
    inFrontOfDoor++;
else if (instance_place(x, y, o41_ExitManual) && onGround && !disableMovement)
    inFrontOfDoor++;
else if (instance_place(x, y, o41_DoorMicro) && onGround && !disableMovement)
    inFrontOfDoor++;
else if (instance_place(x, y, o41__DoorMicroRoom) && onGround && !disableMovement)
    inFrontOfDoor++;
else
    inFrontOfDoor = 0;

if (global.mmLevel == LEVEL_SMALL && !o41_Game.interior && !verify(oTransition))
{
    if (pressUp && onGround && !disableMovement)
    {
        var door = instance_place(x, y, o41_EntranceManual);
        
        if (verify(door))
        {
            o41_Game.futureState = o41_Game.STATE_DOOR_SMALL;
            instance_deactivate_object(o41__Projectile);
            instance_deactivate_object(o41__PickupCreature);
            instance_deactivate_object(o41_Explosion);
            instance_deactivate_object(o41__Pickup);
            instance_deactivate_object(o41__Thrown);
        }
    }
}

if (global.mmLevel == LEVEL_SMALL && o41_Game.interior && !verify(oTransition))
{
    if (pressUp && onGround && !disableMovement)
    {
        var door = instance_place(x, y, o41_ExitManual);
        
        if (verify(door))
        {
            o41_Game.futureState = o41_Game.STATE_DOOR_SMALL;
            instance_deactivate_object(o41__Projectile);
            instance_deactivate_object(o41__PickupCreature);
            instance_deactivate_object(o41_Explosion);
            instance_deactivate_object(o41__Pickup);
            instance_deactivate_object(o41__Thrown);
        }
    }
}

if (global.mmLevel == LEVEL_MICRO && !verify(oTransition))
{
    if (pressUp && onGround && !disableMovement)
    {
        var door = instance_place(x, y, o41_DoorMicro);
        
        if (verify(door))
        {
            if (!door.locked)
            {
                o41_Game.microDoorNum = -1;
                o41_Game.futureState = o41_Game.STATE_DOOR_MICRO;
                instance_deactivate_object(o41__Projectile);
                instance_deactivate_object(o41__PickupCreature);
                instance_deactivate_object(o41_Explosion);
                instance_deactivate_object(o41__Pickup);
                instance_deactivate_object(o41__Thrown);
            }
        }
        
        door = instance_place(x, y, o41__DoorMicroRoom);
        
        if (verify(door))
        {
            o41_Game.suppressBgmChange = true;
            o41_Game.microDoorNum = door.num;
            o41_Game.futureState = o41_Game.STATE_DOOR_MICRO;
            instance_deactivate_object(o41__Projectile);
            instance_deactivate_object(o41__PickupCreature);
            instance_deactivate_object(o41_Explosion);
            instance_deactivate_object(o41__Pickup);
            instance_deactivate_object(o41__Thrown);
        }
    }
}

if (global.mmObj.type == o41_Axe)
    global.mmObj.shiftX = -1 * faceDirection * 8;

if (!verify(global.mmObj))
    exit;

if (!verify(o41_Game))
    exit;

if ((timer % 120) == 0 && poisoned)
    scr41_DamageMini(1);

var poisonShrap = instance_place(x, y, o41_Shrapnel);

if (verify(poisonShrap))
{
    if (poisonShrap.poisoned)
        poisoned = true;
}

var poisonCreatureUnder = collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom + 1, o41__PickupCreature, 0, 1);

if (verify(poisonCreatureUnder))
{
    if (poisonCreatureUnder.poisoned)
        poisoned = true;
    
    if (poisoned)
        poisonCreatureUnder.poisoned = true;
}

if (global.mmUpgrades[UP_IMMUNE])
    poisoned = false;

if (controller != 0 && !o41_Game.timeStop)
{
    if (global.mmObj.on && (global.mmObj.type == o41_Enemy5 || global.mmObj.type == o41_Enemy5Cave) && !superSmall)
    {
        global.mmObj.timer++;
        
        if (global.mmObj.underControl)
            global.mmObj.timer += 4;
        
        if (global.mmObj.timer >= 80)
        {
            with (o41_Game)
                scrSfx(soundEnemy5Shoot, 50);
            
            global.mmObj.image = 1;
            scr41_FireProjectile(o41_EnemyProjectile, x + (6 * faceDirection), bbox_top + 10, 3 * faceDirection, 0);
            global.mmObj.timer = -50;
        }
        else if (global.mmObj.timer >= 0)
        {
            global.mmObj.image = 0;
        }
    }
    
    if (global.mmObj.on && global.mmObj.type == o41_Enemy1Cave && !superSmall)
    {
        global.mmObj.timer++;
        
        if (global.mmObj.underControl)
            global.mmObj.timer += 4;
        
        if (global.mmObj.timer >= 80)
        {
            with (o41_Game)
                scrSfx(soundEnemy1Shoot, 50);
            
            global.mmObj.image = 1;
            var shot = scr41_FireProjectile(o41_EnemyProjectile, x + (6 * faceDirection), bbox_top + 12, 3 * faceDirection, 0);
            
            with (shot)
                damage *= 2;
            
            global.mmObj.timer = -50;
        }
        else if (global.mmObj.timer >= 0)
        {
            global.mmObj.image = 0;
        }
    }
    
    if (global.mmObj.on && global.mmObj.type == o41_GatlingGun)
    {
        global.mmObj.timer++;
        
        if (global.mmObj.timer >= 10)
        {
            with (o41_Game)
                scrSfx(soundGunShoot, 50);
            
            global.mmObj.image = 1;
            global.mmObj.hp -= 0.25;
            scr41_FireProjectile(o41_Bullet, x + (12 * faceDirection), bbox_top + 4, 4 * faceDirection, 0);
            global.mmObj.timer = -10;
        }
        else if (global.mmObj.timer >= 0)
        {
            global.mmObj.image = 0;
        }
    }
}

var heart = instance_place(x, y, o41_HPGain);

if (verify(heart))
{
    if (!heart.destroy)
    {
        global.mmHPgain = global.mmHPmax - global.mmHP;
        global.mmHPtimer = 1;
        
        with (heart)
            destroy = true;
        
        if (verify(o41_Game) && o41_Game.timeStop)
            heart.visible = false;
        
        with (o41_Game)
            scrSfx(soundHeartGain, 69);
    }
}

var hc = instance_place(x, y, o41_HPUpgrade);

if (verify(hc))
{
    if (!hc.destroy && (bboxBottom(hc) - bbox_top) >= 4)
    {
        with (o41_Game)
            scrSfx(soundExpansionCollect, 80);
        
        scrFFrame(4);
        global.mmHPmax++;
        
        if (global.mmHPmax > 10)
            global.mmHPmax = 10;
        
        global.mmHPgain = global.mmHPmax - global.mmHP;
        global.mmHPtimer = 32;
        scr41_ObjectRemove(hc);
        
        with (hc)
        {
            destroy = true;
            visible = false;
        }
        
        global.mmNPC = hc;
        
        with (o41_Game)
            scr41_LoadCutScene(-2);
        
        deltaX = 0;
        deltaY = 0;
        gravityOn = false;
        scrSaveGame(0);
    }
}

hc = instance_place(x, y, o41_HPUpgradeHalf);

if (verify(hc))
{
    if (!hc.destroy && (bboxBottom(hc) - bbox_top) >= 4)
    {
        with (o41_Game)
            scrSfx(soundExpansionCollect, 80);
        
        scrFFrame(4);
        global.mmHPmax += 0.5;
        
        if (global.mmHPmax > 10)
            global.mmHPmax = 10;
        
        global.mmHPgain = global.mmHPmax - global.mmHP;
        global.mmHPtimer = 32;
        scr41_ObjectRemove(hc);
        
        with (hc)
        {
            destroy = true;
            visible = false;
        }
        
        global.mmNPC = hc;
        
        with (o41_Game)
            scr41_LoadCutScene(-2);
        
        deltaX = 0;
        deltaY = 0;
        gravityOn = false;
        scrSaveGame(0);
    }
}

var up = instance_place(x, y, o41_Upgrade);

if (verify(up))
{
    if (!up.destroy && (bboxBottom(up) - bbox_top) >= 4)
    {
        scrBGM(bgm41_stingTreasure, false);
        
        with (o41_Game)
            tBgmStart = tBgmStartDefault;
        
        with (o41_Game)
            audioTimer = 0;
        
        scrFFrame(4);
        
        if (up.level == (global.mmUpgrades[up.subType] + 1))
            global.mmUpgrades[up.subType] = up.level;
        
        if (global.mmUpgrades[up.subType] > UP_LEVELS[up.subType])
            global.mmUpgrades[up.subType] = UP_LEVELS[up.subType];
        
        if (global.mmObj.type == o41_Max && up.subType == UP_WINGS)
        {
            global.mmObj.willReturn = true;
            global.mmObj.straightThrow = true;
        }
        
        scr41_ObjectRemove(up);
        
        with (up)
        {
            destroy = true;
            visible = false;
            event_user(0);
        }
        
        global.mmNPC = up;
        
        with (o41_Game)
            scr41_LoadCutScene(-2);
        
        deltaX = 0;
        deltaY = 0;
        gravityOn = false;
        
        if (up.subType != UP_WINGS)
        {
            itemGainedSprite = s41_Upgrade;
            itemGainedImage = up.image_index;
        }
        
        scrSaveGame(0);
    }
}

up = instance_place(x, y, o41_ThrowUpgrade);

if (verify(up))
{
    if (!up.destroy && (bboxBottom(up) - bbox_top) >= 4)
    {
        with (o41_Game)
            scrSfx(soundExpansionCollect, 80);
        
        scrFFrame(4);
        global.mmThrowPower++;
        
        if (global.mmThrowPower > 8)
            global.mmThrowPower = 8;
        
        scr41_PrepThrowBag(global.mmThrowPower);
        scr41_ObjectRemove(up);
        
        with (up)
        {
            destroy = true;
            visible = false;
        }
        
        global.mmNPC = up;
        
        with (o41_Game)
            scr41_LoadCutScene(-2);
        
        deltaX = 0;
        deltaY = 0;
        gravityOn = false;
        scrSaveGame(0);
    }
}

var star = instance_place(x, y, o41_StarMicro);

if (verify(star))
{
    if (!star.destroy && (bboxBottom(star) - bbox_top) >= 4)
    {
        global.mmStarsToGain += 1;
        global.mmStarsTimer = 1;
        scr41_ObjectRemove(star);
        
        with (star)
            destroy = true;
        
        if (verify(o41_Game) && o41_Game.timeStop)
            star.visible = false;
    }
}

star = instance_place(x, y, o41_StarSmall);

if (verify(star))
{
    if (!star.destroy && (bboxBottom(star) - bbox_top) >= 4)
    {
        with (o41_Game)
            scrSfx(soundStarCollect, 70);
        
        global.mmStarsToGain += 5;
        global.mmStarsTimer = 32;
        scrFFrame(4);
        scr41_ObjectRemove(star);
        
        with (star)
            destroy = true;
        
        if (verify(o41_Game) && o41_Game.timeStop)
            star.visible = false;
    }
}

star = instance_place(x, y, o41_StarBig);

if (verify(star))
{
    if (!star.destroy && (bboxBottom(star) - bbox_top) >= 4)
    {
        with (o41_Game)
            scrSfx(soundStarCollect, 70);
        
        global.mmStarsToGain += 50;
        global.mmStarsTimer = 32;
        scrFFrame(4);
        
        with (o41_Game)
            bigStarsFound++;
        
        scr41_ObjectRemove(star);
        
        with (star)
            destroy = true;
        
        if (verify(o41_Game) && o41_Game.timeStop)
            star.visible = false;
    }
}

hitSpring = -4;
var spring = instance_place(x, y + 1, o41__Spring);

if (verify(spring) && deltaY > 0)
{
    with (o41_Game)
        scrSfx(soundSpring, 60);
    
    deltaY = -JUMP_STRENGTH * spring.bounceStrength;
    spring.animationTimer = 30;
    fallTimer = 0;
    hitSpring = spring;
}

if (onGround && fallTimer >= 100 && !hurtTimer && !global.mmUpgrades[UP_SURVIVEFALL])
{
    var objBelow = collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom + 1, o41__Pickup, false, true);
    
    if (!ver(objBelow))
        objBelow = collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom + 1, o41__PickupCreature, false, true);
    
    if (ver(objBelow))
    {
        objBelow.hp = 0;
        objBelow.willExplode = true;
    }
    else
    {
        scr41_DamageMini(20);
    }
}

var slime = collision_rectangle(bbox_left, bboxBottom(), bbox_right, bboxBottom() + 1, o41_SlimeHazard, false, true);

if (verify(slime) && !hurtTimer && onGround && !global.mmUpgrades[UP_IMMUNE])
    scr41_DamageMini(2);

if (global.mmObj.on && !superSmall)
{
    safeMargin = global.mmObj.carryHeight + (10 * global.mmObj.on);
    
    if (superSmall)
        safeMargin = 0;
    
    explosion = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_top + safeMargin, o41_Explosion, false, true);
    
    if (verify(explosion) && !global.mmObj.hurtTimer)
    {
        if (explosion.damage > 0)
        {
            if (!global.mmObj.vulnerable)
            {
                explosion.damage = 0;
            }
            else
            {
                global.mmObj.hp -= explosion.damage;
                explosion.damage = 0;
                global.mmObj.hurtTimer = 16;
            }
        }
    }
}

var explosion = collision_rectangle(bbox_left, bbox_top + ((global.mmObj.carryHeight + (10 * global.mmObj.on)) * !superSmall), bbox_right, bbox_bottom, o41_Explosion, false, true);

if (verify(explosion) && !hurtTimer)
{
    if (explosion.damage > 0)
    {
        scr41_DamageMini(10);
        explosion.damage = 0;
    }
}

var safeMargin = global.mmObj.carryHeight + (10 * global.mmObj.on);

if (superSmall)
    safeMargin = 0;

var enemy = -4;

with (o41__PickupCreature)
{
    if (scrJPlat_CollisionJT(other) && (bboxBottom() + ADDITIONAL_HEIGHT) >= (other.bbox_top + safeMargin))
        enemy = id;
}

if (verify(enemy) && !hurtTimer)
{
    if (!enemy.onGround && enemy.gravityOn && global.mmUpgrades[UP_FLIP] && !onGround && !alreadyFlipped && enemy.canPickup && !superSmall)
    {
        with (o41_Game)
            scrSfx(soundObjectRepel, 50);
        
        flipping = 5;
        flipTimer = 0;
        alreadyFlipped = true;
        var projectile = scr41_ObjectThrow(enemy, enemy.x, enemy.y, 3 * faceDirection, -2, enemy.faceDirection);
        
        if (verify(projectile))
        {
            projectile.owner = id;
            throwStr = scr41_DrawThrowBag();
            
            if (throwStr)
            {
                projectile.throwDamage += throwStr;
                
                if (!projectile.critical)
                    projectile.critical = throwStr;
            }
            
            if (global.mmUpgrades[UP_FLIP] >= 2)
            {
                if (projectile.vulnerable)
                {
                    projectile.hp -= throwStr + 1;
                    
                    if (!projectile.critical)
                        projectile.critical = true;
                }
            }
            
            if (poisoned)
                projectile.poisoned = true;
        }
        
        with (enemy)
            instance_destroy();
        
        scrJPlat_ObjectExitWall(projectile, true);
    }
    else
    {
        if (enemy.harmful)
            scr41_DamageMini(enemy.damage);
        
        if (enemy.poisoned)
            poisoned = true;
        
        if (poisoned)
            enemy.poisoned = true;
    }
}

enemy = instance_place(x, y, o41__DamageZone);

if (verify(enemy) && !hurtTimer)
{
    if (verify(enemy.owner))
    {
        scrFFrame(8);
        
        if (global.mmObj.on && (bboxBottom(enemy) < (bbox_top + global.mmObj.carryHeight + 9) || (enemy.owner.deltaX == 0 && enemy.owner.deltaY > 0)))
        {
            if (global.mmObj.vulnerable)
            {
                global.mmObj.hp -= enemy.damage;
                global.mmObj.hurtTimer = 16;
                enemy.owner.deltaY = 0;
            }
            else
            {
                enemy.owner.deltaY = 0;
            }
        }
        else if (enemy.object_index == o41_SpikeZone && !onGround)
        {
        }
        else
        {
            scr41_DamageMini(enemy.damage);
        }
    }
}

enemy = instance_place(x, y, o41_GearFaceHead);

if (verify(enemy) && !hurtTimer && o41_Game.timeInRoom >= 8)
{
    if (enemy.harmful)
        scr41_DamageMini(enemy.damage);
}

var thrownObject = -4;

with (o41__Thrown)
{
    if (collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom + ADDITIONAL_HEIGHT + deltaY, other, 0, 0))
        thrownObject = id;
}

if (verify(thrownObject))
{
    if (!hurtTimer && thrownObject.owner != id && !thrownObject.dormant && !o41_Game.timeStop)
    {
        scrFFrame(8);
        
        if (global.mmObj.on && (bboxBottom(thrownObject) < (bbox_top + global.mmObj.carryHeight + 9) || thrownObject.deltaX == 0))
        {
            if (global.mmObj.vulnerable)
            {
                global.mmObj.hp -= thrownObject.throwDamage;
                global.mmObj.hurtTimer = 16;
            }
            else
            {
                scrSfx(o41_Game.soundEnemyInvulnerable, 50);
            }
            
            if (thrownObject.vulnerable)
            {
                thrownObject.hp = 0;
                thrownObject.critical = false;
            }
        }
        else if (global.mmUpgrades[UP_FLIP] && !onGround && !superSmall)
        {
            if (!alreadyFlipped)
            {
                with (o41_Game)
                    scrSfx(soundObjectRepel, 50);
                
                flipping = 5;
                flipTimer = 0;
                alreadyFlipped = true;
                thrownObject.deltaX = 3 * faceDirection;
                thrownObject.deltaY = -2;
                thrownObject.owner = id;
                throwStr = scr41_DrawThrowBag();
                
                if (throwStr)
                {
                    thrownObject.throwDamage += throwStr;
                    thrownObject.critical = throwStr;
                }
            }
        }
        else
        {
            scr41_DamageMini(thrownObject.throwDamage);
            
            if (thrownObject.poisoned)
                poisoned = true;
            
            if (thrownObject.vulnerable)
            {
                thrownObject.hp = 0;
                thrownObject.critical = false;
            }
        }
    }
}

var proj = instance_place(x, y, o41__Projectile);

if (verify(proj))
{
    if (!hurtTimer && proj.owner != id)
    {
        if (global.mmObj.on && (bboxBottom(proj) < (bbox_top + global.mmObj.carryHeight + 9) || (proj.deltaX == 0 && proj.deltaY > 0)))
        {
            if (global.mmObj.acidImmune && proj.object_index == o41_AcidDrop)
            {
            }
            else if (global.mmObj.vulnerable)
            {
                if ((proj.object_index == o41_AcidDrop || proj.object_index == o41_WaterDrop || proj.object_index == o41_HoneyDrop) && (global.mmObj.type == o41_Jar || global.mmObj.type == o41_JarWater || global.mmObj.type == o41_JarAcid || global.mmObj.type == o41_JarHoney))
                {
                    if (global.mmObj.type == o41_Jar)
                    {
                        with (o41_Game)
                            scrSfx(soundDropCollect, 70);
                        
                        if (proj.object_index == o41_AcidDrop)
                        {
                            var tempJar = instance_create(x, y, o41_JarAcid);
                            scr41_ObjectCopy(tempJar, global.mmObj);
                            
                            with (tempJar)
                                instance_destroy();
                        }
                        
                        if (proj.object_index == o41_WaterDrop)
                        {
                            var tempJar = instance_create(x, y, o41_JarWater);
                            scr41_ObjectCopy(tempJar, global.mmObj);
                            
                            with (tempJar)
                                instance_destroy();
                        }
                        
                        if (proj.object_index == o41_HoneyDrop)
                        {
                            var tempJar = instance_create(x, y, o41_JarHoney);
                            scr41_ObjectCopy(tempJar, global.mmObj);
                            
                            with (tempJar)
                                instance_destroy();
                        }
                    }
                    else
                    {
                    }
                }
                else
                {
                    if (global.mmObj.category == CAT_CREATURE)
                    {
                        with (o41_Game)
                            scrSfx(soundEnemyDamage, 50);
                    }
                    else
                    {
                        with (o41_Game)
                            scrSfx(soundObjectDamage, 50);
                    }
                    
                    global.mmObj.hp -= proj.damage;
                    global.mmObj.hurtTimer = 16;
                }
            }
            else
            {
                scrSfx(o41_Game.soundEnemyInvulnerable, 50);
            }
            
            scrFFrame(8);
            
            with (proj)
                instance_destroy();
        }
        else if (proj.deflectable && global.mmUpgrades[UP_FLIP] && !onGround && !superSmall)
        {
            if (!alreadyFlipped)
            {
                with (o41_Game)
                    scrSfx(soundObjectRepel, 50);
                
                flipping = 5;
                flipTimer = 0;
                alreadyFlipped = true;
                scrFFrame(8);
                proj.deltaX *= -1;
                proj.deltaY *= -1;
                
                if (proj.deltaX == 0 && proj.gravityOn)
                    proj.deltaX = faceDirection * 3;
                
                proj.owner = id;
            }
        }
        else
        {
            if (proj.object_index == o41_AcidDrop && global.mmUpgrades[UP_IMMUNE])
            {
            }
            else
            {
                scr41_DamageMini(proj.damage);
            }
            
            with (proj)
                instance_destroy();
        }
    }
}

if (hurtTimer && o41_Game.state == o41_Game.STATE_PLAY)
{
    hurtTimer--;
    
    if (hurtTimer > 0)
        isFlickering = true;
}
else if (poisoned)
{
    isFlickering = true;
}
else
{
    isFlickering = false;
}

if (global.mmObj.hurtTimer)
    global.mmObj.hurtTimer--;

if (global.mmHP <= 0 && global.mmHPgain <= 0)
{
    muteBGM();
    
    with (o41_Game)
        scrSfx(soundMiniDie, 80);
    
    scr41_ObjectClear(global.mmObj);
    
    if (global.mmHP < 0)
        mmHP = 0;
    
    var die = instance_create(x, y, o41_DyingMini);
    die.image_xscale = faceDirection;
    o41_Game.futureState = o41_Game.STATE_GAME_OVER;
    instance_destroy();
}

if (global.mmObj.hp <= 0 && global.mmObj.on)
{
    var deadObj = scr41_ObjectThrow(global.mmObj, x + global.mmObj.shiftX, (y - 22) + global.mmObj.shiftY, 0, 0, faceDirection);
    
    with (deadObj)
    {
        owner = other.id;
        flying = false;
    }
    
    scr41_ObjectClear(global.mmObj);
}
