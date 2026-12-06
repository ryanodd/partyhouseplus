if (!blinkToggle)
{
    if (faceLeft)
        draw_sprite_ext(sprite_index, image_index, x, y - z, -image_xscale, image_yscale, image_angle, image_blend, image_alpha);
    else
        draw_sprite_ext(sprite_index, image_index, x, y - z, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}

if (contains == 0)
    draw_sprite(s09_iChainsaw, 0, x, y - z);
else if (contains == 1)
    draw_sprite(s09_iShotgun, 0, x, y - z);
