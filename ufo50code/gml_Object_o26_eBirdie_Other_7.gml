if (sprite_index == s26_eBirdieTurn)
{
    sprite_index = s26_eBirdie;
    image_speed = 0.25;
    
    if (faceLeft)
    {
        hspd = hspdMax;
        faceLeft = false;
    }
    else
    {
        hspd = -hspdMax;
        faceLeft = true;
    }
}
