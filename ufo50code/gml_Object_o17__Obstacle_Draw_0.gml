if ((blink % blinkTime) > (blinkTime - 3))
{
    if (blinkSprite != -1)
        draw_sprite_ext(blinkSprite, image_index, round(x), round(y), image_xscale, image_yscale, image_angle, c_white, 1);
}
else
{
    draw_self();
}
