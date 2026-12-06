if (!verify(o21_Game))
    exit;

if (color)
{
    scrSpriteColored(sprite_index, 0, x, y, 1, 1, global.palette[color]);
    scrSpriteColored(sprite_index, 0, x - (2 * o21_Game.windDirection), y - 2, 1, 1, global.palette[color]);
    scrSpriteColored(sprite_index, 0, x - (4 * o21_Game.windDirection), y - 4, 1, 1, global.palette[color]);
}
else
{
    if (image_index == 2)
    {
        draw_sprite(sprite_index, image_index, x - (4 * o21_Game.windDirection), y - 4);
        draw_sprite(sprite_index, image_index, x - (2 * o21_Game.windDirection), y - 2);
    }
    
    draw_self();
}
