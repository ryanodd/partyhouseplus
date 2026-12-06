if (sprite_index == s26_ePuttyThrow)
{
    sprite_index = s26_ePutty;
    
    if (faceLeft)
        hspd = -hspdMax;
    else
        hspd = hspdMax;
    
    state = 0;
}
