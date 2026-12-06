if (life != -1 && life < 99 && verify(oPlayer))
{
    with (o38_Mas)
        scrSfx(soundWalltreat, 60);
    
    image_index = 7;
    var xs = round(oPlayer.x / 16) * 16;
    
    if (oPlayer.x < xs)
        xs -= 8;
    else
        xs += 8;
    
    var ys = round(oPlayer.y / 16) * 16;
    
    if (oPlayer.y < ys)
        ys -= 8;
    else
        ys += 8;
    
    var rise = 0;
    
    while (!position_meeting(xs, ys - 12, oBlockPar))
    {
        ys -= 2;
        
        if (rise++ >= 8)
            break;
    }
    
    repeat (coinValue)
        instance_create(xs, ys, o38_Coin);
    
    repeat (3)
        scrFX(s38_FXSpark, 1/3, xs + scrIRandomRange(-4, 4), ys + scrIRandomRange(-4, 4));
    
    life = -1;
}
