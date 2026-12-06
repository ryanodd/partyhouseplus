if (!instance_exists(o13_Game))
    exit;

if (shootSoundTrig)
{
    with (o13_Game)
        scrSfx(soundGatlingGunShot, 80);
    
    shootSoundTrig = false;
}

if (alertSoundTrig)
{
    with (o13_Game)
        scrSfx(soundLawmanAlert, 75);
    
    alertSoundTrig = false;
}

if (autoPunchSoundTrig)
{
    with (o13_Game)
        scrSfx(soundCharacterPunch, 25);
    
    autoPunchSoundTrig = false;
}

var onGroundPrev = onGround;
var deltaYPrev = deltaY;
var alreadyDoubleJumpedPrev = alreadyDoubleJumped;

if (!instance_exists(o13_Game))
    exit;

if (frozen)
    exit;

if (controller != 0 && id == o13_Game.activeChar && hasHat && scr13_OffScreen(id) && y >= 0)
    exit;

if (controller == 0)
    HOLD_FOR_FLOAT = true;

if (controller > 0 && hp > 0 && !invincibleTimer && !dizzyTimer)
    AIR_RESISTANCE = 0.1;
else
    AIR_RESISTANCE = 0;

if (controller > 0)
    MOVE_SPEED = MOVE_SPEED_PLAYER;
else
    MOVE_SPEED = MOVE_SPEED_COMPUTER;

if (objIndex != -4 || punching)
    ALLOW_LADDER_CLIMBING = false;
else
    ALLOW_LADDER_CLIMBING = true;

if (powerUps[PU_JUMP])
    ALLOW_DOUBLE_JUMP = true;
else
    ALLOW_DOUBLE_JUMP = false;

if (jumping && ALLOW_DOUBLE_JUMP)
    JUMP_STRENGTH = JUMP_STRENGTH_HIGHER;
else
    JUMP_STRENGTH = JUMP_STRENGTH_NORMAL;

if (objIndex != -4 && objHeavy)
    JUMP_STRENGTH = JUMP_STRENGTH_LOWER;

if (objIndex != -4 && objFloaty && deltaY >= 0)
{
    GRAVITY = 0.04;
    TERMINAL_VELOCITY = 2;
}
else
{
    scr13_InitPhysics();
}

if (invincibleTimer)
    invincibleTimer--;

if (dizzyTimer && active)
{
    disableMovement = true;
    dizzyTimer--;
    
    if (dizzyTimer == 0)
        disableMovement = false;
}

var explode = instance_place(x, y, o13_Explosion);

if (explode != -4 && !invincibleTimer)
{
    scr13_TakeDamage(1, explode.blastDir * 3, -5);
    
    with (explode)
        instance_destroy();
}

if (y >= (room_height - 40))
{
    with (o13_Game)
        scrSfx(soundCharacterOnTracks, 80);
    
    var deadChar = instance_create(x, room_height - 40, o13_DeadCharacter);
    deadChar.sprite_index = sprite_index;
    deadChar.image_index = FRAME_DEAD;
    deadChar.image_xscale = faceDirection;
    
    if (team == 1)
    {
        o13_Game.stolenMoney -= abs(objHasMoney);
        o13_Game.outlawPerished = true;
    }
    
    if (controller != 0)
        scrFFrame(8);
    
    instance_destroy();
    exit;
}

scrJPlat_UpdateObject();

if (controller > 0)
{
    if (controller)
        scrGetInput(controller - 1);
    
    if (!disableMovement)
    {
        if (o13_Game.savePressUp)
        {
            pressUp = true;
            o13_Game.savePressUp = false;
        }
        
        if (o13_Game.saveFire1pressed)
        {
            fire1pressed = true;
            o13_Game.saveFire1pressed = false;
        }
        
        if (o13_Game.saveFire2pressed)
        {
            fire2pressed = true;
            o13_Game.saveFire2pressed = false;
        }
    }
    
    var saveController = controller;
    controller = 0;
    scrJPlat_UpdatePlayer();
    controller = saveController;
}
else
{
    scrInputClear();
    event_user(0);
    scrJPlat_UpdatePatroller();
    scrJPlat_UpdatePlayer();
}

