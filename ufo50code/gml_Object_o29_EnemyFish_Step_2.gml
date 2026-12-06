if (deltaX > 0)
    faceDirection = 1;
else if (deltaX < 0)
    faceDirection = -1;

if (timer >= 0)
{
    image_speed = 0.2;
    sprite_index = s29_Enemy4;
}

if (timer < 0)
{
    image_speed = 0.05;
    
    if (eatPlayer == 0)
        sprite_index = s29_Enemy4Eat;
    else
        sprite_index = s29_Enemy4Eat2;
    
    if ((image_index + image_speed) >= image_number)
        image_speed = 0;
}
