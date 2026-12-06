scrInputClear();

if (!verify(o42_Game))
    exit;

if (disableAll)
    exit;

if (launched && onGround && deltaY >= 0)
    launched = false;

if (launched && abs(deltaX) <= 1.5)
    launched = false;

if (launched)
    AIR_MOVE_SPEED = AIR_MOVE_SPEED_LAUNCH;
else
    AIR_MOVE_SPEED = AIR_MOVE_SPEED_NORMAL;

if (specialMelee && deltaY >= 0)
{
    specialMelee = false;
    dodged = false;
    meleeHit = false;
}

event_inherited();

if (!inMelee)
{
    meleeSfxTrig = false;
}
else if (!meleeSfxTrig)
{
    scrSfx(o42_Game.soundChargerMelee, 30);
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

if (fire2 && !charging && !inBlock)
{
    charging = true;
    chargeTimer = 0;
}

if (charging)
{
    disableMovement = true;
    chargeTimer++;
    
    if (chargeTimer > CHARGE_MAX)
        chargeTimer = CHARGE_MAX;
}

if (!fire2 && charging && disableSpecials)
{
    charging = false;
    chargeTimer = 0;
    
    if (!hurt && o42_Game.state == o42_Game.STATE_PLAY)
        disableMovement = false;
}

if (holdDown && charging && !disableSpecials)
{
    charging = false;
    chargeTimer = 0;
    
    if (!hurt && o42_Game.state == o42_Game.STATE_PLAY)
        disableMovement = false;
}

if ((!fire2 && deltaX != 0) || blockTime >= 12)
    chargeTimer = 0;

if (!fire2 && charging && !inBlock && !disableSpecials && onGround)
{
    var jumpStrength = MIN_JUMP_STRENGTH + ((chargeTimer / CHARGE_MAX) * (MAX_JUMP_STRENGTH - MIN_JUMP_STRENGTH));
    scrJPlat_Accelerate(id, 0, -jumpStrength, 0, 0);
    var jumpX = MIN_JUMP_X + ((chargeTimer / CHARGE_MAX) * (MAX_JUMP_X - MIN_JUMP_X));
    
    if (holdLeft)
        deltaX = -jumpX;
    else if (holdRight)
        deltaX = jumpX;
    
    if (jumpStrength < 6)
        scrSfx(o42_Game.soundChargerJumpA, 20);
    else
        scrSfx(o42_Game.soundChargerJumpB, 20);
    
    if (!aiming && chargeTimer >= CHARGE_MAX)
    {
        specialMelee = true;
        scrSfx(o42_Game.soundChargerMelee, 30);
        invincible = 0;
        inBlock = false;
        meleeHit = false;
        dodged = false;
    }
    
    launched = true;
    charging = false;
    chargeTimer = 0;
    disableMovement = false;
}

var dartExists = false;

with (o42_Dart)
{
    if (fightID == other.fightID)
    {
        if (!deflected || !o42_Game.FASTER_WEAPONS)
            dartExists = true;
    }
}

if (fire1 && !aiming && !disableSpecials && !dartExists && !inBlock && !coolDownTimer && !holdDown && !holdUp && !inMelee)
{
    if (specialMelee)
    {
        inMelee = false;
        specialMelee = false;
        disableMovement = false;
        disableSpecials = false;
    }
    
    aiming = true;
    aimSpeed = 0;
    delayAimTimer = 0;
    
    if (faceDirection == RIGHT)
        aimerAngle = 0;
    else
        aimerAngle = 180;
}

if (aiming)
{
    delayAimTimer++;
    
    if (holdUp && delayAimTimer < 12)
        delayAimTimer = 12;
    
    var MAX_SPEED = 3.5;
    var MIN_SPEED = 1;
    var ACCELERATION = 0.1;
    var target = o42_Game.fighter[!fightID];
    
    if (o42_Game.NUM_FIGHTERS == 3)
    {
        for (var i = 1; i <= 2; i++)
        {
            var potentialTarget = o42_Game.fighter[i];
            
            if (instance_exists(potentialTarget))
            {
                targetDist[i] = point_distance(x, y, potentialTarget.x, potentialTarget.y);
                
                if (sign(potentialTarget.x - x) != faceDirection)
                    targetDist[i] += 1000;
            }
        }
        
        if (targetDist[1] < targetDist[2])
            target = o42_Game.fighter[1];
        else
            target = o42_Game.fighter[2];
    }
    
    if (instance_exists(target) && !disableSpecials && delayAimTimer >= 12)
    {
        if ((faceDirection == RIGHT && target.y <= y) || (faceDirection == LEFT && target.y > y))
        {
            if (aimSpeed < MIN_SPEED)
                aimSpeed = MIN_SPEED;
            
            aimSpeed += ACCELERATION;
            
            if (aimSpeed > MAX_SPEED)
                aimSpeed = MAX_SPEED;
            
            aimerAngle += aimSpeed;
        }
        else if ((faceDirection == LEFT && target.y <= y) || (faceDirection == RIGHT && target.y > y))
        {
            if (aimSpeed > -MIN_SPEED)
                aimSpeed = -MIN_SPEED;
            
            aimSpeed -= ACCELERATION;
            
            if (aimSpeed < -MAX_SPEED)
                aimSpeed = -MAX_SPEED;
            
            aimerAngle += aimSpeed;
        }
    }
    
    if (instance_exists(target) && abs(90 - aimerAngle) < MAX_SPEED && target.y <= y)
    {
        aimerAngle = 90;
        aimSpeed = 0;
    }
    
    if (aimerAngle > 270)
        aimerAngle = 270;
    
    if (aimerAngle < -90)
        aimerAngle = -90;
    
    if (aimerAngle > 90 && faceDirection == RIGHT)
        aimerAngle = 180 - aimerAngle;
    
    if (aimerAngle < 90 && faceDirection == LEFT)
        aimerAngle = 180 - aimerAngle;
}

if (fire1released && aiming && !disableSpecials)
{
    if (specialMelee)
    {
        inMelee = false;
        specialMelee = false;
        disableMovement = false;
        disableSpecials = false;
    }
    
    scrSfx(o42_Game.soundChargerAttack, 40);
    aiming = false;
    coolDownTimer = 24;
    invincible = 0;
    var xShot = round(x + lengthdir_x(12, aimerAngle));
    var yShot = round(y + lengthdir_y(12, aimerAngle));
    var dart = instance_create(xShot, yShot, o42_Dart);
    
    if (verify(dart))
    {
        scrJPlat_ObjectExitWall(dart, true);
        dart.deltaX = 4.5 * dcos(aimerAngle);
        dart.deltaY = -4.5 * dsin(aimerAngle);
        dart.fightID = fightID;
        dart.harm = dart.HARM_OTHER;
        dart.aimerAngle = aimerAngle;
        
        if (o42_Game.alt[fightID])
            dart.sprite_index = s42_DartAlt;
    }
}

if (aiming && holdDown && !disableSpecials)
    aiming = false;

if (aiming && !fire1 && !disableSpecials)
    aiming = false;

if (fire1 && !aiming && !disableSpecials && !dartExists && !inBlock && !coolDownTimer && !holdDown && holdUp)
{
    scrSfx(o42_Game.soundChargerAttack, 40);
    coolDownTimer = 24;
    invincible = 0;
    var dart = instance_create(x, y, o42_Dart);
    
    if (verify(dart))
    {
        scrJPlat_ObjectExitWall(dart, true);
        dart.deltaX = faceDirection * 7;
        dart.deltaY = 0;
        dart.fightID = fightID;
        dart.harm = dart.HARM_OTHER;
        dart.sticky = true;
        dart.deflectPriority = 5.5;
        
        if (faceDirection == RIGHT)
            dart.aimerAngle = 0;
        else
            dart.aimerAngle = 180;
        
        if (o42_Game.alt[fightID])
            dart.sprite_index = s42_DartAlt;
    }
}