if (!onLadder && grabbedLadder)
{
    grabbedLadder = false;
    faceDirection = preLadderFaceDirection;
}

if (onLadder && !grabbedLadder)
{
    grabbedLadder = true;
    preLadderFaceDirection = faceDirection;
}

if (ALLOW_DOUBLE_JUMP && jumping && !onGround && (onGround != onGroundPrev || alreadyDoubleJumped != alreadyDoubleJumpedPrev))
{
    with (o13_Game)
        scrSfx(soundSpecialJump, 20);
}

if (controller > 0 && onGround && onGround != onGroundPrev && deltaYPrev > 5)
{
    with (o13_Game)
        scrSfx(soundCharacterLand, 20);
}

if (objIndex != -4)
{
    if (objFloaty && deltaY > 0 && deltaYPrev <= 0)
    {
        with (o13_Game)
            scrSfx(soundChickenHover, 20);
    }
}

justStartedWalking = false;

if (stillTimer && deltaX != 0 && onGround && controller != 0)
    justStartedWalking = true;

if (deltaX == 0 && deltaY == 0)
    stillTimer++;
else
    stillTimer = 0;

var pu = instance_place(x, y, o13_PowerUp);

if (pu != -4 && hp > 0 && controller != 0)
{
    if ((pu.image_index != PU_AMMO && pu.image_index != PU_AMMO_SINGLE) || o13_Game.bulletSupply[team] < o13_Game.bulletMax)
    {
        if (pu.image_index == PU_AMMO || pu.image_index == PU_AMMO_SINGLE)
        {
            with (o13_Game)
                scrSfx(soundCollectAmmo, 60);
        }
        else
        {
            with (o13_Game)
                scrSfx(soundCollectPowerup, 60);
        }
        
        if (pu.image_index == PU_HP)
            hp = 2;
        
        if (pu.image_index == PU_DRAW && !powerUps[PU_DRAW])
            LOAD_TIME /= 3;
        
        if (pu.image_index == PU_AMMO)
            o13_Game.bulletSupply[team] = min(o13_Game.bulletSupply[team] + 3, o13_Game.bulletMax);
        
        if (pu.image_index == PU_AMMO_SINGLE)
            o13_Game.bulletSupply[team] = min(o13_Game.bulletSupply[team] + 1, o13_Game.bulletMax);
        
        powerUps[pu.image_index] = true;
        
        if ((pu.image_index == PU_AMMO || pu.image_index == PU_AMMO_SINGLE) && o13_Game.bulletSupply[team] == o13_Game.bulletMax)
            scr13_OnScreenMessage("maxed_out_bullets", 88);
        else
            scr13_OnScreenMessage("power_up_" + string(pu.image_index), 88);
        
        with (pu)
            instance_destroy();
    }
}

if (team == 1)
{
    var coin = instance_place(x, y, o13_Coin);
    
    if (coin != -4 && hp > 0)
    {
        with (o13_Game)
            scrSfx(soundCollectCoin, 70);
        
        o13_Game.stolenMoney++;
        
        with (coin)
            instance_destroy();
    }
}

if (instance_exists(o13_Horse) && team == 1 && hp > 0 && (!onGround || horseZone) && !ignoreFloor && !dizzyTimer)
{
    var distHorse = point_distance(x, y, o13_Horse.x + 32, o13_Horse.y + 24);
    
    if (distHorse <= 64)
    {
        muteBGM();
        
        if (!onGround)
            postRoll = true;
        else
            inRoll = true;
        
        inCrouch = true;
        gravityOn = false;
        disableMovement = true;
        horseZone = true;
        ignoreWalls = true;
        var ang = point_direction(x, y, o13_Horse.x + 32, o13_Horse.y + 24);
        var pickupInTheWay = instance_place(x + (4 * dcos(ang)), y - (4 * dsin(ang)), o13__Pickup);
        
        with (pickupInTheWay)
            instance_destroy();
        
        scrJPlat_Accelerate(id, 4 * dcos(ang), -4 * dsin(ang), false, false);
        scr13_FreezeFrame(16, id, false);
    }
    
    if (distHorse <= 8)
    {
        with (o13_Horse)
        {
            riderSprite[riderIndex] = other.sprite_index;
            
            if (other.objSprite != -4)
                objectSprite = other.objSprite;
            
            riderIndex++;
        }
        
        o13_Game.stolenMoney += abs(objHasMoney);
        instance_destroy();
        exit;
    }
}

