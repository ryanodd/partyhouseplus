if (!instance_exists(o48_Game))
    exit;

scr48_SetDepth(58);

if (hurtTimer)
{
    isFlickering = true;
    hurtTimer--;
}
else
{
    scrFlickerInit(id);
}

if (shootTimer)
    shootTimer--;

if (useTimer)
    useTimer--;

if (!shrunk)
{
    if (faceDirection == UP)
    {
        if (shootTimer)
            sprite_index = s48_SpacemanUseShootUp;
        else if (useTimer)
            sprite_index = s48_SpacemanUseShootUp;
        else if (o48_Game.bootsOn)
            sprite_index = s48_HazardBootsUp;
        else
            sprite_index = s48_SpacemanUp;
        
        displayXScale = 1;
    }
    else if (faceDirection == DOWN)
    {
        if (shootTimer)
            sprite_index = s48_SpacemanShootDown;
        else if (useTimer)
            sprite_index = s48_SpacemanUseDown;
        else if (o48_Game.bootsOn)
            sprite_index = s48_HazardBootsDown;
        else
            sprite_index = s48_SpacemanDown;
        
        displayXScale = 1;
    }
    else if (faceDirection == RIGHT)
    {
        if (shootTimer)
            sprite_index = s48_SpacemanShootRight;
        else if (useTimer)
            sprite_index = s48_SpacemanUseRight;
        else if (o48_Game.bootsOn)
            sprite_index = s48_HazardBootsRight;
        else
            sprite_index = s48_SpacemanRight;
        
        displayXScale = 1;
    }
    else if (faceDirection == LEFT)
    {
        if (shootTimer)
            sprite_index = s48_SpacemanShootRight;
        else if (useTimer)
            sprite_index = s48_SpacemanUseRight;
        else if (o48_Game.bootsOn)
            sprite_index = s48_HazardBootsRight;
        else
            sprite_index = s48_SpacemanRight;
        
        displayXScale = -1;
    }
}
else
{
    sprite_index = s48_Shrunk;
}

if (!shrunk)
{
    if (deltaX != 0 || deltaY != 0)
    {
        image_speed = 0.2;
    }
    else
    {
        image_speed = 0;
        image_index = 0;
    }
}
else
{
    image_speed = 0;
    
    if (deltaX != 0 || deltaY != 0)
        animationTimer++;
    
    if (animationTimer >= animationLength)
    {
        animationTimer = 0;
        imageFrame++;
        
        if (imageFrame > 1)
            imageFrame = 0;
    }
    
    if (faceDirection == DOWN)
    {
        imageOffset = 0;
        displayXScale = abs(displayXScale);
    }
    else if (faceDirection == UP)
    {
        imageOffset = 2;
        displayXScale = abs(displayXScale);
    }
    else if (faceDirection == RIGHT)
    {
        imageOffset = 4;
        displayXScale = abs(displayXScale);
    }
    else if (faceDirection == LEFT)
    {
        imageOffset = 4;
        displayXScale = -abs(displayXScale);
    }
    
    image_index = imageOffset + imageFrame;
}
