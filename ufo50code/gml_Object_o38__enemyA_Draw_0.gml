if (!active)
    exit;

if (dflash == 1)
{
    scrSpriteColored(sprite_index, image_index, x, y, face, 1, 16777215);
    dflash = 0;
}
else
{
    draw_sprite_ext(sprite_index, image_index, x, y, face, 1, 0, c_white, 1);
}
