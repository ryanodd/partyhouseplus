with (o45__Game)
{
    if (modeTransition != 0)
        exit;
}

if (faceLeft)
    xscale = -1;
else
    xscale = 1;

if (blinkToggle)
    draw_sprite_ext(sprite_index, image_index, x, y, xscale, image_yscale, image_angle, image_blend, image_alpha);
