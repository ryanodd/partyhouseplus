with (o45__Game)
{
    if (modeTransition != 0)
        exit;
}

if (faceLeft)
    xscale = -1;
else
    xscale = 1;

if (rise < 24)
{
    draw_sprite_part(sprite_index, 0, 0, 0, 40, rise, x - 20, (ystart + 24) - rise);
}
else if (blinkToggle)
{
    if ((image_index % 1) == 0.5)
    {
        xscale = sign(o45__pAsimov.x - x);
        draw_sprite_part_ext(s45_eSniperShoot, 0, 0, 0, 48, rise - 8, x - (24 * xscale), (ystart + 32) - rise, xscale, 1, c_white, 1);
    }
    else
    {
        xscale = 1;
        draw_sprite_ext(sprite_index, image_index, x, y, xscale, image_yscale, image_angle, image_blend, image_alpha);
    }
}
