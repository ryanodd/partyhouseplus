if (sprite_index == s45_eTruckFlame)
    img = image_index;

if (blink > 0)
{
    if (blinkToggle)
        scrSpriteColored(sprite_index, img, x, y, image_xscale, image_yscale, global.palette[24]);
    else
        draw_sprite(sprite_index, img, x, y);
}
else
{
    draw_sprite(sprite_index, img, x, y);
}
