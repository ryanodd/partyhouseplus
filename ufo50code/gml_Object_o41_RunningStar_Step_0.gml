if (disableMovement)
    exit;

event_inherited();

if (verify(o41_Mini))
{
    if (point_distance(o41_Mini.x, o41_Mini.y, x, y) <= 48)
    {
        if (!spotted)
        {
            with (o41_Game)
                scrSfx(soundRunningStarRun, 60);
            
            spotted = true;
        }
        
        mode = PATROL;
        
        if (o41_Mini.x > x)
            faceDirection = LEFT;
        else
            faceDirection = RIGHT;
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
    
    if (collision_rectangle(bboxRight(), bbox_top, bboxRight() + 1, bboxBottom() + ADDITIONAL_HEIGHT, oJPlat___Wall, false, true))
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
