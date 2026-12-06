if (grappleState)
{
    if (faceDirection == RIGHT)
    {
        if (grappleAngle < 75)
            image_index = FRAME_GRAPPLE_ANGLE;
        else
            image_index = FRAME_GRAPPLE_UP;
    }
    else if (grappleAngle > 105)
    {
        image_index = FRAME_GRAPPLE_ANGLE;
    }
    else
    {
        image_index = FRAME_GRAPPLE_UP;
    }
    
    animationTimer = 0;
    spriteAngle = 0;
    
    if (coolDownTimer > 7)
    {
        if (image_index == FRAME_GRAPPLE_ANGLE)
            image_index = FRAME_ATTACK_GRAPPLE;
        else if (image_index == FRAME_GRAPPLE_UP)
            image_index = FRAME_ATTACK_GRAPPLE;
    }
    else if (specialMelee)
    {
        if (image_index == FRAME_GRAPPLE_ANGLE)
            image_index = FRAME_MELEE_GRAPPLE_ANGLE;
        else if (image_index == FRAME_GRAPPLE_UP)
            image_index = FRAME_MELEE_GRAPPLE_UP;
    }
    else if (inBlock)
    {
        image_index = FRAME_BLOCK_GRAPPLE;
    }
}
else if (onGround)
{
    if (winner)
    {
        spriteAngle = 0;
        image_index = FRAME_WINNER;
        animationTimer = 0;
        depth = 25;
    }
    else if (hurt && (deltaY * GRAVITY) >= 0)
    {
        spriteAngle = 0;
        image_index = FRAME_KNOCKDOWN;
        animationTimer = 0;
    }
    else if (hurt)
    {
        spriteAngle = 0;
        image_index = FRAME_HURT;
        animationTimer = 0;
    }
    else if (coolDownTimer > 7)
    {
        spriteAngle = 0;
        image_index = FRAME_ATTACK;
        animationTimer = 0;
    }
    else if (meleeRecovery)
    {
        spriteAngle = 0;
        image_index = FRAME_MELEE_RECOVERY;
        animationTimer = 0;
    }
    else if (inMelee)
    {
        animationTimer++;
        
        if (image_index != FRAME_MELEE && image_index != FRAME_MELEE2)
            image_index = FRAME_MELEE;
        
        if (animationTimer > 3)
        {
            animationTimer = 0;
            
            if (image_index == FRAME_MELEE)
                image_index = FRAME_MELEE2;
            else if (image_index == FRAME_MELEE2)
                image_index = FRAME_MELEE;
        }
        
        spriteAngle = 0;
    }
    else if (inBlock)
    {
        spriteAngle = 0;
        image_index = FRAME_BLOCK;
        animationTimer = 0;
    }
    else if (deltaX == 0)
    {
        image_index = FRAME_STAND;
        animationTimer = 0;
        spriteAngle = 0;
    }
    else
    {
        animationTimer++;
        
        if (image_index != FRAME_STAND && image_index != FRAME_WALK)
            image_index = FRAME_STAND;
        
        if (animationTimer > 6)
        {
            animationTimer = 0;
            
            if (image_index == FRAME_STAND)
                image_index = FRAME_WALK;
            else if (image_index == FRAME_WALK)
                image_index = FRAME_STAND;
        }
        
        spriteAngle = 0;
    }
}
else if (hurt)
{
    if (deltaY < 0)
        spriteAngle = 0;
    else
        spriteAngle = 90 * faceDirection;
    
    image_index = FRAME_HURT;
    animationTimer = 0;
}
else if (coolDownTimer > 7)
{
    spriteAngle = 0;
    image_index = FRAME_ATTACK;
    animationTimer = 0;
}
else if (meleeRecovery)
{
    spriteAngle = 0;
    image_index = FRAME_MELEE_RECOVERY;
    animationTimer = 0;
}
else if (inMelee)
{
    animationTimer++;
    
    if (image_index != FRAME_MELEE && image_index != FRAME_MELEE2)
        image_index = FRAME_MELEE;
    
    if (animationTimer > 3)
    {
        animationTimer = 0;
        
        if (image_index == FRAME_MELEE)
            image_index = FRAME_MELEE2;
        else if (image_index == FRAME_MELEE2)
            image_index = FRAME_MELEE;
    }
    
    spriteAngle = 0;
}
else if (inBlock)
{
    spriteAngle = 0;
    image_index = FRAME_BLOCK_AIR;
    animationTimer = 0;
}
else if (!alreadyDoubleJumped)
{
    if (deltaY < 0)
        image_index = FRAME_JUMP_UP;
    else
        image_index = FRAME_JUMP_DOWN;
    
    spriteAngle = 0;
    animationTimer = 0;
}
