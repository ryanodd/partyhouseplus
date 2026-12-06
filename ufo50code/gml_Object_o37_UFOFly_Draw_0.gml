if (shakeCount > 0)
    draw_sprite(sprite_index, image_index, x + rand(0, 2), y + rand(0, 2));
else
    draw_self();
