draw_sprite_ext(sprite_index, image_index, x, y, face, 1, 0, c_white, 1);

if (state == 2)
{
    if ((t % 8) > 3)
        draw_sprite(s24_FamiliarWarn, 0, x, y - 16);
}
