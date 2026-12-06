var xscale;

if (faceLeft)
    xscale = -1;
else
    xscale = 1;

if (blink > 0)
{
    if (!blinkToggle)
        draw_sprite_ext(sprite_index, image_index, x, y - z, xscale, image_yscale, image_angle, image_blend, image_alpha);
}
else
{
    draw_sprite_ext(sprite_index, image_index, x, y - z, xscale, image_yscale, image_angle, image_blend, image_alpha);
}
