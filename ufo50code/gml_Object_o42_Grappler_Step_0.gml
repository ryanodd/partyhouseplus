scrInputClear();

if (!verify(o42_Game))
    exit;

if (disableAll)
    exit;

if (!grappleState)
    firstSwing = false;
else if (firstSwing && !coolDownTimer)
    specialMelee = true;
else
    specialMelee = false;

swingSpeed = 270 / hookLength;

if (swingSpeed > 5)
    swingSpeed = 5;

releaseSpeedX = 0.06 * hookLength;

if (releaseSpeedX < 3)
    releaseSpeedX = 3;

if (releaseSpeedX > 6)
    releaseSpeedX = 6;

if (grappleState >= 2)
{
    var movingPlat = instance_position(grappleX, grappleY, o42_PlatformMoving);
    
    if (verify(movingPlat))
    {
        x += movingPlat.deltaX;
        aX += movingPlat.deltaX;
        grappleX += movingPlat.deltaX;
    }
}

event_inherited();

if (!inMelee)
{
    meleeSfxTrig = false;
}
else if (!meleeSfxTrig)
{
    scrSfx(o42_Game.soundGrapplerMelee, 30);
    meleeSfxTrig = true;
}

if (!meleeRecovery || !onGround)
{
    meleeRecoverySfxTrig = false;
}
else if (!meleeRecoverySfxTrig)
{
    scrSfx(o42_Game.soundMeleeRecovery, 30);
    meleeRecoverySfxTrig = true;
}

var DIAGONAL = 0;
var STRAIGHT_UP = 1;
var throwAngle;

if (holdUp && !holdLeft && !holdRight)
    throwAngle = STRAIGHT_UP;
else
    throwAngle = DIAGONAL;

if (fire2pressed && throwAngle == DIAGONAL && !holdDown && !inBlock && !disableSpecials && !grappleState)
{
    if (faceDirection == RIGHT)
    {
        grappleX = x + DELTA_X_RIGHT;
        grappleY = y + DELTA_Y_RIGHT;
        gDeltaX = DELTA_X_RIGHT;
        gDeltaY = DELTA_Y_RIGHT;
        grappleAngle = 45;
    }
    else
    {
        grappleX = x + DELTA_X_LEFT;
        grappleY = y + DELTA_Y_LEFT;
        gDeltaX = DELTA_X_LEFT;
        gDeltaY = DELTA_Y_LEFT;
        grappleAngle = 135;
    }
    
    grappleState = 1;
    swingDirection = faceDirection;
}
else if (fire2pressed && throwAngle == STRAIGHT_UP && !holdDown && !inBlock && !disableSpecials && !grappleState)
{
    grappleAngle = 90;
    
    if (faceDirection == RIGHT)
    {
        grappleX = x + DELTA_X_UP_RIGHT;
        grappleY = y + DELTA_Y_UP_RIGHT;
        gDeltaX = DELTA_X_UP_RIGHT;
        gDeltaY = DELTA_Y_UP_RIGHT;
    }
    else
    {
        grappleX = x + DELTA_X_UP_LEFT;
        grappleY = y + DELTA_Y_UP_LEFT;
        gDeltaX = DELTA_X_UP_LEFT;
        gDeltaY = DELTA_Y_UP_LEFT;
    }
    
    grappleState = 1;
    swingDirection = 0;
}

if (grappleState == 1)
{
    disableMovement = true;
    var GRAPPLE_SPEED;
    
    if (grappleAngle == 90)
        GRAPPLE_SPEED = GRAPPLE_SPEED_UP;
    else
        GRAPPLE_SPEED = GRAPPLE_SPEED_ANGLE;
    
    grappleX += (GRAPPLE_SPEED * dcos(grappleAngle));
    grappleY -= (GRAPPLE_SPEED * dsin(grappleAngle));
    hookLength = distance_to_point(grappleX, grappleY);
    
    if (hookLength >= MIN_HOOK_LENGTH)
    {
        var topWall = collision_line(grappleX, grappleY, grappleX - (GRAPPLE_SPEED * dcos(grappleAngle)), grappleY + (GRAPPLE_SPEED * dsin(grappleAngle)), o42_Ceiling, 0, 1);
        var sideWall = collision_line(grappleX, grappleY, grappleX - (GRAPPLE_SPEED * dcos(grappleAngle)), grappleY + (GRAPPLE_SPEED * dsin(grappleAngle)), oJPlat___Wall, 0, 1);
        var plat = collision_line(grappleX, grappleY, grappleX - (GRAPPLE_SPEED * dcos(grappleAngle)), grappleY + (GRAPPLE_SPEED * dsin(grappleAngle)), oJPlat____Floor, 0, 1);
        
        if (verify(topWall))
        {
            grappleState = 2;
            grappleY = bboxBottom(topWall);
        }
        else if (verify(sideWall))
        {
            grappleState = 0;
            disableMovement = false;
        }
        else if (verify(plat))
        {
            if (plat.y < 160)
            {
                grappleState = 2;
                grappleY = bboxBottom(plat);
            }
        }
        
        if (grappleState == 2)
        {
            deltaX = 0;
            deltaY = 0;
            releaseTrigger = false;
            
            if (grappleX < (o42_Game.LEFT_BOUNDARY + 12))
                grappleX = o42_Game.LEFT_BOUNDARY + 12;
            
            if (grappleX > (o42_Game.RIGHT_BOUNDARY - 12))
                grappleX = o42_Game.RIGHT_BOUNDARY - 12;
            
            startingHookLength = distance_to_point(grappleX, grappleY);
            
            if (swingDirection != 0)
                firstSwing = true;
            else
                firstSwing = false;
            
            if (!firstSwing)
                scrSfx(o42_Game.soundGrapplerAscend, 20);
            else
                scrSfx(o42_Game.soundGrapplerMelee, 30);
        }
    }
    
    if (hookLength > MAX_HOOK_LENGTH)
    {
        grappleState = 0;
        disableMovement = false;
    }
}

