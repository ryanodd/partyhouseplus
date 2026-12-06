if (state == 0)
{
    if (global.halfTime)
        scrSpriteColored(sprite_index, image_index, xP + tWarp, yP, 1, 1, 16777215);
    else
        scrSpriteColored(sprite_index, image_index, xP - tWarp, yP, 1, 1, 16777215);
}

if (state == 10)
    event_inherited();
