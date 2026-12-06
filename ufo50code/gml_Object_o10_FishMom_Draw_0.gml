if (o10_Game.boss != -4 || global.g10_bosslightExists)
    scrSpriteColored(sprite_index, image_index, x, y, image_xscale, image_yscale, global.palette[30]);
else
    draw_self();
