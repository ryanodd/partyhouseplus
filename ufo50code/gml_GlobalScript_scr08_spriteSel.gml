function scr08_spriteSel()
{
    if (z > 64)
        image_index = 6;
    else if (z > 40)
        image_index = 5;
    else if (z > 24)
        image_index = 4;
    else if (z > 16)
        image_index = 3;
    else if (z > 8)
        image_index = 2;
    else if (z > 0)
        image_index = 1;
    else
        image_index = 0;
}
