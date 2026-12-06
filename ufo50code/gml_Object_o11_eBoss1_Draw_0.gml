if (!active)
    exit;

if (state < 10)
    exit;

if ((tDamage % 5) > 3)
    exit;

draw_sprite_ext(sprite_index, image_index, x + xShake, y, face, 1, 0, c_white, 1);
