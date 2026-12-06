if (bigBoyNotif)
{
    var _apy = 132;
    
    if (x < -24)
    {
        if (spawnSide < 0 && approachflash)
            draw_sprite(s47_Approaching, 0, 8, _apy);
    }
    else if (x > 408)
    {
        if (spawnSide > 0 && approachflash)
            draw_sprite_ext(s47_Approaching, 0, 376, _apy, -1, 1, 0, c_white, 1);
    }
    
    approachflash--;
    
    if (approachflash <= -5)
        approachflash = 5;
}

if (hitstun > 0)
{
    var _x = x + scrIRandomRange(-2, 2);
    var _y = y + scrIRandomRange(-2, 2);
    scrSpriteColored(sprite_index, image_index, _x, _y, image_xscale, image_yscale, 16777215);
}
else
{
    draw_self();
}
