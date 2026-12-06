if (state == 0)
{
    if (tImg > 10)
        draw_sprite(sprite_index, 2, x, y);
}
else
{
    draw_sprite_ext(sprite_index, image_index, x, y, face, 1, 0, c_white, 1);
}
