with (o44_Resource)
    draw_sprite(s44_Shadow, 0, x, y);

with (o44__Enemy)
{
    if (flying)
        draw_sprite(s44_Shadow, 0, x, y + 4);
}
