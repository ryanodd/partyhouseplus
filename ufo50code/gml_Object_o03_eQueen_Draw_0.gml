if ((dflash % 10) < 5)
    draw_sprite_ext(sprite_index, image_index, x, y, face, 1, 0, c_white, 1);

if (dflash > 0)
    dflash--;

if (tShot >= 165)
{
    if ((t % 3) != 0)
        draw_sprite(s03_Circle, 1, (x + (20 * face)) - 8, (y + 26) - 8);
}
