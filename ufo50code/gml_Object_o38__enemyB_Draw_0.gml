if (dflash == 1)
{
    if (damageSprite == -4)
        scrSpriteColored(sprite_index, image_index, x, y, face, yface, 16777215);
    else
        draw_sprite_ext(damageSprite, image_index, x, y, face, yface, 0, c_white, 1);
    
    dflash = 0;
}
else
{
    draw_sprite_ext(sprite_index, image_index, x, y, face, yface, 0, c_white, 1);
}
