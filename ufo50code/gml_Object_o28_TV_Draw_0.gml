draw_self();

if (t > 0)
{
    if (lap != 8)
        draw_text(x + 4, y + 4, string(8 - lap));
    else if ((t % 3) != 0)
        draw_sprite(sprite_index, 1, x, y);
}
