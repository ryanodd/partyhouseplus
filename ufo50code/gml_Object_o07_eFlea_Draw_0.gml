if (scr07_CheckDrawOkay())
    exit;

if (faceLeft)
    image_xscale = -1;
else
    image_xscale = 1;

if (!on_ground)
    img = 2;
else if (state == 1)
    img = 1;
else
    img = 0;

if (blink > 0)
{
    if (!blinkToggle)
        draw_sprite_ext(sprite_index, img, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}
else
{
    draw_sprite_ext(sprite_index, img, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}
