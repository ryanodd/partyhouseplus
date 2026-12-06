if (blink > 0)
{
    if (blinkToggle)
    {
        if (faceLeft)
            scrSpriteColored(sprite_index, image_index, x, y, -image_xscale, image_yscale, 16777215);
        else
            scrSpriteColored(sprite_index, image_index, x, y, image_xscale, image_yscale, 16777215);
    }
    else if (faceLeft)
    {
        draw_sprite_ext(sprite_index, image_index, x, y, -image_xscale, image_yscale, image_angle, image_blend, image_alpha);
    }
    else
    {
        draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
    }
}
else if (faceLeft)
{
    draw_sprite_ext(sprite_index, image_index, x, y, -image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}
else
{
    draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}
