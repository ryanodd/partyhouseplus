if (state == 2 && (t % 8) > 3)
{
    draw_sprite(sprite_index, image_index, x, y);
}
else if (state == 11)
{
    draw_sprite(sprite_index, image_index, x + scrIRandomRange(-1, 1), y);
}
else if (state > 9)
{
    if (dFlash == 0)
        draw_self();
    else
        dFlash = 0;
}
