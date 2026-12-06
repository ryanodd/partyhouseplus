if ((timer % 10) < 4 || timer > 60)
    draw_self();
else
    scrSpriteColored(sprite_index, image_index, x, y, 1, 1, global.palette[2]);