if (hp <= 0)
    disableMovement = true;

if (fireTimer)
{
    disableMovement = true;
    fireTimer--;
    
    if (fireTimer == 0)
    {
        if (active)
            disableMovement = false;
    }
}

if (loading && active)
{
    if (holdUp || loadTimer >= (LOAD_TIME - 8))
    {
        loadTimer++;
        disableMovement = true;
        
        if (loadTimer == (LOAD_TIME - 24))
        {
            with (o13_Game)
                scrSfx(soundGunLoadA, 50);
        }
        
        if (loadTimer == (LOAD_TIME - 8))
        {
            with (o13_Game)
                scrSfx(soundGunLoadB, 50);
        }
        
        if (instance_exists(o13_Game) && o13_Game.bulletSupply[team] == 0)
        {
            loading = false;
            disableMovement = false;
            scr13_OnScreenMessage("out_of_bullets", 88);
        }
        else if (loadTimer >= LOAD_TIME)
        {
            if (instance_exists(o13_Game) && o13_Game.bulletSupply[team] > 0)
            {
                loaded = true;
                bullets = 1;
                loading = false;
                loadAimDelay = 24;
                disableMovement = false;
                o13_Game.bulletSupply[team]--;
            }
        }
    }
    else
    {
        loading = false;
        loadTimer = 0;
        loadAimDelay = 0;
        disableMovement = false;
    }
}

if (loadAimDelay)
    loadAimDelay--;

if (inRoll)
{
    disableMovement = true;
    
    if (active && (fire2 || abs(x - scrQuantize(x, 8)) >= 1.6))
        scrJPlat_Accelerate(id, 1.6, 0, faceDirection, 1);
    
    if (deltaX > 1.6)
        deltaX = 1.6;
    
    if (deltaX < -1.6)
        deltaX = -1.6;
    
    if (!active || fire1 || (!fire2 && abs(x - scrQuantize(x, 8)) < 1.6) || (!fire2 && faceDirection == RIGHT && touchRight) || (!fire2 && faceDirection == LEFT && touchLeft))
    {
        if (holdDown)
            deltaX = 0;
        
        inRoll = false;
        
        if (!onGround)
            postRoll = true;
        
        disableMovement = false;
        var quantizedX = scrQuantize(x, 8);
        
        if (!instance_place(quantizedX, y, oJPlat___Wall))
        {
            x = quantizedX;
            aX = x;
        }
    }
    
    if (onGround)
        rollCoyoteTime = 4;
    
    if (!onGround && rollCoyoteTime)
    {
        rollCoyoteTime--;
        deltaY = 0;
    }
}

if (onGround && postRoll)
    postRoll = false;

if (onLadder)
{
    var opponent = instance_place(x, y, o13__Character);
    
    if (opponent != -4)
    {
        if (opponent.team != team && opponent.onLadder)
        {
            with (opponent)
                scr13_TakeDamage(0, 0, 0);
            
            var powX = true_round((x + (faceDirection * 12) + opponent.x) / 2);
            var powY = true_round(((y - 12) + (16 * inCrouch) + (opponent.y - 8)) / 2);
            var fx = scrFX(s13_Pow, 0.5, powX, powY);
            
            with (fx)
            {
                image_index = 1;
                depth = 35;
            }
            
            scr13_FreezeFrame(24, -4, false);
        }
    }
}

if (punching && onGround)
    deltaX = 0;

if (punching)
    faceDirection = punchDir;
else
    punchDir = faceDirection;

var extendedFistFrame = FRAME_PUNCH2;

