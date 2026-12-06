if (disableMovement)
    exit;

event_inherited();

if (shrinking)
{
    if (image_index == 1)
    {
        with (o41_Game)
            scrSfx(soundMiniShrink, 40);
    }
}

if (global.mmUpgrades[UP_ARMOR])
{
    sprite = s41_MaxArmored;
    carrySprite = sprite;
    nuclearImmune = true;
    vulnerable = false;
    throwDamage = 5;
}

if (global.mmUpgrades[UP_WINGS] && !dontFly)
{
    willReturn = true;
    straightThrow = true;
    AIR_PATROL = true;
    gravityOn = false;
    deltaY = 0;
    TURN_AT_EDGE = false;
}

if (!verify(o41_Game))
    exit;

if (o41_Game.state == o41_Game.STATE_CUTSCENE)
    exit;

if (mode == STOP)
{
    if (deltaX != 0)
        mode = PATROL;
}

if (command)
{
    with (o41_Mini)
        other.faceDirection = faceDirection;
    
    if (mode == PATROL)
    {
        mode = STOP;
        deltaX = 0;
    }
    else
    {
        mode = PATROL;
    }
    
    command = false;
    TURN_AT_EDGE = false;
    
    if (alerted)
    {
        mode = STOP;
        alerted = false;
        deltaX = 0;
    }
}

if (mode == PATROL)
    timeSpentPatrolling++;
else
    timeSpentPatrolling = 0;

if (global.mmUpgrades[UP_SMELL] && timeSpentPatrolling > 24 && global.mmLevel == LEVEL_SMALL && onGround && !alerted)
{
    var quantX = (floor(x / 16) * 16) + 8 + (16 * faceDirection);
    scr41_SetMicroSeed(5, quantX, y);
    rewardRoll = scr41_GetRewardRoll(quantX, y);
    var k = 0;
    var rwdIndex = -1;
    
    while (k < rewardRoll)
    {
        rwdIndex++;
        k += RWD_ODDS[rwdIndex];
    }
    
    var foundSpot = false;
    var scriptedZone = position_meeting(quantX, bboxBottom() + ADDITIONAL_HEIGHT, o41_ShrinkZoneRoom);
    
    if (!scriptedZone)
        scriptedZone = position_meeting(quantX, bboxBottom() + ADDITIONAL_HEIGHT, o41_ShrinkZoneRoomAuto);
    
    if (!scriptedZone)
        scriptedZone = position_meeting(quantX, bboxBottom() + ADDITIONAL_HEIGHT, o41_ShrinkZoneAscii);
    
    if (scriptedZone)
    {
        foundSpot = true;
        
        if (scr41_HasVisited(quantX, y))
            foundSpot = false;
    }
    else if (rwdIndex < NUM_MJR_RWD)
    {
        scr41_SetMicroSeed(29, quantX, y);
        
        if (scrIRandomRange(1, SMELL_DENOM) == 1)
            foundSpot = true;
        
        if (RWD_OBJECT[rwdIndex] == o41_HPUpgradeHalf && global.mmHPmax >= 10)
            foundSpot = false;
        
        if (RWD_OBJECT[rwdIndex] == o41_ThrowUpgrade && global.mmThrowPower >= 8)
            foundSpot = false;
        
        if (RWD_OBJECT[rwdIndex] == o41_Upgrade && global.mmUpgrades[RWD_SUBTYPE[rwdIndex]] == UP_LEVELS[RWD_SUBTYPE[rwdIndex]])
            foundSpot = false;
        
        if (collision_rectangle(x - 32, y - 8, x + 32, y + 8, o41__ShrinkZone, false, true))
            foundSpot = false;
    }
    
    if (foundSpot)
    {
        var solidGround = false;
        
        if (position_meeting(quantX, bbox_bottom + ADDITIONAL_HEIGHT + 1, oJPlat____Floor))
            solidGround = true;
        
        var spotInWall = false;
        
        if (position_meeting(quantX, (bbox_bottom + ADDITIONAL_HEIGHT) - 1, oJPlat___Wall))
            spotInWall = true;
        
        if (solidGround && !spotInWall)
        {
            with (o41_Game)
                scrSfx(soundMaxAlerted, 70);
            
            mode = STOP;
            deltaX = 0;
            alerted = true;
            aX = quantX - (26 * faceDirection);
            x = aX;
            scrJPlat_ObjectExitWall(id, 1);
        }
    }
}
