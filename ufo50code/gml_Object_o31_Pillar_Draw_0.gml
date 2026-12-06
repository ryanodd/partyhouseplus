if (state < 3 || t < 150 || (t % 6) < 3)
{
    if (face == -1 && state > 1)
        draw_sprite_ext(sprite_index, image_index, x + 16, y, face, 1, 0, c_white, 1);
    else
        draw_self();
}
