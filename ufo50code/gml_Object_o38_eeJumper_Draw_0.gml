if (state == 0)
{
    draw_sprite_part(sprite_index, image_index, 0, 0, 16, 8, x - 8, y - 16);
}
else if (state == 2)
{
    if (life == -1)
    {
        var ysiz = min(ybar - y, 32);
        draw_sprite_part(sprite_index, image_index, 0, 0, 16, ysiz, x - 8, y - 16);
    }
    else
    {
        event_inherited();
    }
}
else if (state >= 10)
{
    event_inherited();
}
