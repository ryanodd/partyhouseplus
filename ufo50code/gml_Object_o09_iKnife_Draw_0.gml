if (hspeed > 0)
    image_xscale = 1;
else
    image_xscale = -1;

if (!blinkToggle)
{
    if (sprite_index == s09_iKnifeThrow)
        draw_sprite_ext(sprite_index, image_index, x, y - z, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
    else
        draw_sprite_ext(sprite_index, 0, x, y - z, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}
