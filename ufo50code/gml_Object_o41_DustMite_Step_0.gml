if (disableMovement)
    exit;

if (command)
{
    underControl = true;
    
    if (climbing)
    {
        stopClimbing = !stopClimbing;
    }
    else if (mode == PATROL)
    {
        mode = STOP;
    }
    else
    {
        mode = PATROL;
        
        with (o41_Mini)
            other.faceDirection = faceDirection;
    }
    
    command = false;
}

if (underControl)
    harmful = false;

event_inherited();

if (eatTimer < 500)
    eatTimer++;

var blockToEat = collision_rectangle(x - 1, bbox_bottom, x + 1, bbox_bottom + ADDITIONAL_HEIGHT + 1, food, false, true);

if (!climbing && !eating && eatTimer == 500 && verify(blockToEat))
{
    eating = true;
    
    with (blockToEat)
        hurtTimer = 160;
}

if (eating)
{
    mode = STOP;
    deltaX = 0;
    gravityOn = true;
    eatTimer++;
    
    if (eatTimer == 660)
    {
        eatTimer = scrIRandomRange(1, 200);
        eating = false;
        mode = PATROL;
        blockToEat = collision_rectangle(x - 1, bbox_bottom, x + 1, bbox_bottom + ADDITIONAL_HEIGHT + 1, food, false, true);
        
        with (blockToEat)
            hp = 0;
    }
}

if (!climbing)
{
    if (collision_rectangle(bbox_left - 1, bbox_top, bbox_left, bbox_bottom + ADDITIONAL_HEIGHT, oJPlat___Wall, false, true))
    {
        climbing = true;
        faceDirection = LEFT;
        mode = STOP;
        deltaX = 0;
        gravityOn = false;
    }
    
    if (collision_rectangle(bbox_right, bbox_top, bbox_right + 1, bbox_bottom + ADDITIONAL_HEIGHT, oJPlat___Wall, false, true))
    {
        climbing = true;
        faceDirection = RIGHT;
        mode = STOP;
        deltaX = 0;
        gravityOn = false;
    }
}

if (climbing)
{
    if (!stopClimbing)
        deltaY = -0.9;
    else
        deltaY = 0;
    
    if (faceDirection == LEFT && !instance_position(bbox_left - 1, bboxBottom() + ADDITIONAL_HEIGHT, oJPlat___Wall) && !instance_position(bbox_left - 1, bbox_top, oJPlat___Wall))
    {
        climbing = false;
        deltaY = 0;
        mode = PATROL;
        deltaX = -2;
        gravityOn = true;
    }
    
    if (faceDirection == RIGHT && !instance_position(bboxRight() + 1, bboxBottom() + ADDITIONAL_HEIGHT, oJPlat___Wall) && !instance_position(bboxRight() + 1, bbox_top, oJPlat___Wall))
    {
        climbing = false;
        deltaY = 0;
        mode = PATROL;
        deltaX = 2;
        gravityOn = true;
    }
}
