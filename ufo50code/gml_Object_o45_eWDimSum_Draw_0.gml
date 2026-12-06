if (moveCount < 30 && ((moveCount div 2) % 2) == 0)
    scrSpriteColored(sprite_index, image_index, x, y, image_xscale, image_yscale, 16777215);
else
    draw_self();
