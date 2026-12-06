if (dFlash > 0)
{
    if ((dFlash % 3) != 0)
    {
        if ((dir % 90) == 0)
            draw_sprite_ext(sprite_index, image_index, x, y, 1, 1, dir - 90, c_white, 1);
        else
            draw_sprite_ext(sprite_index, image_index, x, y, 1, 1, dir - 135, c_white, 1);
    }
    
    dFlash--;
}
else if ((dir % 90) == 0)
{
    draw_sprite_ext(sprite_index, image_index, x, y, 1, 1, dir - 90, c_white, 1);
}
else
{
    draw_sprite_ext(sprite_index, image_index, x, y, 1, 1, dir - 135, c_white, 1);
}
