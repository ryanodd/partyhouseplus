if (yOff != 0)
{
    if ((yOff % 6) < 3)
        draw_sprite(sprite_index, type, x, y - ceil(yOff * 0.25));
}
else
{
    draw_sprite(sprite_index, type, x, y);
}
