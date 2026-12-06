with (o45__Game)
{
    if (modeTransition != 0)
        exit;
}

var _xscale = faceLeft ? -1 : 1;

if (!on_ground)
    img = 2;
else if (state == 1)
    img = 1;
else
    img = 0;

if (blink > 0)
{
    if (!blinkToggle)
        draw_sprite_ext(sprite_index, img, x, y, _xscale, image_yscale, image_angle, image_blend, image_alpha);
}
else
{
    draw_sprite_ext(sprite_index, img, x, y, _xscale, image_yscale, image_angle, image_blend, image_alpha);
}
