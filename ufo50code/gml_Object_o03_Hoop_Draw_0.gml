if ((dflash % 10) < 5)
{
    var _img = image_index;
    
    if (goalNum == 2 && (t % 10) > 5)
        _img = 2;
    
    draw_sprite(sprite_index, _img, x, y);
}

if (dflash > 0)
    dflash--;

if (sflash)
{
    draw_sprite(s03_Circle, 0, (x + 15) - 8, (y + 15) - 8);
    sflash = false;
}
