draw_sprite(s37_Shadow3, 0, x, y + 6);
img = walkAnimToggle;

if (z > 0)
    img = 2;

if (blink > 0)
{
    if (blinkToggle)
        scrSpriteColored(sprite_index, img, x, y - z, image_xscale, image_yscale, 16777215);
    else
        draw_sprite(sprite_index, img, x, y - z);
}
else
{
    draw_sprite(sprite_index, img, x, y - z);
}
