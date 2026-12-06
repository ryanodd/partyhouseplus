event_inherited();
scr48_SetDepth(50);
image_speed = 0;
animationTimer++;

if (animationTimer >= 8 && isFlickering)
{
    if (image_index == 0)
        image_index = 6;
    else
        image_index = 0;
    
    animationTimer = 0;
}
else if (animationTimer >= 8 && talking)
{
    if (image_index == 0)
        image_index = 6;
    else
        image_index = 0;
    
    animationTimer = 0;
}
else if (animationTimer >= 24 && !talking)
{
    if (image_index == 0)
        image_index = 1;
    else
        image_index = 0;
    
    animationTimer = 0;
}
