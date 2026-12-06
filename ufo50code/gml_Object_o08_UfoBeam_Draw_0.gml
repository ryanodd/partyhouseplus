if (direction == 90 || direction == 270)
    draw_sprite_ext(sprite_index, image_index, xP, yP, 1, 1, 90, c_white, 1);
else
    draw_sprite(sprite_index, image_index, xP, yP);
