if (invincibility > 0 && (invincibility % 20) > 10)
    exit;

draw_sprite_ext(sprite_index, image_index, x, y, xFace, image_yscale, image_angle, image_blend, image_alpha);
