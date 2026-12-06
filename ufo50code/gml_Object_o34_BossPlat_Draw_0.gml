if (type < 3)
{
    for (i = 0; i < (3 - type); i++)
    {
        var iy = y + 48 + (32 * i);
        draw_sprite(s34_BossTentacle, 0, x + 32, iy);
        draw_sprite(s34_BossTentacle, 0, x + 32, iy + 16);
    }
}

draw_self();
