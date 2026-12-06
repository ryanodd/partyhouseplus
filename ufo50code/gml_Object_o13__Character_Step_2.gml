if (objIndex == -4)
{
    if (inCrouch || inRoll || postRoll)
        mask_index = s13_RobberMaskCrouching;
    else if (!onGround && !onLadder && deltaY < 0)
        mask_index = s13_RobberMaskJumping;
    else
        mask_index = s13_RobberMask;
}
else if (hiddenInObj)
{
    mask_index = s13_RobberMaskCrouching;
}
else if (inCrouch || inRoll || postRoll)
{
    mask_index = s13_RobberMaskCarryingCrouching;
}
else if (!onGround && deltaY < 0)
{
    mask_index = s13_RobberMaskCarryingJumping;
}
else
{
    mask_index = s13_RobberMaskCarrying;
}

scrJPlat_UpdateObjectCoordinates();

if (!frozen)
    depth = 30;

if (!frozen)
{
    if (objArmed)
        isFlickering = true;
    else
        isFlickering = false;
}

if (hp <= 0)
{
    animationTimer = 0;
    spriteAngle = 0;
    image_index = FRAME_DEAD;
}
else if (loading)
{
    animationTimer = 0;
    spriteAngle = 0;
    
    if (!inCrouch)
    {
        if (loadTimer < (LOAD_TIME - 24))
            image_index = FRAME_LOAD1;
        else if (loadTimer < (LOAD_TIME - 16))
            image_index = FRAME_LOAD2;
        else if (loadTimer < (LOAD_TIME - 8))
            image_index = FRAME_LOAD3;
        else
            image_index = FRAME_LOAD4;
    }
    else
    {
        image_index = FRAME_CROUCH;
    }
}
else if (punching)
{
    if (!frozen)
        animationTimer++;
    
    spriteAngle = 0;
    
    if (animationTimer < (PUNCH_TIME * (1/3)))
        image_index = FRAME_PUNCH1;
    else if (animationTimer < (PUNCH_TIME * (2/3)))
        image_index = FRAME_PUNCH2;
    else
        image_index = FRAME_PUNCH3;
    
    if (inCrouch)
        image_index += PUNCH_CROUCH_SHIFT;
    
    if (punchDown && image_index == FRAME_PUNCH2)
        image_index = FRAME_PUNCH_DOWN;
    
    if (punchUp && image_index == FRAME_PUNCH2)
        image_index = FRAME_PUNCH_UP;
    
    if (punchDown && image_index == FRAME_CROUCH_PUNCH2)
        image_index = FRAME_CROUCH_PUNCH_DOWN;
    
    if (punchUp && image_index == FRAME_CROUCH_PUNCH2)
        image_index = FRAME_CROUCH_PUNCH_UP;
}
else if (onLadder)
{
    if (deltaY != 0 && !frozen)
        animationTimer++;
    
    spriteAngle = 0;
    image_index = FRAME_CLIMB;
    
    if (animationTimer >= 8)
    {
        animationTimer = 0;
        faceDirection *= -1;
    }
}
else if (onGround)
{
    if (invincibleTimer && frozen)
    {
        spriteAngle = 0;
        animationtimer = 0;
        image_index = FRAME_HURT;
    }
    else if (pushTimer != 0)
    {
        spriteAngle = 0;
        
        if (abs(pushTimer) <= PUSH_TIME)
        {
            animationTimer = 8;
            image_index = FRAME_PUSH;
        }
        else
        {
            if (!frozen)
                animationTimer++;
            
            if (animationTimer >= 6)
            {
                animationTimer = 0;
                
                if (image_index == FRAME_PUSH)
                    image_index = FRAME_PUSH2;
                else
                    image_index = FRAME_PUSH;
            }
        }
    }
    else if (aimDirection == AIM_ANGLE_UP && (loaded || fireTimer))
    {
        animationTimer = 0;
        spriteAngle = 0;
        image_index = FRAME_AIM_UP_GUN;
    }
    else if (inRoll)
    {
        if (!frozen)
            animationTimer++;
        
        image_index = FRAME_ROLL;
        
        if (animationTimer >= 4)
        {
            spriteAngle += (-90 * faceDirection);
            animationTimer = 0;
        }
    }
    else if (aimDirection == AIM_ANGLE_DOWN && (loaded || fireTimer))
    {
        animationTimer = 0;
        spriteAngle = 0;
        image_index = FRAME_AIM_DOWN_GUN;
    }
    else if (inCrouch)
    {
        var objBelow = collision_rectangle(bbox_left, bbox_bottom + 1, bbox_right, bbox_bottom + 16, o13__Pickup, 0, 0);
        
        if (verify(objBelow) && !loaded && objIndex == -4 && !fireTimer)
        {
            animationTimer = 0;
            spriteAngle = 0;
            image_index = FRAME_CROUCH_PICKUP;
        }
        else
        {
            animationTimer = 0;
            spriteAngle = 0;
            image_index = FRAME_CROUCH;
            
            if (objIndex != -4)
                image_index += CARRY_SHIFT;
            
            if (loaded || fireTimer)
                image_index += GUN_SHIFT;
        }
    }
    else if (deltaX != 0 || (disableMovement && (mode == PATROL || mode == CHASE)))
    {
        if (!frozen)
            animationTimer++;
        
        spriteAngle = 0;
        var shift = 0;
        
        if (objIndex != -4)
            shift += CARRY_SHIFT;
        
        if (loaded || fireTimer)
            shift += GUN_SHIFT;
        
        if (justStartedWalking)
            image_index = FRAME_RUN + shift;
        
        if (image_index != (FRAME_STAND + shift) && image_index != (FRAME_RUN + shift))
            image_index = FRAME_RUN + shift;
        
        var threshold = 8;
        
        if (disableMovement && mode == PATROL)
            threshold = 20;
        
        if (animationTimer >= threshold)
        {
            animationTimer = 0;
            
            if (image_index == (FRAME_STAND + shift))
                image_index = FRAME_RUN + shift;
            else
                image_index = FRAME_STAND + shift;
        }
    }
    else
    {
        animationTimer = 0;
        spriteAngle = 0;
        image_index = FRAME_STAND;
        
        if (objIndex != -4 || throwDelay > 56)
            image_index += CARRY_SHIFT;
        
        if (loaded || fireTimer)
            image_index += GUN_SHIFT;
    }
}
else if (dizzyTimer && point_distance(0, 0, deltaX, deltaX) != 0)
{
    spriteAngle = 0;
    animationtimer = 0;
    image_index = FRAME_HURT;
}
else if (inRoll || postRoll)
{
    if (!frozen)
        animationTimer++;
    
    image_index = FRAME_ROLL;
    
    if (animationTimer >= 4)
    {
        spriteAngle += 90;
        animationTimer = 0;
    }
}
else
{
    animationTimer = 0;
    spriteAngle = 0;
    
    if (deltaY < 0)
        image_index = FRAME_JUMP;
    else
        image_index = FRAME_JUMP2;
    
    if (objIndex != -4 || throwDelay > 56)
        image_index += CARRY_SHIFT;
    
    if (loaded || fireTimer)
        image_index += GUN_SHIFT;
}
