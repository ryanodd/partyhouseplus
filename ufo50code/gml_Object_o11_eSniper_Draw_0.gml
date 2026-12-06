if (!active)
    exit;

if (!scrOnScreenEx(0))
    exit;

draw_sprite_ext(sprite_index, image_index, x, y, face, 1, 0, c_white, 1);

if (state == 3 && (t % 3) != 0)
    draw_sprite(sWCircle, 3, x + (10 * face), y + 7);
