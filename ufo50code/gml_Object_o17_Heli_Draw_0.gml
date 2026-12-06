if (state == 0)
{
}
else if (state == 1)
{
    draw_sprite(sprite_index, image_index, x, y - z);
}
else if (state == 2)
{
    event_inherited();
}
