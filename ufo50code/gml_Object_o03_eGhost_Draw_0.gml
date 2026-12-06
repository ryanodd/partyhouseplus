if (dFlash == 1)
{
    scrSpriteColored(sprite_index, image_index, x, y, 1, 1, 16777215);
    dFlash = 0;
}
else if (tFlash != 0)
{
    draw_self();
}
