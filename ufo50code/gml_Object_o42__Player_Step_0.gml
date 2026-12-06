if (!verify(o42_Game))
    exit;

if (tKnockdownOffset > 0)
    tKnockdownOffset--;
else if (tKnockdownOffset < 0)
    tKnockdownOffset++;

if (hurt)
{
    if (hurt == 1)
    {
        disableMovement = true;
        disableSpecials = true;
        invincible = 48;
        
        if (onGround)
        {
            if ((deltaY >= 0 && GRAVITY > 0) || (deltaY <= 0 && GRAVITY < 0))
            {
                tKnockdownOffset = sign(GRAVITY) * 3;
                hurt = 2;
            }
        }
    }
    else
    {
        hurt++;
        
        if (hurt >= 48)
        {
            hurt = false;
            disableMovement = false;
            disableSpecials = false;
        }
        
        if (hp <= 0)
        {
            with (o42_Game)
            {
                if (mode == MODE_DRAFT && objective == OBJECTIVE_KO)
                {
                    teamIndex[other.fightID]++;
                    
                    if (teamIndex[other.fightID] < 3)
                        spawnTimer[other.fightID] = 32;
                }
            }
            
            var body = instance_create(x, y, o42_KOBody);
            
            with (body)
            {
                sprite_index = other.sprite_index;
                image_index = other.image_index;
                image_speed = 0;
                image_angle = other.spriteAngle;
                image_xscale = other.faceDirection;
                image_yscale = other.yFlip;
                fightID = other.fightID;
                depth = other.depth;
            }
            
            instance_destroy();
            exit;
        }
    }
}

if (justGotRing)
    justGotRing--;

if (invincible && !hurt)
    invincible--;

if (coolDownTimer)
    coolDownTimer--;

if (inMelee || specialMelee)
{
    meleeTime++;
}
else if (meleeTime)
{
    meleePeakTime = meleeTime;
    meleeTime = 0;
}

if (inMelee)
{
    disableMovement = true;
    disableSpecials = true;
    
    if ((deltaX == 0 && !VERTICAL_MELEE) || (deltaY >= 0 && VERTICAL_MELEE) || (abs(deltaX) < 1 && object_index == o42_Elevator && !VERTICAL_MELEE))
    {
        if (!VERTICAL_MELEE)
            deltaX = 0;
        
        if (dodged)
            meleeRecovery = MELEE_COOLDOWN / 2;
        else if (meleeHit)
            meleeRecovery = MELEE_COOLDOWN / 2;
        else
            meleeRecovery = MELEE_COOLDOWN;
        
        dodged = false;
        meleeHit = false;
        inMelee = false;
    }
}

if (meleeRecovery)
{
    disableMovement = true;
    disableSpecials = true;
    meleeRecovery--;
    
    if (meleeRecovery == 0)
    {
        wasBlocked = false;
        disableMovement = false;
        disableSpecials = false;
        tempSafeWeapon = -4;
        tempSafeExplosionFightID = -1;
    }
}

specialMeleeBlocked = false;
depth = 50;

if (controller == 0 && !disableAI)
    event_user(1);

event_inherited();
gravDir = GRAVITY / abs(GRAVITY);

if (!ignoreWalls)
{
    while (bboxBottom() >= o42_Game.BOTTOM_BOUNDARY)
    {
        y--;
        aY--;
    }
    
    while (bbox_top < o42_Game.TOP_BOUNDARY)
    {
        y++;
        aY++;
    }
    
    while (bbox_left < o42_Game.LEFT_BOUNDARY)
    {
        x++;
        aX++;
    }
    
    while (bboxRight() >= o42_Game.RIGHT_BOUNDARY)
    {
        x--;
        aX--;
    }
}

if (inBlock && !holdDown && !disableSpecials)
{
    inBlock = false;
    inCrouch = false;
}

inBlock = false;
inCrouch = false;

if (holdDown && !disableSpecials)
{
    if (!coolDownTimer && !inMelee && !specialMelee && !meleeRecovery && !hurt && !holdingBomb && !aiming && !charging && !deflecting && (grappleState != 2 || grappleAngle == 90))
    {
        inBlock = true;
        
        if (!o42_Game.BLOCK_AIR_MOVEMENT)
            inCrouch = true;
        else if (onGround)
            inCrouch = true;
        
        blockTime++;
    }
}

if (!inBlock)
    blockTime = 0;

if (fire1 && holdDown && !disableSpecials && !inMelee && !specialMelee && !meleeRecovery && !coolDownTimer && !hurt && (onGround || AIR_MELEE || inElevator || grappleState == 3) && !holdingBomb)
{
    if (onGround)
    {
        deltaY = 0;
        stopY = 0;
    }
    
    inMelee = true;
    disableMovement = true;
    disableSpecials = true;
    invincible = 0;
    gravityOn = true;
    ignoreFloor = false;
    ignoreWalls = false;
    inBlock = false;
    meleeHit = false;
    dodged = false;
    inElevator = false;
    jetting = false;
    aiming = false;
    grappleState = 0;
    scrJPlat_Accelerate(id, MELEE_SPEED, MELEE_Y * gravDir, faceDirection, false);
}
