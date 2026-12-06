draw_sprite(s09_Shadow, image_index, x, y);

if (!blinkToggle)
{
    if (faceLeft)
        draw_sprite_ext(sprite_index, image_index, round(x), round(y), -image_xscale, image_yscale, image_angle, image_blend, image_alpha);
    else
        draw_sprite_ext(sprite_index, image_index, round(x), round(y), image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}
