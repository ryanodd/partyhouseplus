if (dflash == 0)
{
    draw_sprite_ext(sprite_index, image_index, floor(x), floor(y), face, 1, 0, c_white, 1);
}
else
{
    scrSpriteColored(sprite_index, image_index, floor(x), floor(y), face, 1, 16777215);
    dflash = 0;
}
