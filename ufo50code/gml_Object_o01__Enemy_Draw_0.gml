if (faceLeft)
    image_xscale = -1;
else
    image_xscale = 1;

if (blink > 0)
{
    if (blinkToggle)
        scrSpriteColored(sprite_index, image_index, x, y, image_xscale, image_yscale, 16777215);
    else
        draw_self();
}
else
{
    draw_self();
}
