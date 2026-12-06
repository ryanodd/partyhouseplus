draw_sprite(s09_ShadowBig, 0, x, y);
var _y = y;

if (t > 0)
    _y += scrIRandom(ceil(t * 0.5));

draw_sprite(sprite_index, image_index, x, _y);
