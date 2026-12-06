with (o45__Game)
{
    if (modeTransition != 0)
        exit;
}

if (shooting_time > 0)
    image_index %= 2;
else
    image_index = 2 + shooting_dir;

if (blink > 0)
{
    if (!blinkToggle)
        draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}
else
{
    draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}
