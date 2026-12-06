if (dFlash == 0)
{
    draw_self();
}
else
{
    scrSpriteColored(sprite_index, image_index, x, y, 1, 1, 16777215);
    dFlash = 0;
}
