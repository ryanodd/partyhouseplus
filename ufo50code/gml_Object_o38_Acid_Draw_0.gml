if (!flip)
{
    if (t < 2 || (t > 3 && t < 6))
        draw_sprite(sprite_index, 1, x, y);
    else
        draw_sprite(sprite_index, 0, x, y);
}
else if (t < 2 || (t > 3 && t < 6))
{
    draw_sprite_ext(sprite_index, 1, x, y + 24, 1, -1, 0, c_white, 1);
}
else
{
    draw_sprite_ext(sprite_index, 0, x, y + 24, 1, -1, 0, c_white, 1);
}
