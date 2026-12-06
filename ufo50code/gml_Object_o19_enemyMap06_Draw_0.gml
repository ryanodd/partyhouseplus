if (spd == 0)
{
    if ((t % 5) > 1)
        draw_sprite(sprite_index, image_index, xWarp, yWarp + ySin);
}
else
{
    draw_self();
}
