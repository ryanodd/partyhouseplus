draw_sprite_ext(sprite_index, image_index, x, y, face, 1, 0, c_white, 1);

if (!on)
    exit;

for (var i = 1; i <= size; i++)
    draw_sprite_ext(s38_MagBeam, img, x + (16 * i * face), y, face, 1, 0, c_white, 1);
