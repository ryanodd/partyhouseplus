if (dFlash == 1 || dFlash == 2 || dFlash == 5 || dFlash == 6)
    scrSpriteColored(sprite_index, image_index, x, y, 1, 1, global.palette[9]);
else
    draw_self();

if (dFlash > 0)
    dFlash--;