if (grappleState == 2)
{
    if (faceDirection == RIGHT && grappleAngle >= 75)
    {
        gDeltaX = DELTA_X_UP_RIGHT;
        gDeltaY = DELTA_Y_UP_RIGHT;
    }
    else if (faceDirection == LEFT && grappleAngle <= 105)
    {
        gDeltaX = DELTA_X_UP_LEFT;
        gDeltaY = DELTA_Y_UP_LEFT;
    }
    else if (faceDirection == RIGHT)
    {
        gDeltaX = DELTA_X_RIGHT;
        gDeltaY = DELTA_Y_RIGHT;
    }
    else if (faceDirection == LEFT)
    {
        gDeltaX = DELTA_X_LEFT;
        gDeltaY = DELTA_Y_LEFT;
    }
    
    disableMovement = true;
    gravityOn = false;
    ignoreFloor = true;
    ignoreWalls = true;
    
    repeat (2)
    {
        while (instance_place(x, y, o42_Floor) && hookLength > MIN_HOOK_LENGTH)
        {
            hookLength--;
            
            if (hookLength < MIN_HOOK_LENGTH)
                hookLength = MIN_HOOK_LENGTH;
            
            aX = grappleX - (hookLength * dcos(grappleAngle)) - gDeltaX;
            aY = (grappleY + (hookLength * dsin(grappleAngle))) - gDeltaY;
            x = round(aX);
            y = round(aY);
        }
        
        var _loopEscape = 0;
        
        while (instance_place(x, y, o42_Wall) && hookLength > MIN_HOOK_LENGTH)
        {
            firstSwing = false;
            
            if (grappleAngle > 90)
            {
                grappleAngle -= 5;
                swingDirection = LEFT;
            }
            else if (grappleAngle < 90)
            {
                grappleAngle += 5;
                swingDirection = RIGHT;
            }
            
            aX = grappleX - (hookLength * dcos(grappleAngle)) - gDeltaX;
            aY = (grappleY + (hookLength * dsin(grappleAngle))) - gDeltaY;
            x = round(aX);
            y = round(aY);
            
            if (_loopEscape++ >= 24)
                break;
        }
    }
    
    if (fire2pressed && specialMelee && grappleAngle > 30 && grappleAngle < 150)
    {
        fire2pressed = false;
        releaseTrigger = true;
    }
    
    if (releaseTrigger && (grappleAngle <= 30 || grappleAngle >= 150))
        fire2pressed = true;
    
    if (fire2pressed && !disableSpecials)
    {
        if (swingDirection == RIGHT && firstSwing)
            releaseX = releaseSpeedX * swingDirection;
        else if (swingDirection == LEFT && firstSwing)
            releaseX = releaseSpeedX * swingDirection;
        else if (swingDirection == RIGHT && grappleAngle >= 90 && grappleAngle < 150)
            releaseX = releaseSpeedX * swingDirection;
        else if (swingDirection == LEFT && grappleAngle <= 90 && grappleAngle > 30)
            releaseX = releaseSpeedX * swingDirection;
        else if (grappleAngle >= 150)
            releaseX = abs(releaseSpeedX * swingDirection);
        else if (grappleAngle <= 30)
            releaseX = -abs(releaseSpeedX * swingDirection);
        else
            releaseX = 0;
        
        if (holdUp)
            releaseY = -(JUMP_STRENGTH + RELEASE_SPEED_Y);
        else if (holdDown)
            releaseY = 0;
        else
            releaseY = -JUMP_STRENGTH;
        
        scrJPlat_Accelerate(id, releaseX, releaseY, 0, 0);
        disableMovement = false;
        scr42_RestoreNormal();
        firstSwing = false;
        specialMelee = false;
        meleeHit = false;
        dodged = false;
        tempSafeWeapon = -4;
        tempSafeExplosionFightID = -1;
        exit;
    }
    
    if (hookLength > MIN_HOOK_LENGTH)
    {
        grappleAngle += (swingSpeed * swingDirection);
        
        if (grappleAngle >= 150)
        {
            swingDirection = LEFT;
            firstSwing = false;
        }
        
        if (grappleAngle <= 30)
        {
            swingDirection = RIGHT;
            firstSwing = false;
        }
    }
    
    if (!firstSwing)
    {
        hookLength -= PULL_SPEED;
        
        if (!swingDirection)
            hookLength -= PULL_SPEED;
        
        if (hookLength < MIN_HOOK_LENGTH)
        {
            hookLength = MIN_HOOK_LENGTH;
            grappleAngle = 90;
        }
    }
    
    aX = grappleX - (hookLength * dcos(grappleAngle)) - gDeltaX;
    aY = (grappleY + (hookLength * dsin(grappleAngle))) - gDeltaY;
    
    if (hookLength == MIN_HOOK_LENGTH)
    {
        grappleState = 3;
        grappleAngle = 90;
    }
}

