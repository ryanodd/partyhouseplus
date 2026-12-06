if (onGround)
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
        image_index = FRAME_MELEE_RECOVERY_GROUND;
        animationTimer = 0;
    }
    else if (inMelee)
    {
        spriteAngle = 0;
        image_index = FRAME_MELEE;
        animationTimer = 0;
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
    animationTimer++;
    
    if (image_index != FRAME_MELEE_RECOVERY && image_index != FRAME_MELEE_RECOVERY2)
        image_index = FRAME_MELEE_RECOVERY;
    
    if (animationTimer >= 6)
    {
        animationTimer = 0;
        
        if (image_index == FRAME_MELEE_RECOVERY2)
            image_index = FRAME_MELEE_RECOVERY;
        else
            image_index = FRAME_MELEE_RECOVERY2;
    }
}
else if (inMelee)
{
    spriteAngle = 0;
    image_index = FRAME_MELEE;
    animationTimer = 0;
}
else if (inBlock && hovering)
{
    spriteAngle = 0;
    animationTimer++;
    
    if (image_index != FRAME_BLOCK_AIR && image_index != FRAME_BLOCK_AIR2)
        image_index = FRAME_BLOCK_AIR;
    
    if (animationTimer >= 6)
    {
        animationTimer = 0;
        
        if (image_index == FRAME_BLOCK_AIR2)
            image_index = FRAME_BLOCK_AIR;
        else
            image_index = FRAME_BLOCK_AIR2;
    }
}
else if (inBlock)
{
    spriteAngle = 0;
    image_index = FRAME_BLOCK_AIR2;
    animationTimer = 0;
}
else if (hovering)
{
    spriteAngle = 0;
    animationTimer++;
    
    if (image_index != FRAME_JUMP_UP && image_index != FRAME_JUMP_PEAK)
        image_index = FRAME_JUMP_UP;
    
    var animThresh = (-1.5 * abs(deltaX)) + 7;
    
    if (animationTimer >= animThresh)
    {
        animationTimer = 0;
        
        if (image_index == FRAME_JUMP_PEAK)
            image_index = FRAME_JUMP_UP;
        else
            image_index = FRAME_JUMP_PEAK;
    }
}
else
{
    if (deltaY <= -0.5)
        image_index = FRAME_JUMP_UP;
    else if (deltaY >= 0.5)
        image_index = FRAME_JUMP_DOWN;
    else
        image_index = FRAME_JUMP_PEAK;
    
    spriteAngle = 0;
    animationTimer = 0;
}
