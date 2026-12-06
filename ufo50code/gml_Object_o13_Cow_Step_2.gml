if (frozen)
    exit;

if (onGround && deltaX == 0 && spooked)
{
    image_index = 1;
    image_speed = 0;
}
else if (onGround && deltaX == 0)
{
    image_index = 0;
    image_speed = 0;
}
else if (onGround)
{
    image_speed = 0;
    
    if (image_index == 0)
        image_index = 1;
    
    animationTimer++;
    
    if (animationTimer >= 6)
    {
        if (image_index == 1)
            image_index = 2;
        else
            image_index = 1;
        
        animationTimer = 0;
    }
}
else
{
    image_speed = 0;
    
    if (image_index == 0)
        image_index = 1;
    
    animationTimer++;
    
    if (animationTimer >= 3)
    {
        if (image_index == 1)
            image_index = 2;
        else
            image_index = 1;
        
        animationTimer = 0;
    }
}
