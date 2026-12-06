var _face;

if (!faceLeft)
    _face = 1;
else
    _face = -1;

draw_sprite_ext(sprite_index, image_index, x, y, _face, image_yscale, image_angle, image_blend, image_alpha);
