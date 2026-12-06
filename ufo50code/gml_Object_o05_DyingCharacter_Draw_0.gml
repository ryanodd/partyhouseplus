if (animationStep == 0)
    draw_self();
else if (animationStep == 1)
    scrSpriteColored(sprite_index, 0, x, y, 1, 1, 0);
else if (animationStep == 2)
    scrSpriteColored(sprite_index, 0, x, y, 1, 1, 16777215);
