if (disableMovement)
    exit;

if (command)
{
    underControl = true;
    
    if (climbing)
    {
        if (climbingSpeed == 0.9)
            climbingSpeed = 1.5;
        else
            climbingSpeed = 0.9;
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
        deltaY = -climbingSpeed;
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
    
    if (instance_position(x, bbox_top - 1, oJPlat___Wall))
    {
        climbing = false;
        faceDirection *= -1;
        mode = PATROL;
        deltaX = 0.5 * faceDirection;
        gravityOn = true;
    }
}
