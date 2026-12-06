function scrJPlat_UpdatePlayer()
{
    if (controller)
        scrGetInput(controller - 1);
    
    if (postLadderTimer)
        postLadderTimer--;
    
    if (GRAVITY_CONTROL_FLIP && GRAVITY < 0)
    {
        var oldPressDown = pressDown;
        var oldHoldDown = holdDown;
        var oldPressUp = pressUp;
        var oldHoldUp = holdUp;
        pressDown = oldPressUp;
        holdDown = oldHoldUp;
        pressUp = oldPressDown;
        holdUp = oldHoldDown;
    }
    
    if (onGround)
    {
        airDirection = false;
        jumping = false;
    }
    else if (!airDirection)
    {
        airDirection = faceDirection;
    }
    
    if (holdLeft && !onLadder && !inCrouch && !disableMovement)
    {
        if (onGround)
        {
            faceDirection = LEFT;
            scrJPlat_Accelerate(id, MOVE_ACCELERATION, 0, faceDirection, 1);
            
            if (deltaX < -MOVE_SPEED)
                deltaX = -MOVE_SPEED;
        }
        else if (airDirection == LEFT)
        {
            scrJPlat_Accelerate(id, AIR_MOVE_ACCELERATION, 0, faceDirection, 1);
            
            if (deltaX < -AIR_MOVE_SPEED)
                deltaX = -AIR_MOVE_SPEED;
            
            faceDirection = LEFT;
        }
        else if (airDirection == RIGHT && ALLOW_MID_AIR_CHANGE)
        {
            scrJPlat_Accelerate(id, AIR_MOVE_ACCELERATION, 0, faceDirection, 1);
            
            if (deltaX < -AIR_MOVE_SPEED)
                deltaX = -AIR_MOVE_SPEED;
            
            faceDirection = LEFT;
        }
    }
    
    if (holdRight && !onLadder && !inCrouch && !disableMovement)
    {
        if (onGround)
        {
            faceDirection = RIGHT;
            scrJPlat_Accelerate(id, MOVE_ACCELERATION, 0, faceDirection, 1);
            
            if (deltaX > MOVE_SPEED)
                deltaX = MOVE_SPEED;
        }
        else if (airDirection == RIGHT)
        {
            scrJPlat_Accelerate(id, AIR_MOVE_ACCELERATION, 0, faceDirection, 1);
            
            if (deltaX > AIR_MOVE_SPEED)
                deltaX = AIR_MOVE_SPEED;
            
            faceDirection = RIGHT;
        }
        else if (airDirection == LEFT && ALLOW_MID_AIR_CHANGE)
        {
            scrJPlat_Accelerate(id, AIR_MOVE_ACCELERATION, 0, faceDirection, 1);
            
            if (deltaX > AIR_MOVE_SPEED)
                deltaX = AIR_MOVE_SPEED;
            
            faceDirection = RIGHT;
        }
    }
    
    if (fire2pressed && (!holdDown || ALLOW_JUMPING_WHILE_HOLDING_DOWN) && !disableMovement && ALLOW_JUMPING && (onGround || offGround < COYOTE_TIME) && !onLadder && !touchCeiling && !jumping)
    {
        scrJPlat_Accelerate(id, deltaX, -JUMP_STRENGTH, 0, 0);
        onLadder = false;
        gravityOn = true;
        ignoreFloor = false;
        jumping = true;
    }
    
    if (fire2pressed && ALLOW_JUMPING && onLadder && ALLOW_LADDER_JUMPING && !holdDown && !disableMovement)
    {
        if (holdLeft)
            scrJPlat_Accelerate(id, LADDER_JUMP_STRENGTH_HORIZONTAL, -LADDER_JUMP_STRENGTH, LEFT, 1);
        else if (holdRight)
            scrJPlat_Accelerate(id, LADDER_JUMP_STRENGTH_HORIZONTAL, -LADDER_JUMP_STRENGTH, RIGHT, 1);
        else
            scrJPlat_Accelerate(id, 0, -LADDER_JUMP_STRENGTH, faceDirection, 1);
        
        onLadder = false;
        gravityOn = true;
        ignoreFloor = false;
        jumping = true;
    }
    
    if (jumping && (fire2 || !HOLD_FOR_FLOAT) && deltaY >= 0 && deltaY < PEAK_FLOATINESS)
        halfGravityOn = true;
    else
        halfGravityOn = false;
    
    if (jumping && fire2released && deltaY < 0 && ALLOW_JUMP_CANCELING)
        deltaY *= JUMP_CANCEL_AMOUNT;
    
    if (onGround)
        alreadyDoubleJumped = false;
    
    if (fire2pressed && ALLOW_JUMPING && !onGround && !onLadder && ALLOW_DOUBLE_JUMP && !disableMovement && !alreadyDoubleJumped)
    {
        scrJPlat_Accelerate(id, deltaX, -JUMP_STRENGTH, 0, 0);
        onLadder = false;
        gravityOn = true;
        ignoreFloor = false;
        jumping = true;
        alreadyDoubleJumped = true;
    }
    
    if (fire2pressed && onLadder && !ALLOW_LADDER_JUMPING && !disableMovement)
    {
        onLadder = false;
        gravityOn = true;
        ignoreFloor = false;
        readyToGrabLadder = false;
    }
    
    if (pressUp || pressDown)
        readyToGrabLadder = true;
    
    if (!onLadder && !disableMovement && ALLOW_LADDER_CLIMBING && readyToGrabLadder)
    {
        var ladderBelow = instance_position(x, bboxBottom() + 1 + ADDITIONAL_HEIGHT, oJPlat_Ladder);
        var ladderAbove = instance_position(x, (bboxBottom() - 1) + ADDITIONAL_HEIGHT, oJPlat_Ladder);
        
        if (LADDER_GRACE_PIXELS != 0)
        {
            if (!instance_exists(ladderBelow))
                ladderBelow = instance_position(x - LADDER_GRACE_PIXELS, bboxBottom() + 1 + ADDITIONAL_HEIGHT, oJPlat_Ladder);
            
            if (!instance_exists(ladderAbove))
                ladderAbove = instance_position(x - LADDER_GRACE_PIXELS, (bboxBottom() - 1) + ADDITIONAL_HEIGHT, oJPlat_Ladder);
            
            if (!instance_exists(ladderBelow))
                ladderBelow = instance_position(x + LADDER_GRACE_PIXELS, bboxBottom() + 1 + ADDITIONAL_HEIGHT, oJPlat_Ladder);
            
            if (!instance_exists(ladderAbove))
                ladderAbove = instance_position(x + LADDER_GRACE_PIXELS, (bboxBottom() - 1) + ADDITIONAL_HEIGHT, oJPlat_Ladder);
        }
        
        if (holdUp && instance_exists(ladderAbove) && !pressLeft && !pressRight && !inCrouch && !touchCeiling)
        {
            if (!position_meeting(ladderAbove.x + (ladderAbove.sprite_width / 2), y, oJPlat___Wall))
            {
                onLadder = true;
                x = ladderAbove.x + (ladderAbove.sprite_width / 2);
                aX = x;
                deltaX = 0;
                gravityOn = false;
                ignoreFloor = true;
            }
        }
        else if (holdDown && instance_exists(ladderBelow) && !instance_exists(ladderAbove) && onGround && !holdLeft && !holdRight)
        {
            if (!position_meeting(ladderBelow.x + (ladderBelow.sprite_width / 2), y, oJPlat___Wall))
            {
                onLadder = true;
                x = ladderBelow.x + (ladderBelow.sprite_width / 2);
                aX = x;
                deltaX = 0;
                gravityOn = false;
                ignoreFloor = true;
            }
        }
    }
    
    if (onLadder && !disableMovement)
    {
        var ladderBelow = instance_position(x, bbox_bottom + LADDER_BELOW_MARGIN + ADDITIONAL_HEIGHT, oJPlat_Ladder);
        var ladderAbove = instance_position(x, (bbox_bottom - LADDER_ABOVE_MARGIN) + ADDITIONAL_HEIGHT, oJPlat_Ladder);
        
        if (instance_exists(ladderAbove) && holdUp)
            scrJPlat_Accelerate(id, 0, -LADDER_SPEED, faceDirection, 0);
        else if (instance_exists(ladderBelow) && holdDown && !position_meeting(x, bbox_bottom + 1, oJPlat___Wall))
            scrJPlat_Accelerate(id, 0, LADDER_SPEED, faceDirection, 0);
        else
            deltaY = 0;
        
        if (!instance_exists(ladderBelow) && holdDown)
        {
            onLadder = false;
            gravityOn = true;
            ignoreFloor = false;
            readyToGrabLadder = false;
            postLadderTimer = 24;
        }
        
        if (LADDER_LET_GO_AT_TOP && !instance_exists(ladderAbove) && holdUp)
        {
            onLadder = false;
            gravityOn = true;
            ignoreFloor = false;
            readyToGrabLadder = false;
            postLadderTimer = 24;
            
            if (collision_rectangle(bbox_left, ((bbox_bottom + 1) - PLATFORM_GRACE_PIXELS) + ADDITIONAL_HEIGHT, bbox_right, bbox_bottom + 1 + ADDITIONAL_HEIGHT, oJPlat____Floor, 0, 1))
            {
                while (collision_rectangle(bbox_left, (bbox_bottom - PLATFORM_GRACE_PIXELS) + ADDITIONAL_HEIGHT, bbox_right, bbox_bottom + ADDITIONAL_HEIGHT, oJPlat____Floor, false, true))
                    y -= 1;
                
                aY = y;
                onGround = true;
            }
        }
    }
    
    if (disableMovement && onLadder)
        deltaY = 0;
    
    if (ALLOW_JUMP_DOWN > 0 && !disableMovement)
    {
        if (holdDown && fire2pressed && GRAVITY > 0)
        {
            if (onGround && !ver(collision_rectangle(bbox_left, bbox_bottom + 1, bbox_right, bbox_bottom + 2 + ADDITIONAL_HEIGHT, oJPlat___Wall, false, true)))
            {
                jumpDownTimer = ALLOW_JUMP_DOWN;
                ignoreFloor = true;
            }
        }
        else if (holdDown && fire2pressed && GRAVITY < 0)
        {
            if (onGround && !ver(collision_rectangle(bbox_left, bbox_top - 1, bbox_right, bbox_top, oJPlat___Wall, false, true)))
            {
                jumpDownTimer = ALLOW_JUMP_DOWN;
                ignoreFloor = true;
            }
        }
    }
    
    if (jumpDownTimer)
    {
        jumpDownTimer -= 1;
        
        if (jumpDownTimer == 0)
            ignoreFloor = false;
    }
    
    if (ALLOW_CROUCHING && !disableMovement && !postLadderTimer)
    {
        if (onGround && holdDown && !ignoreFloor)
        {
            if (!inCrouch && CROUCH_STOP)
                deltaX = 0;
            
            inCrouch = true;
        }
        else if (!touchCeiling)
        {
            inCrouch = false;
        }
        
        if (inCrouch && holdRight)
            faceDirection = RIGHT;
        else if (inCrouch && holdLeft)
            faceDirection = LEFT;
    }
}