if (inCrouch)
{
    extendedFistFrame += PUNCH_CROUCH_SHIFT;
    
    if (punchDown)
        extendedFistFrame = FRAME_CROUCH_PUNCH_DOWN;
    else if (punchUp)
        extendedFistFrame = FRAME_CROUCH_PUNCH_UP;
}
else if (punchDown)
{
    extendedFistFrame = FRAME_PUNCH_DOWN;
}
else if (punchUp)
{
    extendedFistFrame = FRAME_PUNCH_UP;
}

if (punching && image_index == extendedFistFrame && !punched)
{
    var hitChar = scr13_PunchCheck(o13__Character);
    
    if (instance_exists(hitChar))
    {
        if (hitChar.objIndex != -4 && abs(bbox_top - hitChar.bbox_top) < 16)
        {
            punched = true;
            
            if (hitChar.objTriggerable)
            {
                with (hitChar)
                    scr13_ObjectTrigger(objIndex, other.id, 0);
            }
            
            hitChar.objHP--;
            var powX = true_round((x + (faceDirection * 12) + hitChar.x) / 2);
            var powY = true_round(((y - 12) + (16 * inCrouch) + (hitChar.bbox_top + 8)) / 2);
            var fx = scrFX(s13_Pow, 0.5, powX, powY);
            
            with (fx)
            {
                image_index = 1;
                depth = 35;
            }
        }
        else
        {
            with (o13_Game)
                scrSfx(soundStunCharacter, 60);
            
            punched = true;
            var launchX, launchY;
            
            if (!inCrouch)
            {
                launchX = 5.5;
                launchY = 0;
            }
            else
            {
                launchX = 2.5;
                launchY = -5;
            }
            
            if (!powerUps[PU_PUNCH])
            {
                with (hitChar)
                    scr13_TakeDamage(0, other.faceDirection * launchX, launchY);
            }
            else
            {
                with (o13_Game)
                    scrSfx(soundCharacterDie, 80);
                
                with (hitChar)
                    scr13_TakeDamage(1, other.faceDirection * launchX, launchY);
            }
            
            var powX = true_round((x + (faceDirection * 12) + hitChar.x) / 2);
            var powY = true_round(((y - 12) + (16 * inCrouch) + (hitChar.y - 8)) / 2);
            var fx = scrFX(s13_Pow, 0.5, powX, powY);
            
            with (fx)
            {
                image_index = 1;
                depth = 30;
            }
            
            depth = 29;
            
            with (hitChar)
                depth = 31;
            
            if (instance_exists(o13_Game.activeChar) && id != o13_Game.activeChar)
                scr13_FreezeFrame(32, -4, true);
            else
                scr13_FreezeFrame(24, -4, false);
        }
    }
    
    var hitPickup = scr13_PunchCheck(o13__Pickup);
    
    if (instance_exists(hitPickup))
    {
        if (hitPickup.objTriggerable)
        {
            with (hitPickup)
                scr13_ObjectTrigger(objIndex, other.id, 0);
            
            punched = true;
        }
        else if (hitPickup.objPunchable)
        {
            punched = true;
            
            if (!powerUps[PU_PUNCH])
                hitPickup.objHP--;
            else
                hitPickup.objHP = 0;
            
            var flying = instance_create(hitPickup.x, hitPickup.y, o13__Thrown);
            scr13_ObjectCopy(hitPickup, flying);
            
            with (hitPickup)
                instance_destroy();
            
            if (inCrouch)
                scrJPlat_Accelerate(flying, 3, -4, faceDirection, 0);
            else
                scrJPlat_Accelerate(flying, 5.5, 0, faceDirection, 0);
            
            flying.thrower = id;
        }
        else
        {
            punched = true;
            hitPickup.objHP--;
            
            if (powerUps[PU_PUNCH])
                hitPickup.objHP = 0;
            
            hitPickup.invincibleTimer = 24;
            
            if (!hitPickup.invincible)
                hitPickup.isFlickering = true;
            else
                hitPickup.tInvincibleHit = 5;
            
            if (hitPickup.objHP > 0)
            {
                with (o13_Game)
                    scrSfx(soundIndestructibleish, 50);
            }
            
            hitPickup.objHasMoney = -abs(hitPickup.objHasMoney);
        }
    }
    
    var hitSwitch = scr13_PunchCheck(o13_SwitchWall);
    
    if (instance_exists(hitSwitch))
    {
        punched = true;
        
        with (hitSwitch)
            scr13_ObjectTrigger(o13_Switch, other.id, 0);
    }
    
    var hitWall = scr13_PunchCheck(o13__Destructible);
    
    if (instance_exists(hitWall))
    {
        if (!hitWall.isFlickering)
        {
            punched = true;
            hitWall.hp--;
            
            if (powerUps[PU_PUNCH])
                hitWall.hp = 0;
            
            hitWall.invincibleTimer = 24;
            
            if (!hitWall.invincible)
                hitWall.isFlickering = true;
            else
                hitWall.tInvincibleHit = 5;
            
            if (hitWall.hp > 0)
            {
                if (hitWall.invincible)
                {
                    with (o13_Game)
                        scrSfx(soundIndestructibleish, 50);
                }
                else
                {
                    with (o13_Game)
                        scrSfx(soundWallDamage[scrIRandomRange(0, 4)], 50);
                }
            }
            else
            {
                with (o13_Game)
                    scrSfx(soundWallBreak[scrIRandomRange(0, 4)], 50);
            }
        }
    }
}

