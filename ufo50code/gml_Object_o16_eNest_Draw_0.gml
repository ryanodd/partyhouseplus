if (dir == -1)
{
    event_inherited();
}
else if (dFlash > 0)
{
    if ((dFlash % 3) != 0)
        draw_sprite_ext(sprite_index, image_index, x, y + 16, 1, -1, 0, c_white, 1);
    
    dFlash--;
}
else
{
    draw_sprite_ext(sprite_index, image_index, x, y + 16, 1, -1, 0, c_white, 1);
}
