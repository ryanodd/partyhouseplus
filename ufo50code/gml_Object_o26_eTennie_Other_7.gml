if (sprite_index == s26_eTennieServe)
{
    faceLeft = faceLeftPrevious;
    
    if (faceLeft)
        hspd = -hspdMax;
    else
        hspd = hspdMax;
    
    sprite_index = s26_eTennie;
    image_index = 1;
    image_speed = 0.1;
    state = 0;
}
