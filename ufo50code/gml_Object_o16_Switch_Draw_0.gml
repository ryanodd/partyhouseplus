if (!init)
    exit;

draw_self();

if (image_index > 0)
{
    draw_sprite(sprite_index, 3, xDoor, yDoor - 16);
    draw_sprite(sprite_index, 3, xDoor, yDoor + 32);
}
