if (damagedCount > 0)
{
    if ((blink % 3) == 0)
        draw_sprite(s15_CavianSpook, image_index, x, y);
}
else if ((blink % 3) == 0)
{
    draw_sprite(sprite_index, image_index, x, y);
}
