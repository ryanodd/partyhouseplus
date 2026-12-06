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

if (onScreen && !scrOnScreenEx(120))
{
    mode = STOP;
    stopClimbing = true;
    onScreen = false;
}

if (!onScreen && scrOnScreenEx(120))
{
    mode = PATROL;
    stopClimbing = false;
    onScreen = true;
}

event_inherited();

if (gravDir == 1)
{
    if (!climbing)
    {
        if (faceDirection == LEFT && collision_rectangle(bbox_left - 1, bbox_top, bbox_left, bbox_bottom + ADDITIONAL_HEIGHT, oJPlat___Wall, false, true))
        {
            climbing = true;
            faceDirection = LEFT;
            mode = STOP;
            deltaX = 0;
            gravityOn = false;
            climbingDown = false;
        }
        
        if (faceDirection == RIGHT && collision_rectangle(bbox_right, bbox_top, bbox_right + 1, bbox_bottom + ADDITIONAL_HEIGHT, oJPlat___Wall, false, true))
        {
            climbing = true;
            faceDirection = RIGHT;
            mode = STOP;
            deltaX = 0;
            gravityOn = false;
            climbingDown = false;
        }
    }
    
    if (climbing)
    {
        if (!stopClimbing)
            deltaY = -0.9;
        else
            deltaY = 0;
        
        if (faceDirection == LEFT && !instance_position(bbox_left - 1, bbox_bottom + ADDITIONAL_HEIGHT, oJPlat___Wall) && !instance_position(bbox_left - 1, bbox_top, oJPlat___Wall))
        {
            climbing = false;
            deltaY = 0;
            mode = PATROL;
            deltaX = -2;
            gravityOn = true;
            climbingDown = false;
        }
        
        if (faceDirection == RIGHT && !instance_position(bbox_right + 1, bbox_bottom + ADDITIONAL_HEIGHT, oJPlat___Wall) && !instance_position(bbox_right + 1, bbox_top, oJPlat___Wall))
        {
            climbing = false;
            deltaY = 0;
            mode = PATROL;
            deltaX = 2;
            gravityOn = true;
            climbingDown = false;
        }
        
        if (instance_position(x, bbox_top - 1, oJPlat___Wall))
        {
            yFlip *= -1;
            GRAVITY *= -1;
            gravDir *= -1;
            climbing = false;
            faceDirection *= -1;
            mode = PATROL;
            deltaX = 0.5 * faceDirection;
            gravityOn = true;
            climbingDown = false;
        }
    }
}
else if (gravDir == -1)
{
    if (!climbing)
    {
        if (faceDirection == LEFT && collision_rectangle(bbox_left - 1, bbox_top, bbox_left, bbox_bottom + ADDITIONAL_HEIGHT, oJPlat___Wall, false, true))
        {
            climbing = true;
            faceDirection = LEFT;
            mode = STOP;
            deltaX = 0;
            gravityOn = false;
            climbingDown = false;
        }
        else if (faceDirection == RIGHT && collision_rectangle(bbox_right, bbox_top, bbox_right + 1, bbox_bottom + ADDITIONAL_HEIGHT, oJPlat___Wall, false, true))
        {
            climbing = true;
            faceDirection = RIGHT;
            mode = STOP;
            deltaX = 0;
            gravityOn = false;
            climbingDown = false;
        }
        
        if (faceDirection == LEFT && !instance_position(bbox_left, bbox_top - 1, oJPlat___Wall) && !instance_position(bbox_right, bbox_top - 1, oJPlat___Wall))
        {
            climbing = true;
            climbingDown = true;
            faceDirection = LEFT;
            mode = STOP;
            deltaX = 0;
            gravityOn = false;
        }
        else if (faceDirection == RIGHT && !instance_position(bbox_left, bbox_top - 1, oJPlat___Wall) && !instance_position(bbox_right, bbox_top - 1, oJPlat___Wall))
        {
            climbing = true;
            climbingDown = true;
            faceDirection = RIGHT;
            mode = STOP;
            deltaX = 0;
            gravityOn = false;
        }
    }
    
    if (climbing)
    {
        if (!stopClimbing)
        {
            if (!climbingDown)
                deltaY = 0.9;
            else
                deltaY = -0.9;
        }
        else
        {
            deltaY = 0;
        }
        
        if (!climbingDown)
        {
            if (faceDirection == LEFT && !instance_position(bbox_left - 1, bbox_bottom + ADDITIONAL_HEIGHT, oJPlat___Wall) && !instance_position(bbox_left - 1, bbox_top, oJPlat___Wall))
            {
                climbing = false;
                deltaY = 0;
                mode = PATROL;
                deltaX = -2;
                gravityOn = true;
            }
            else if (faceDirection == RIGHT && !instance_position(bbox_right + 1, bbox_bottom + ADDITIONAL_HEIGHT, oJPlat___Wall) && !instance_position(bbox_right + 1, bbox_top, oJPlat___Wall))
            {
                climbing = false;
                deltaY = 0;
                mode = PATROL;
                deltaX = 2;
                gravityOn = true;
            }
            
            if (instance_position(x, bbox_bottom + 1, oJPlat___Wall))
            {
                yFlip *= -1;
                GRAVITY *= -1;
                gravDir *= -1;
                climbing = false;
                faceDirection *= -1;
                mode = PATROL;
                deltaX = 0.5 * faceDirection;
                gravityOn = true;
                climbingDown = false;
            }
        }
        else
        {
            if (faceDirection == LEFT && collision_rectangle(bbox_left, bbox_top - 1, bbox_left + 1, bbox_top, oJPlat___Wall, false, true))
            {
                climbing = false;
                climbingDown = false;
                deltaY = 0;
                mode = PATROL;
                deltaX = -2;
                gravityOn = true;
            }
            else if (faceDirection == RIGHT && collision_rectangle(bbox_right - 1, bbox_top - 1, bbox_right, bbox_top, oJPlat___Wall, false, true))
            {
                climbing = false;
                climbingDown = false;
                deltaY = 0;
                mode = PATROL;
                deltaX = -2;
                gravityOn = true;
            }
            
            if (faceDirection == LEFT && !instance_position(bbox_right + 2, bbox_bottom + ADDITIONAL_HEIGHT, oJPlat___Wall) && !instance_position(bbox_right + 2, bbox_top, oJPlat___Wall))
            {
                yFlip *= -1;
                GRAVITY *= -1;
                gravDir *= -1;
                climbing = false;
                faceDirection *= -1;
                mode = PATROL;
                deltaX = 0.5 * faceDirection;
                gravityOn = true;
            }
            else if (faceDirection == RIGHT && !instance_position(bbox_left - 2, bbox_bottom + ADDITIONAL_HEIGHT, oJPlat___Wall) && !instance_position(bbox_left - 2, bbox_top, oJPlat___Wall))
            {
                yFlip *= -1;
                GRAVITY *= -1;
                gravDir *= -1;
                climbing = false;
                faceDirection *= -1;
                mode = PATROL;
                deltaX = 0.5 * faceDirection;
                gravityOn = true;
                climbingDown = false;
            }
        }
    }
    
    if (!collision_rectangle(bbox_left - 2, bbox_top - 2, bbox_right + 2, bbox_top + 2, oJPlat___Wall, 0, 1))
    {
        gravDir = 1;
        GRAVITY = abs(GRAVITY);
        mode = PATROL;
        gravityOn = true;
        climbing = false;
        climbingDown = false;
        yFlip = 1;
        exit;
    }
}

if (instance_position(x + (8 * faceDirection), y, o41_LeftArrow))
    faceDirection = LEFT;
