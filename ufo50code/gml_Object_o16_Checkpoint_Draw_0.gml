draw_self();

if (tGhost > 0)
{
    if (active && (tGhost % 6) < 3)
        draw_sprite(sprite_index, 2, x, y - 16);
}
