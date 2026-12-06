if (animCount > -1)
    animCount -= 1;

if (animCount < 0)
{
    animCount = animCountMax;
    animFrame++;
    
    if (animFrame > (image_number - 1))
        animFrame = 0;
}
