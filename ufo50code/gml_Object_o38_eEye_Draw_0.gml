if (state == 0 && t > 30 && (t % 5) < 3)
    scrSpriteColored(sprite_index, image_index, x, y, 1, 1, global.palette[3]);
else
    event_inherited();
