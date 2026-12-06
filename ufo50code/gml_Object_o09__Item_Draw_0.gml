if (!blinkToggle)
{
    if (faceLeft)
        draw_sprite_ext(sprite_index, image_index, x, y - 2 - z, -image_xscale, image_yscale, image_angle, image_blend, image_alpha);
    else
        draw_sprite_ext(sprite_index, image_index, x, y - 2 - z, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}
