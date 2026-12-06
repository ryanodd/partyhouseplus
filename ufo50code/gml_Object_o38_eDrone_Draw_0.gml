if (!active)
    exit;

if (attState == 0 && t > 240 && (t % 10) < 5)
{
    var _img = image_index + (attNext * 2);
    draw_sprite(sprite_index, _img, x, y);
}
else
{
    var _img = image_index + (attState * 2);
    
    if (dflash == 1)
    {
        scrSpriteColored(sprite_index, _img, x, y, 1, 1, 16777215);
        dflash = 0;
    }
    else
    {
        draw_sprite(sprite_index, _img, x, y);
    }
}

if (attState == 2)
{
    if (fflash == 0)
        draw_sprite(s38_Forcefield, 0, x, y);
    else if (fflash == 3)
        draw_sprite(s38_Forcefield, 1, x, y);
    else if (fflash == 6)
        draw_sprite(s38_Forcefield, 2, x, y);
}
