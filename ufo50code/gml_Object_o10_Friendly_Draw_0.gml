if (faceLeft)
    draw_sprite_ext(sprite_index, (type * 3) + animFrame, x, y, -1, 1, image_angle, image_blend, image_alpha);
else
    draw_sprite(sprite_index, (type * 3) + animFrame, x, y);
