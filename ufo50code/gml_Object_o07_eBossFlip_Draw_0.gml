if (scr07_CheckDrawOkay())
    exit;

if (faceLeft)
    image_xscale = -1;
else
    image_xscale = 1;

if (flip)
    image_yscale = -1;
else
    image_yscale = 1;

if (blink > 0)
{
    if (blinkToggle)
        draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, -(spin div 90) * 90, c_white, 1);
}
else
{
    draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, -(spin div 90) * 90, c_white, 1);
}
