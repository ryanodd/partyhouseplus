if (dashTimer && dashDir != UP && dashDir != UP_LEFT && dashDir != UP_RIGHT)
{
    if ((dashTimer % 3) == 0)
        scrSpriteColored(sprite_index, image_index - 3, x - (6 * deltaX), y - (6 * deltaY), image_xscale, 1, global.palette[17]);
    
    if ((dashTimer % 2) == 0)
        scrSpriteColored(sprite_index, image_index - 2, x - (4 * deltaX), y - (4 * deltaY), image_xscale, 1, global.palette[9]);
    
    scrSpriteColored(sprite_index, image_index - 1, x - (2 * deltaX), y - (2 * deltaY), image_xscale, 1, 16777215);
}

draw_sprite(s30_Shadow, 0, x, y + 2);

if (hurtTimer && (hurtTimer % 3) == 0 && !dashTimer)
{
    gpu_set_fog(true, c_white, 0, 0);
    draw_sprite_ext(sprite_index, image_index, x, y + hoverY, 1, 1, 0, c_white, 1);
    gpu_set_fog(false, c_white, 0, 0);
}
else
{
    draw_sprite_ext(sprite_index, image_index, x, y + hoverY, 1, 1, 0, c_white, 1);
}

if (dashTimer && (dashDir == UP || dashDir == UP_LEFT || dashDir == UP_RIGHT))
{
    scrSpriteColored(sprite_index, image_index - 1, x - (2 * deltaX), y - (2 * deltaY), image_xscale, 1, 16777215);
    
    if ((dashTimer % 2) == 0)
        scrSpriteColored(sprite_index, image_index - 2, x - (4 * deltaX), y - (4 * deltaY), image_xscale, 1, global.palette[9]);
    
    if ((dashTimer % 3) == 0)
        scrSpriteColored(sprite_index, image_index - 3, x - (6 * deltaX), y - (6 * deltaY), image_xscale, 1, global.palette[17]);
}
