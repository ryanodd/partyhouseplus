if (!active)
    exit;

if (!scrOnScreenEx(0))
    exit;

draw_sprite_ext(sprite_index, image_index, x, y, sign(xsp), 1, 0, c_white, 1);

if (state == 0)
    draw_sprite(s11_Rock, 0, x, y + 15);
