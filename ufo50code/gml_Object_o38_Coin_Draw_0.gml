if (flash == 0)
{
    if (t < 225 || global.halfTime)
        draw_sprite(sprite_index, image_index, round(x), round(y));
}
else
{
    scrSpriteColored(sprite_index, image_index, x, y, 1, 1, 16777215);
    flash--;
}
