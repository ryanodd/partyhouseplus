if (damageValue == 0)
{
    if ((t % 3) == 0)
        draw_sprite_ext(sprite_index, img + img2, x, y, face, 1, 0, c_white, 1);
}
else
{
    draw_sprite_ext(sprite_index, img + img2, x, y, face, 1, 0, c_white, 1);
}

if (state == 5)
{
    if ((t % 3) == 0)
        draw_sprite(s38_Bullet10, 1, xshot, yshot);
}
