if ((flashing % 10) <= 5)
    draw_sprite(sprite_index, image_index, x, (y + rattle) - zHeight);
else
    scrSpriteColored(sprite_index, image_index, x, (y + rattle) - zHeight, 1, 1, 16777215);
