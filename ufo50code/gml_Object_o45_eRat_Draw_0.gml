with (o45__Game)
{
    if (modeTransition != 0)
        exit;
}

if (blinkToggle)
{
    if (sprite_index == s45_eRatHit)
    {
        if (on_ground)
            draw_sprite_ext(sprite_index, 2, x, y, xscale, image_yscale, image_angle, image_blend, image_alpha);
        else if (vspd < 0)
            draw_sprite_ext(sprite_index, 0, x, y, xscale, image_yscale, image_angle, image_blend, image_alpha);
        else
            draw_sprite_ext(sprite_index, 1, x, y, xscale, image_yscale, image_angle, image_blend, image_alpha);
    }
    else
    {
        draw_sprite_ext(sprite_index, image_index, x, y, xscale, image_yscale, image_angle, image_blend, image_alpha);
    }
}
