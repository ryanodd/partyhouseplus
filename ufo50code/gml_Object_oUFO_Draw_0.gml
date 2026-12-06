if (fuelDist == 0)
{
    if (!flash)
    {
        if (damaged == 0 || (damaged % 3) != 0)
            draw_self();
    }
    else
    {
        scrSpriteColored(sprite_index, image_index, x, y, 1, 1, 16777215);
        flash = false;
    }
}
else if (fuelDist == 1)
{
    scrSpriteColored(sprite_index, image_index, x - 2, y, 1, 1, 16777215);
    fuelDist = 2;
}
else if (fuelDist == 2)
{
    scrSpriteColored(sprite_index, image_index, x + 2, y, 1, 1, 16777215);
    fuelDist = 0;
}