if (punching && animationTimer >= PUNCH_TIME)
{
    punching = false;
    punched = false;
    punchDown = false;
}

if (pushing)
{
    var blockStillThere = true;
    
    if (scr13_PushCheck(0, 0, faceDirection, o13__Pickup) != pushBlock)
        blockStillThere = false;
    
    var intoWall = false;
    var intoChar = false;
    
    with (pushBlock)
    {
        if (scr13_PushCheck(-other.faceDirection, 0, other.faceDirection, oJPlat___Wall))
            intoWall = true;
        
        if (scr13_PushCheck(-other.faceDirection, 0, other.faceDirection, o13__Character))
            intoChar = true;
    }
    
    solidOnTopCheck = scr13_PushCheck(-other.faceDirection, -16, faceDirection, oJPlat___Wall);
    
    if (blockStillThere && !intoWall && !intoChar && instance_exists(pushBlock) && !instance_exists(solidOnTopCheck))
    {
        if (abs(pushTimer) == PUSH_TIME)
        {
            with (o13_Game)
                scrSfx(soundObjectPush, 40);
        }
        
        disableMovement = true;
        
        if (abs(pushTimer) < (PUSH_TIME + 16))
        {
            pushTimer += faceDirection;
            pushBlock.x += faceDirection;
            x += faceDirection;
            aX = x;
        }
        else
        {
            disableMovement = false;
            pushing = false;
            pushTimer = 0;
            pushBlock = -4;
        }
    }
    else
    {
        disableMovement = false;
        pushing = false;
        pushTimer = 0;
        pushBlock = -4;
    }
}

if (objHP <= 0)
{
    var obj = instance_create(bbox_left - 4, bbox_top, o13__Thrown);
    scr13_ObjectCopy(id, obj);
    scr13_ObjectClear();
    
    with (obj)
        scr13_DestroyObject();
    
    scr13_FreezeFrame(24, -4, false);
    
    if (controller > 0)
        scr13_CameraGotoAction(x, y);
    
    hiddenInObj = false;
    hideTimer = 0;
}

if (disableMovement)
    exit;

if (inCrouch && fire2 && !inRoll && !punching && o13_Game.turnTimer > 0 && !fire1)
{
    with (o13_Game)
        scrSfx(soundCharacterRoll, 20);
    
    inRoll = true;
    disableMovement = true;
    scrJPlat_Accelerate(id, 1.6, 0, faceDirection, 1);
}

