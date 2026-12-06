if (spinningOut)
{
    if ((timer % 5) == 0)
        image_angle += 90;
}
else
{
    image_angle = (faceDirection - 1) * 90;
}

if (crashTimer)
{
    if (myColor == 1)
        sprite_index = s49_Racer1Crashed;
    else
        sprite_index = s49_Racer2Crashed;
    
    image_speed = 0;
    
    if (crashTimer <= (CRASH_TIME - 16))
        image_index = 1;
    else
        image_index = 0;
    
    depth = 26;
}
else if (moveTimer && (deltaX != 0 || deltaY != 0))
{
    if (myColor == 1)
        sprite_index = s49_Racer1;
    else
        sprite_index = s49_Racer2;
    
    image_speed = moveSpeed / 10;
    depth = 25;
}
else
{
    if (myColor == 1)
        sprite_index = s49_Racer1;
    else
        sprite_index = s49_Racer2;
    
    image_speed = 0;
    image_index = 0;
    depth = 25;
}

if (verify(o49_Game))
{
    if (o49_Game.TILE_DIM == 16)
    {
        if (sprite_index == s49_Racer1)
            sprite_index = s49_Racer1_16;
    }
}

if (stopMovement)
    image_speed = 0;

flickerTimer++;

if (dashTimer || invincibleTimer)
{
    if ((floor(flickerTimer / 5) % 2) == 0)
    {
        if (myColor == 1)
            sprite_index = s49_Racer1Flash;
        else
            sprite_index = s49_Racer2Flash;
    }
}
