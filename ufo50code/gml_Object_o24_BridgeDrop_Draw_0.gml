for (var i = 0; i < 5; i++)
{
    if (ydraw[i])
        draw_sprite_part(sprite_index, image_index, 16 * i, 0, 16, 8, x + (16 * i), y + yoff[i]);
}
