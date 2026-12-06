if (!blinkToggle)
{
    if (sprite_index == s09_iPlankThrow)
        draw_sprite(sprite_index, image_index, x, y - z);
    else
        draw_sprite(sprite_index, 0, x, y - z);
}
