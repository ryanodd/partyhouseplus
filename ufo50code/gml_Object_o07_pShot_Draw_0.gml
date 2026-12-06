var _image_index = 0;

if (phase || sprite_index == s07_pFireWave)
    _image_index = image_index;

var _xscale = image_xscale;

if (faceLeft)
    _xscale *= -1;

draw_sprite_ext(sprite_index, _image_index, x, y, _xscale, image_yscale, image_angle, image_blend, image_alpha);
