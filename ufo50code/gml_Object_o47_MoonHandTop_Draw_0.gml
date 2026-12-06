if (shake > 0)
{
    shake--;
    draw_sprite(sprite_index, image_index, x + scrIRandomRange(-2, 2), y + scrRandomRange(-2, 2));
}
else
{
    event_inherited();
}
