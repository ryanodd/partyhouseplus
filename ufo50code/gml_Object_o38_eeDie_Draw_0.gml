if (dAnim == -1 && t > (tMax - 10) && (t % 3) == 0)
    exit;

draw_sprite_ext(sprite_index, image_index, floor(x), floor(y), face, 1, 0, c_white, 1);
