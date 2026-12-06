if (bFlash == 0)
{
    draw_sprite_ext(sprite_index, image_index, round(x), round(y), face, 1, 0, c_white, 1);
}
else
{
    scrSpriteColored(sprite_index, image_index, round(x), round(y), face, 1, 16777215);
    bFlash = 0;
}