if (fire1pressed && objIndex != -4 && !inCrouch)
{
    with (o13_Game)
        scrSfx(soundObjectThrow, 30);
    
    while (jumping && collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_top + 1, oJPlat___Wall, false, true))
    {
        y++;
        aY = y;
    }
    
    if (objIndex == o13_GatlingGun && !objArmed)
        scr13_ObjectTrigger(objIndex, id, 0);
    
    scr13_ThrowObject();
    exit;
}

var pickup = collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom + 4, o13__Pickup, 0, 0);

if (pickup != -4 && fire1pressed && holdDown && scr13_HandsFree())
{
    with (o13_Game)
        scrSfx(soundObjectLift, 30);
    
    scrFFrame(8);
    y += 16;
    aY += 16;
    scr13_ObjectCopy(pickup, id);
    objTeam = team;
    
    if (objIndex == o13_GatlingGun && !objArmed)
        scr13_ObjectTrigger(objIndex, id, 1);
    
    if (team == 1)
        o13_Game.stolenMoney += abs(objHasMoney);
    
    with (pickup)
        instance_destroy();
    
    crouchMode = false;
    exit;
}

if (fire1pressed && objIndex != -4 && holdDown)
{
    if (onGround || collision_rectangle(bbox_left - 4, bbox_bottom + 1, bbox_right + 4, bbox_bottom + 16, oJPlat___Wall, false, true))
    {
        with (o13_Game)
            scrSfx(soundObjectLand, 30);
        
        y -= 16;
        aY = y;
        
        if (objIndex == o13_GatlingGun && !objArmed)
            scr13_ObjectTrigger(objIndex, id, 0);
        
        var putDown = instance_create(x - 8, y + 8, objIndex);
        scr13_ObjectCopy(id, putDown);
        putDown.x = scrQuantize(putDown.x, 8);
        putDown.aX = putDown.x;
        scrJPlat_ObjectExitWall(putDown, true);
        putDown.objFaceDirection = faceDirection;
        scr13_ObjectClear();
        
        with (putDown)
        {
            var overlapping = instance_place(x, y, o13_Officer);
            
            if (overlapping == -4)
                overlapping = instance_place(x, y, o13_Robber);
            
            if (overlapping == -4)
                overlapping = instance_place(x, y, o13__Collectable);
            
            if (overlapping != -4)
            {
                var nonSolid = instance_create(x, y, o13__Thrown);
                scr13_ObjectCopy(putDown, nonSolid);
                instance_destroy();
            }
        }
        
        crouchMode = false;
        exit;
    }
}

if (fire1pressed && punching)
    punchQueued = true;

if (scr13_HandsFree() && !invincibleTimer && !holdUp)
{
    if (fire1pressed || punchQueued)
    {
        with (o13_Game)
            scrSfx(soundCharacterPunch, 25);
        
        punching = true;
        animationTimer = 0;
        punchQueued = false;
        punchDown = false;
        punchUp = false;
        punchDir = faceDirection;
        var target = scr13_PunchCheck(o13__Character);
        
        if (!instance_exists(target))
            target = scr13_PunchCheck(o13__Pickup);
        
        if (!instance_exists(target))
            target = scr13_PunchCheck(o13__Destructible);
        
        var targetInvincible = false;
        
        if (instance_exists(target))
            targetInvincible = target.invincible;
        
        if (powerUps[PU_PUNCH])
            targetInvincible = false;
        
        punchUp = true;
        var targetUp = scr13_PunchCheck(o13__Character);
        
        if (!instance_exists(targetUp))
            targetUp = scr13_PunchCheck(o13__Pickup);
        
        if (!instance_exists(targetUp))
            targetUp = scr13_PunchCheck(o13__Destructible);
        
        punchUp = false;
        var targetUpInvincible = false;
        
        if (instance_exists(targetUp))
            targetUpInvincible = targetUp.invincible;
        
        if (powerUps[PU_PUNCH])
            targetUpInvincible = false;
        
        punchDown = true;
        var targetDown = scr13_PunchCheck(o13__Character);
        
        if (!instance_exists(targetDown))
            targetDown = scr13_PunchCheck(o13__Pickup);
        
        if (!instance_exists(targetDown))
            targetDown = scr13_PunchCheck(o13__Destructible);
        
        punchDown = false;
        var targetDownInvincible = false;
        
        if (instance_exists(targetDown))
            targetDownInvincible = targetDown.invincible;
        
        if (powerUps[PU_PUNCH])
            targetDownInvincible = false;
        
        if (!inCrouch || !touchCeiling)
        {
            if (instance_exists(target) && !targetInvincible)
            {
            }
            else if (instance_exists(targetDown) && !targetDownInvincible)
            {
                punchDown = true;
            }
            else if (instance_exists(targetUp) && !targetUpInvincible)
            {
                punchUp = true;
            }
            else if (instance_exists(target))
            {
            }
            else if (instance_exists(targetDown))
            {
                punchDown = true;
            }
            else if (instance_exists(targetUp))
            {
                punchUp = true;
            }
            else
            {
            }
        }
        else if (instance_exists(target) && !targetInvincible)
        {
        }
        else if (instance_exists(targetUp) && !targetUpInvincible)
        {
            punchUp = true;
        }
        else if (instance_exists(targetDown) && !targetDownInvincible)
        {
            punchDown = true;
        }
        else if (instance_exists(target))
        {
        }
        else if (instance_exists(targetUp))
        {
            punchUp = true;
        }
        else if (instance_exists(targetDown))
        {
            punchDown = true;
        }
        else
        {
        }
    }
}

