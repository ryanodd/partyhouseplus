if (team == RED)
    draw_self();
else
    draw_sprite_ext(sprite_index, image_index, x + 32, y, -image_xscale, image_yscale, image_angle, image_blend, image_alpha);
