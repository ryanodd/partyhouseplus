if (!active)
    exit;

if (!scrOnScreenEx(0))
    exit;

if (state == 1)
{
    if ((t % 3) != 0)
        draw_sprite_ext(sprite_index, image_index, x, y, face, 1, 0, c_white, 1);
}
else if (state == 2)
{
    if (t < 420 || (t % 3) != 0)
        draw_sprite_ext(sprite_index, image_index, x, y, face, 1, 0, c_white, 1);
}
