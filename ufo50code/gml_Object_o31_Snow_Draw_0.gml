if (state != 1)
    draw_self();
else
    draw_sprite(sprite_index, image_index, x + scrIRandomRange(-1, 1), y + scrIRandomRange(-1, 1));
