if (!scrOnScreenEx(0))
    exit;

if (!active)
    exit;

draw_sprite_ext(sprite_index, image_index, x, y, face, 1, 0, c_white, 1);
