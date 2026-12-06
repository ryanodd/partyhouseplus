if (blink > 0)
{
    if (!blinkToggle)
        draw_sprite(sprite_index, img, x, y);
}
else
{
    draw_sprite(sprite_index, img, x, y);
}
