with (o04_LandFlash)
{
    if (timer == -1 || (floor(timer / 8) % 2) == 1)
        draw_self();
    else
        scrSpriteColored(sprite_index, image_index, x, y, 1, 1, 16777215);
}
