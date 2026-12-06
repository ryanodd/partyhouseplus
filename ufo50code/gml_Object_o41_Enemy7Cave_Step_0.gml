if (disableMovement)
    exit;

if (command)
{
    underControl = true;
    
    with (o41_Mini)
        other.faceDirection = faceDirection;
    
    if (mode == PATROL)
        mode = STOP;
    else
        mode = PATROL;
    
    command = false;
}

if (underControl)
{
    TURN_AT_EDGE = false;
    harmful = false;
    
    if (!controlSetup)
    {
        mode = STOP;
        controlSetup = true;
    }
}

if (!dropTimer && !cooldownTimer && onGround && mode == PATROL)
{
    var quantX = scrQuantize(x - 16, 16);
    
    if (!collision_rectangle(quantX, (bbox_bottom + ADDITIONAL_HEIGHT) - 1, quantX + 15, bbox_bottom + ADDITIONAL_HEIGHT + 1, o41_SlimeHazard, 0, 1) && (collision_rectangle(quantX, (bbox_bottom + ADDITIONAL_HEIGHT) - 1, quantX + 15, bbox_bottom + ADDITIONAL_HEIGHT + 1, o41__Platform, 0, 1) || collision_rectangle(quantX, (bbox_bottom + ADDITIONAL_HEIGHT) - 1, quantX + 15, bbox_bottom + ADDITIONAL_HEIGHT + 1, o41__Wall, 0, 1) || collision_rectangle(quantX, (bbox_bottom + ADDITIONAL_HEIGHT) - 1, quantX + 15, bbox_bottom + ADDITIONAL_HEIGHT + 1, o41__WallBreakable, 0, 1)))
        instance_create(quantX, bboxBottom() + ADDITIONAL_HEIGHT + 1, o41_SlimeHazardCave);
    
    quantX = scrQuantize(x, 16);
    
    if (!collision_rectangle(quantX, (bbox_bottom + ADDITIONAL_HEIGHT) - 1, quantX + 15, bbox_bottom + ADDITIONAL_HEIGHT + 1, o41_SlimeHazard, 0, 1) && (collision_rectangle(quantX, (bbox_bottom + ADDITIONAL_HEIGHT) - 1, quantX + 15, bbox_bottom + ADDITIONAL_HEIGHT + 1, o41__Platform, 0, 1) || collision_rectangle(quantX, (bbox_bottom + ADDITIONAL_HEIGHT) - 1, quantX + 15, bbox_bottom + ADDITIONAL_HEIGHT + 1, o41__Wall, 0, 1) || collision_rectangle(quantX, (bbox_bottom + ADDITIONAL_HEIGHT) - 1, quantX + 15, bbox_bottom + ADDITIONAL_HEIGHT + 1, o41__WallBreakable, 0, 1)))
        instance_create(quantX, bboxBottom() + ADDITIONAL_HEIGHT + 1, o41_SlimeHazardCave);
    
    rider = scr41_ObjectGetRider(id);
    
    if (verify(rider))
    {
        if (rider.category == CAT_PICKUP)
            rider = -4;
    }
    
    if (verify(rider))
    {
        if (!collision_rectangle(bbox_left, bbox_bottom + 1, bbox_right, bbox_bottom + 2 + ADDITIONAL_HEIGHT, oJPlat___Wall, false, true))
        {
            if (rider.object_index == o41_Mini)
            {
                with (o41_Game)
                    scrSfx(soundMiniDrop, 50);
            }
            
            quantX = scrQuantize(x - 16, 16);
            var slimeHere = collision_rectangle(quantX, bbox_bottom + ADDITIONAL_HEIGHT, quantX + 15, bbox_bottom + ADDITIONAL_HEIGHT, o41_SlimeHazard, 0, 1);
            
            with (slimeHere)
                instance_destroy();
            
            quantX = scrQuantize(x, 16);
            slimeHere = collision_rectangle(quantX, bbox_bottom + ADDITIONAL_HEIGHT, quantX + 15, bbox_bottom + ADDITIONAL_HEIGHT, o41_SlimeHazard, 0, 1);
            
            with (slimeHere)
                instance_destroy();
            
            dropTimer = 20;
            deltaX = 0;
            riderY = y - rider.y;
        }
    }
}

if (dropTimer)
{
    mode = STOP;
    
    if (!collision_rectangle(bbox_left, bbox_bottom + 1, bbox_right, bbox_bottom + 2 + ADDITIONAL_HEIGHT, oJPlat___Wall, false, true))
    {
        ignoreFloor = true;
        
        if (verify(rider))
        {
            rider.ignoreFloor = true;
            rider.gravityOn = false;
            rider.disableMovement = true;
            rider.inCrouch = false;
        }
    }
    else
    {
        dropTimer = 1;
    }
    
    dropTimer--;
    
    if (dropTimer == 0)
    {
        ignoreFloor = false;
        cooldownTimer = 50;
        mode = PATROL;
    }
}

if (!dropTimer && onGround)
{
    if (verify(rider))
    {
        rider.ignoreFloor = false;
        rider.gravityOn = true;
        rider.disableMovement = false;
    }
    
    rider = -4;
}

if (cooldownTimer && onGround)
    cooldownTimer--;

event_inherited();

if (!onGround && verify(rider))
{
    var riderCenterX = floor((bboxRight(rider) + rider.bbox_left) / 2);
    var riderOffset = rider.x - riderCenterX;
    rider.x = x + riderOffset;
    rider.y = y - riderY;
    rider.aX = rider.x;
    rider.aY = rider.y;
    rider.deltaX = 0;
    rider.deltaY = 0;
}

if (verify(rider))
{
    rideTimer++;
    
    if (rideTimer >= 300)
        hp = 0;
}
else
{
    rideTimer = 0;
}
