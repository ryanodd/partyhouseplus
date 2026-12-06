if (!blinkToggle)
{
    if (on_ground)
        draw_sprite_ext(sprite_index, 1, x, y, face, 1, 0, c_white, 1);
    else
        draw_sprite_ext(sprite_index, 0, x, y, face, 1, 0, c_white, 1);
}
