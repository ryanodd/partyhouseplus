if (state == 0 && (t % 8) < 2)
    scrSpriteColored(sprite_index, image_index, x, y, 1, 1, global.palette[9]);
else
    draw_self();
