if ((dflash % 10) < 5)
{
    var _sprite = sprite_index;
    
    if (phase == 1 && (t % 10) < 5)
        _sprite = s03_eFerrisAWarn;
    
    draw_sprite(_sprite, image_index, x, y);
}

if (dflash > 0)
    dflash--;

if (sflash)
{
    var _x = x - sprite_get_xoffset(sprite_index);
    var _y = y - sprite_get_yoffset(sprite_index);
    draw_sprite(s03_Circle, 0, _x, _y);
    sflash = false;
}
