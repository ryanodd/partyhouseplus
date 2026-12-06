if (disableMovement)
    exit;

image_speed = 0;

if (subFlag == 0)
{
    image_index = floor(timer / 8) % 5;
    
    if (timer < 0)
        image_index = 0;
    
    if (timer > 200)
        image_index = 0;
    
    sprite_collision_mask(mask, false, 2, 16, 36, 87, 41, 1, 0);
    ADDITIONAL_HEIGHT = 22;
    
    with (spring)
    {
        x = other.x;
        y = other.y;
        aX = x;
        aY = y;
    }
    
    with (weakpoint)
    {
        x = -64;
        y = -64;
        aX = x;
        aY = y;
    }
}

if (subFlag == 1)
{
    image_index = 5 + (floor(timer / 8) % 4);
    sprite_collision_mask(mask, false, 2, 24, 0, 71, 7, 1, 0);
    ADDITIONAL_HEIGHT = 56;
    
    with (spring)
    {
        x = -64;
        y = -64;
        aX = x;
        aY = y;
    }
    
    with (weakpoint)
    {
        x = -64;
        y = -64;
        aX = x;
        aY = y;
    }
}

if (subFlag == 2)
{
    image_index = 5 + (floor(timer / 4) % 4);
    sprite_collision_mask(mask, false, 2, 24, 0, 71, 7, 1, 0);
    ADDITIONAL_HEIGHT = 56;
    
    with (spring)
    {
        x = -64;
        y = -64;
        aX = x;
        aY = y;
    }
    
    with (weakpoint)
    {
        x = -64;
        y = -64;
        aX = x;
        aY = y;
    }
}

if (subFlag == 3)
{
    image_index = 5 + (floor(timer / 8) % 4);
    sprite_collision_mask(mask, false, 2, 24, 0, 71, 7, 1, 0);
    ADDITIONAL_HEIGHT = 56;
    
    with (spring)
    {
        x = -64;
        y = -64;
        aX = x;
        aY = y;
    }
    
    with (weakpoint)
    {
        x = -64;
        y = -64;
        aX = x;
        aY = y;
    }
}

if (subFlag == 4)
{
    image_index = 9;
    sprite_collision_mask(mask, false, 2, 16, 36, 87, 41, 1, 0);
    ADDITIONAL_HEIGHT = 22;
    
    with (spring)
    {
        x = -64;
        y = -64;
        aX = x;
        aY = y;
    }
    
    with (weakpoint)
    {
        x = other.x + (57 * other.faceDirection);
        y = other.y + 26;
        aX = x;
        aY = y;
    }
}
