if (!verify(o42_Game))
    exit;

if (disableAll)
    exit;

event_inherited();
var owner = o42_Game.fighter[fightID];

if (spinSpeed < 5)
    spinSpeed += 0.1;

if (justDeflected)
{
    justDeflected = false;
    deltaX *= -0.5;
    deltaY = -4;
    harm = HARMLESS;
    returning = false;
    exit;
}

if (!verify(owner) && !deflected)
{
    deflected = true;
    deltaX = 0;
    deltaY = 0;
    harm = HARMLESS;
    returning = false;
    exit;
}

if (deflected)
{
    gravityOn = true;
    ignoreFloor = true;
    ignoreWalls = true;
}

if (!deflected)
{
    while (bboxBottom() > o42_Game.BOTTOM_BOUNDARY)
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
    
    while (bboxRight() > o42_Game.RIGHT_BOUNDARY)
    {
        x--;
        aX--;
    }
}

if (y >= 216)
{
    instance_destroy();
    exit;
}

if (!returning)
{
    if (bbox_left == o42_Game.LEFT_BOUNDARY && deltaX < 0)
        returning = true;
    
    if (bboxRight() == o42_Game.RIGHT_BOUNDARY && deltaX > 0)
        returning = true;
    
    if (timer >= RETURN_TIME)
        returning = true;
}

if (returning && !deflected && verify(owner))
{
    if (position_meeting(x, y, owner))
    {
        instance_destroy();
        exit;
    }
    
    if (returnMode == 0)
    {
        var onTrack = collision_line(x, y, x + (deltaX * 200), y + (deltaY * 200), owner, 0, 1);
        
        if (!verify(onTrack))
        {
            deltaX = 0;
            deltaY = 0;
            moveDir += (ROTATION_AMOUNT * rotDir);
            rotCount++;
            deltaX = MOVE_SPEED * dcos(moveDir);
            deltaY = -MOVE_SPEED * dsin(moveDir);
            
            if ((rotCount * ROTATION_AMOUNT) >= 180)
                returnMode = 1;
        }
    }
    else if (returnMode == 1)
    {
        if ((timer % 3) == 0)
            scrJPlat_AimAt(id, 4, owner.x, owner.y, false);
    }
}
