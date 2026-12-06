if (!active)
    exit;

if (!scrOnScreenEx(0))
    exit;

draw_sprite_ext(sprite_index, image_index, x, y, face, 1, rot, c_white, 1);
