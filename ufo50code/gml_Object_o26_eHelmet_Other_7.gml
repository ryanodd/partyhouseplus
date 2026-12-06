if (sprite_index == s26_eHelmetThrow)
{
    sprite_index = s26_eHelmet;
    
    if (faceLeft)
        hspd = -hspdMax;
    else
        hspd = hspdMax;
    
    state = 0;
}
