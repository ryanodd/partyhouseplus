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
        image_index = FRAME_MELEE_RECOVERY;
        animationTimer = 0;
    }
    else if (inMelee)
    {
        spriteAngle = 0;
        image_index = FRAME_MELEE;
        animationTimer = 0;
    }
    else if (specialMelee)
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
    else if (charging && !disableSpecials)
    {
        animationTimer++;
        spriteAngle = 0;
        
        if (image_index != FRAME_CHARGE1 && image_index != FRAME_CHARGE2 && image_index != FRAME_FULLY_CHARGED1 && image_index != FRAME_FULLY_CHARGED2)
            image_index = FRAME_CHARGE2;
        
        if ((animationTimer % 8) == 0)
        {
            if (chargeTimer < CHARGE_MAX)
            {
                if (image_index == FRAME_CHARGE1)
                    image_index = FRAME_CHARGE2;
                else
                    image_index = FRAME_CHARGE1;
            }
            else if (image_index == FRAME_CHARGE1 || image_index == FRAME_FULLY_CHARGED1)
            {
                image_index = FRAME_FULLY_CHARGED2;
            }
            else
            {
                image_index = FRAME_FULLY_CHARGED1;
            }
        }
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
else if (inMelee)
{
    spriteAngle = 0;
    image_index = FRAME_MELEE;
    animationTimer = 0;
}
else if (meleeRecovery)
{
    spriteAngle = 0;
    image_index = FRAME_MELEE_RECOVERY;
    animationTimer = 0;
}
else if (specialMelee)
{
    spriteAngle = 0;
    image_index = FRAME_MELEE;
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
