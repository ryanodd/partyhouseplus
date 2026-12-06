if (dFlash == 0)
{
    if (tFlash < 2 && active == 1)
    {
        if (face == 1)
            draw_sprite(sprite_index, image_index + 2, x, y);
        else
            draw_sprite_ext(sprite_index, image_index + 2, x + 16, y, -1, 1, 0, c_white, 1);
    }
    else if (face == 1)
    {
        draw_self();
    }
    else
    {
        draw_sprite_ext(sprite_index, image_index, x + 16, y, -1, 1, 0, c_white, 1);
    }
}
else
{
    dFlash = 0;
}
