if (tt < 510 || (tt % 3) > 1)
{
    if (t > 2)
        draw_sprite(sprite_index, image_index, round(x), round(y));
    else
        scrSpriteColored(sprite_index, image_index, round(x), round(y), 1, 1, 16777215);
}
