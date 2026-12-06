if (shakeCount > 0)
    draw_sprite(sprite_index, image_index, (x + rand(0, 1)) - rand(0, 1), y);
else
    draw_sprite(sprite_index, image_index, x, y);
