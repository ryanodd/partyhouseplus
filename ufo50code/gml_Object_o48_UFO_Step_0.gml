animationTimer++;

if (animationTimer >= 12 && isFlickering)
{
    animationTimer = 0;
    
    if (image_index == 0)
        image_index = 3;
    else
        image_index = 0;
}

if (image_index == 0 || image_index == 3)
    scr48_SetDepth(100);
else
    scr48_SetDepth(0);
