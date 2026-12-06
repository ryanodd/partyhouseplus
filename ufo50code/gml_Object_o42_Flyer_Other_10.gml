if (jetting)
{
    if (coolDownTimer > 7)
    {
        spriteAngle = 0;
        image_index = FRAME_JET_ATTACK;
        animationTimer = 0;
    }
    else if (inBlock)
    {
        animationTimer++;
        
        if (image_index != FRAME_BLOCK_AIR_FLY1 && image_index != FRAME_BLOCK_AIR_FLY2)
            image_index = FRAME_BLOCK_AIR_FLY1;
        
        if ((animationTimer % 4) == 0)
        {
            if (image_index == FRAME_BLOCK_AIR_FLY1)
                image_index = FRAME_BLOCK_AIR_FLY2;
            else if (image_index == FRAME_BLOCK_AIR_FLY2)
                image_index = FRAME_BLOCK_AIR_FLY1;
        }
        
        spriteAngle = 0;
    }
    else
    {
        animationTimer++;
        
        if (image_index != FRAME_FLY1 && image_index != FRAME_FLY2)
            image_index = FRAME_FLY1;
        
        if ((animationTimer % 4) == 0)
        {
            if (image_index == FRAME_FLY1)
                image_index = FRAME_FLY2;
            else if (image_index == FRAME_FLY2)
                image_index = FRAME_FLY1;
        }
        
        spriteAngle = 0;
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
    image_index = FRAME_JET_ATTACK;
    animationTimer = 0;
}
else if (inMelee)
{
    spriteAngle = 0;
    image_index = FRAME_MELEE;
    animationTimer++;
    
    if ((animationTimer % 6) == 0)
    {
        var fx = scr42_FX(s42_SmokePuff, 0.25, x - (8 * faceDirection), y + 8);
        
        with (fx)
            depth = 56;
    }
}
else if (meleeRecovery)
{
    spriteAngle = 0;
    image_index = FRAME_MELEE_RECOVERY;
    animationTimer = 0;
}
else if (inBlock)
{
    spriteAngle = 0;
    image_index = FRAME_BLOCK_AIR;
    animationTimer = 0;
}
else
{
    if (deltaY <= 0)
        image_index = FRAME_JUMP_UP;
    else
        image_index = FRAME_JUMP_DOWN;
    
    spriteAngle = 0;
    animationTimer = 0;
}