if (grappleState == 3)
{
    disableMovement = true;
    gravityOn = false;
    ignoreFloor = true;
    ignoreWalls = true;
    
    if (!disableSpecials)
    {
        if (holdRight)
            faceDirection = RIGHT;
        
        if (holdLeft)
            faceDirection = LEFT;
    }
    
    if (faceDirection == RIGHT)
    {
        gDeltaX = DELTA_X_UP_RIGHT;
        gDeltaY = DELTA_Y_UP_RIGHT;
    }
    else if (faceDirection == LEFT)
    {
        gDeltaX = DELTA_X_UP_LEFT;
        gDeltaY = DELTA_Y_UP_LEFT;
    }
    
    if (hookLength < MIN_HOOK_LENGTH)
        hookLength = MIN_HOOK_LENGTH;
    
    if (hookLength > MAX_HOOK_LENGTH)
        hookLength = MAX_HOOK_LENGTH;
    
    aX = grappleX - (hookLength * dcos(grappleAngle)) - gDeltaX;
    aY = (grappleY + (hookLength * dsin(grappleAngle))) - gDeltaY;
    
    if (fire2pressed && !disableSpecials)
    {
        disableMovement = false;
        scr42_RestoreNormal();
        firstSwing = false;
        specialMelee = false;
        meleeHit = false;
        dodged = false;
        tempSafeWeapon = -4;
        tempSafeExplosionFightID = -1;
        
        if (!holdDown)
            scrJPlat_Accelerate(id, 0, -JUMP_STRENGTH, faceDirection, 0);
    }
}

var rangExists = false;

with (o42_Boomerang)
{
    if (fightID == other.fightID)
    {
        if (!deflected || !o42_Game.FASTER_WEAPONS)
            rangExists = true;
    }
}

if (fire1 && !rangExists && !disableSpecials && !inBlock && !coolDownTimer && (!specialMelee || firstSwing) && grappleState != 1)
{
    scrSfx(o42_Game.soundGrapplerAttack, 40);
    
    if (firstSwing)
    {
        firstSwing = false;
        specialMelee = false;
    }
    
    coolDownTimer = 24;
    invincible = 0;
    var rang = instance_create(x + (8 * faceDirection), y, o42_Boomerang);
    
    if (verify(rang))
    {
        scrJPlat_ObjectExitWall(rang, true);
        rang.fightID = fightID;
        rang.harm = rang.HARM_OTHER;
        rang.deltaX = rang.MOVE_SPEED * faceDirection;
        rang.faceDirection = faceDirection;
        
        if (faceDirection == RIGHT)
            rang.moveDir = 0;
        else if (faceDirection == LEFT)
            rang.moveDir = 180;
        
        if (holdUp && faceDirection == RIGHT)
            rang.rotDir = rang.COUNTERWISE;
        else if (faceDirection == RIGHT)
            rang.rotDir = rang.CLOCKWISE;
        else if (holdUp && faceDirection == LEFT)
            rang.rotDir = rang.CLOCKWISE;
        else if (faceDirection == LEFT)
            rang.rotDir = rang.COUNTERWISE;
        
        rang.spinDir = rang.rotDir;
        
        if (holdUp)
            rang.timer = 10;
        
        if (o42_Game.alt[fightID])
            rang.sprite_index = s42_BoomerangAlt;
    }
}