if (!loaded && scr13_HandsFree() && !loading && !postLadderTimer)
{
    if (onGround && holdUp && o13_Game.turnTimer > 0 && !instance_position(x, (bboxBottom() - 1) + ADDITIONAL_HEIGHT, oJPlat_Ladder) && !instance_position(x - LADDER_GRACE_PIXELS, (bboxBottom() - 1) + ADDITIONAL_HEIGHT, oJPlat_Ladder) && !instance_position(x + LADDER_GRACE_PIXELS, (bboxBottom() - 1) + ADDITIONAL_HEIGHT, oJPlat_Ladder))
    {
        if (o13_Game.bulletSupply[team] > 0 && hasGun)
        {
            loading = true;
            disableMovement = true;
            loadTimer = 0;
            deltaX = 0;
        }
        else if (pressUp)
        {
            with (o13_Game)
                scrSfx(soundNoAmmo, 30);
            
            if (hasGun)
                scr13_OnScreenMessage("out_of_bullets", 88);
            else
                scr13_OnScreenMessage("no_gun", 88);
        }
    }
}

var blockCheck = scr13_PushCheck(0, 0, faceDirection, o13__Pickup);
var solidOnTopCheck = scr13_PushCheck(0, -16, faceDirection, oJPlat___Wall);

if (instance_exists(blockCheck) && !instance_exists(solidOnTopCheck) && (holdRight || holdLeft) && onGround && !inCrouch && scr13_HandsFree())
{
    if (pushTimer > 0 && holdLeft)
        pushTimer = 0;
    
    if (pushTimer < 0 && holdRight)
        pushTimer = 0;
    
    pushTimer += faceDirection;
    
    if (abs(pushTimer) >= PUSH_TIME)
    {
        pushBlock = blockCheck;
        pushing = true;
        
        with (pushBlock)
        {
            if (objBiDirectional)
                objFaceDirection = other.faceDirection;
        }
    }
}
else
{
    pushTimer = 0;
}

scr13_SetAimAngle();

if (scr13_ReadyToShoot() && fire1pressed && (onGround || !holdDown))
    scr13_Fire(x + xF, y + yF, angleF, 8, powerUps[PU_EXPLODE], 1, false);

if (objIndex != -4 && objHidesPlayer && (inCrouch || postRoll) && holdDown)
{
    hideTimer++;
    
    if (hideTimer == 24)
    {
        with (o13_Game)
            scrSfx(soundObjectHideIn, 40);
    }
    
    if (hideTimer >= 24)
        hiddenInObj = true;
}
else if (hiddenInObj && !touchCeiling)
{
    hideTimer = 0;
    hiddenInObj = false;
    inCrouch = true;
}
else
{
    hideTimer = 0;
}
