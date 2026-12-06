if (moveDirection == UP)
    draw_self();
else if (moveDirection == DOWN)
    draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, -image_yscale, image_angle, image_blend, image_alpha);
