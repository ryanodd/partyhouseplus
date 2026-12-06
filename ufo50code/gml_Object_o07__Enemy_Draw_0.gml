if (scr07_CheckDrawOkay())
    exit;

if (faceLeft)
    image_xscale = -1;
else
    image_xscale = 1;

if (blink > 0)
{
    if (!blinkToggle)
        draw_self();
}
else
{
    draw_sprite_ext(sprite_index, image_index, round(x), round(y), image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}
