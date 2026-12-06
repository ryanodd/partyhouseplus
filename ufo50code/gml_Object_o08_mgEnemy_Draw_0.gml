if (!blinkToggle)
{
    if (moveType == MOVE_FISH && dir == DIR_LEFT)
        draw_sprite(sprite_index, image_index + 1, x, y);
    else
        draw_self();
}
