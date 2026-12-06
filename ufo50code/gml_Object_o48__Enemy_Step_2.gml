if (!instance_exists(o48_Game))
{
    instance_destroy();
    exit;
}

scr48_SetDepth(50);
image_speed = 0;
event_inherited();

if (hurtTimer)
{
    isFlickering = true;
    hurtTimer--;
}
else
{
    scrFlickerInit(id);
}

if (invincibleTimer)
    invincibleTimer--;

if (mag == 0 || pauseTimer)
    animationLength = 20;
else
    animationLength = round(3.6 / moveSpeed);

if (!disabled && xPos == o48_Game.pX && yPos == o48_Game.pY)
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
    displayXScale = 1;
}

if (faceDirection == UP)
{
    imageOffset = 2;
    displayXScale = 1;
}

if (faceDirection == RIGHT)
{
    imageOffset = 4;
    displayXScale = 1;
}

if (faceDirection == LEFT)
{
    imageOffset = 4;
    displayXScale = -1;
}

image_index = imageOffset + imageFrame;
