if (sprite_index == s26_eHockeyHit)
{
    sprite_index = s26_eHockey;
    
    if (faceLeft)
        hspd = -hspdMax;
    else
        hspd = hspdMax;
    
    state = 0;
}

if (sprite_index == s26_eHockeyTurn)
{
    sprite_index = s26_eHockey;
    image_speed = 0.1;
    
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
