if (o41_Game.microInterior)
{
    if (!locked)
        draw_sprite(s41_MicroDoor, 1, x - 32, y - 16);
    else
        draw_sprite(s41_MicroDoor, 3, x - 32, y - 16);
}
else if (!locked)
{
    draw_sprite(s41_MicroDoor, 0, x - 32, y - 16);
}
else
{
    draw_sprite(s41_MicroDoor, 2, x - 32, y - 16);
}
