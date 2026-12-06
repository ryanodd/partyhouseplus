if (state == 0)
    draw_sprite(sprite_index, image_index, x, y + yd);
else if (!(state == 30 && (t % 4) == 0))
    event_inherited();
