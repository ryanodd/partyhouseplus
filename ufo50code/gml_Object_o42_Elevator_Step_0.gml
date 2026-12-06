scrInputClear();

if (!verify(o42_Game))
    exit;

if (disableAll)
    exit;

if (inMelee)
    deltaY = 0;

event_inherited();

if (!inMelee)
{
    meleeSfxTrig = false;
}
else if (!meleeSfxTrig)
{
    scrSfx(o42_Game.soundElevatorMelee, 30);
    meleeSfxTrig = true;
}

if (!meleeRecovery || !onGround)
{
    meleeRecoverySfxTrig = false;
}
else if (!meleeRecoverySfxTrig && image_index == FRAME_MELEE_RECOVERY)
{
    scrSfx(o42_Game.soundMeleeRecovery, 30);
    meleeRecoverySfxTrig = true;
}

if (fire2pressed && !inElevator && !disableSpecials)
{
    inElevator = true;
    gravityOn = false;
    deltaX = 0;
    deltaY = 0;
    elevatorStartY = y;
    ignoreFloor = true;
    elevatorSpeed = -ELEVATOR_SPEED;
    
    if (holdDown && !collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom + 1, o42_Floor, 0, 0))
        elevatorSpeed = ELEVATOR_SPEED;
    
    disableMovement = true;
    deltaY = elevatorSpeed;
}
else if (fire2pressed && inElevator && !disableSpecials)
{
    disableMovement = false;
    inElevator = false;
    gravityOn = true;
    ignoreFloor = false;
    
    if (holdDown && elevatorSpeed < 0)
    {
        bounceY = 0;
        scrJPlat_Accelerate(id, 0, 0, faceDirection, 0);
    }
    else
    {
        scrJPlat_Accelerate(id, 0, elevatorSpeed, faceDirection, 0);
    }
}
else if (inElevator)
{
    if (holdRight && !disableSpecials)
        faceDirection = RIGHT;
    else if (holdLeft && !disableSpecials)
        faceDirection = LEFT;
    
    deltaY = elevatorSpeed;
    
    while (bbox_top < o42_Game.TOP_BOUNDARY)
    {
        elevatorSpeed = 0;
        y++;
    }
    
    while (bboxBottom() > o42_Game.BOTTOM_BOUNDARY)
        y--;
    
    if (collision_rectangle(bbox_left, bbox_bottom - 1, bbox_right, bbox_bottom + 1, o42_Floor, 0, 1) || (collision_rectangle(bbox_left, bbox_bottom - 1, bbox_right, bbox_bottom + 1, oJPlat____Floor, 0, 1) && abs(elevatorStartY - y) > 8 && !fire2))
    {
        scrSfx(o42_Game.soundElevatorArrive, 20);
        inElevator = false;
        gravityOn = true;
        ignoreFloor = false;
        disableMovement = false;
        deltaY = 0;
    }
}

var bombExists = false;

with (o42_Bomb)
{
    if (fightID == other.fightID)
    {
        if (!deflected || !o42_Game.FASTER_WEAPONS)
            bombExists = true;
    }
}

with (o42_ExplosionBig)
{
    if (fightID == other.fightID && !o42_Game.FASTER_WEAPONS)
        bombExists = true;
}

if (fire1 && !holdDown && !bombExists && !disableSpecials && !inBlock && !coolDownTimer)
{
    holdingBomb = true;
    var bomb = instance_create(x + (8 * faceDirection), y, o42_Bomb);
    
    if (verify(bomb))
    {
        bomb.fightID = fightID;
        bomb.harm = bomb.HARMLESS;
        
        if (o42_Game.alt[fightID])
            bomb.sprite_index = s42_BombAlt;
    }
}

if (!fire1 && holdingBomb && !disableSpecials && !inBlock && !holdDown)
{
    if (!holdUp)
        scrSfx(o42_Game.soundElevatorAttackA, 40);
    else
        scrSfx(o42_Game.soundElevatorAttackB, 40);
    
    coolDownTimer = 24;
    invincible = 0;
    holdingBomb = false;
    
    with (o42_Bomb)
    {
        if (fightID == other.fightID && inHand)
        {
            ignoreWalls = false;
            scrJPlat_ObjectExitWall(id, true);
            deltaX = 3 * other.faceDirection;
            deltaY = -3;
            
            if (other.holdUp)
            {
                deltaX = 1 * other.faceDirection;
                deltaY = -5.5;
            }
            
            inHand = false;
            harm = HARM_OTHER;
        }
    }
}
else if (!fire1 && holdingBomb && !disableSpecials && holdDown)
{
    scrSfx(o42_Game.soundElevatorAttackA, 40);
    coolDownTimer = 24;
    invincible = 0;
    holdingBomb = false;
    
    with (o42_Bomb)
    {
        if (fightID == other.fightID && inHand)
        {
            ignoreWalls = false;
            scrJPlat_ObjectExitWall(id, true);
            deltaX = 0;
            deltaY = 0;
            inHand = false;
            harm = HARM_OTHER;
        }
    }
}
