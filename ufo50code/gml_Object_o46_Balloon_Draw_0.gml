if (invincible)
{
    if (global.halfTime)
        scrSpriteColored(sprite_index, image_index, round(x), round(y), 1, 1, 16777215);
}
else if (t < 240 || global.halfTime)
{
    draw_sprite(sprite_index, image_index, round(x), round(y));
}
