if (state == 0)
{
    if (t <= 20)
        draw_sprite(sprite_index, 0, xx, y);
    else
        draw_sprite(sprite_index, 1, xx, y);
}
else
{
    event_inherited();
}
