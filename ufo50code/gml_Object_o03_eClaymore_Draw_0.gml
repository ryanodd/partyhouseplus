var _img = image_index;

if (state == 0 && (tFlick == 30 || tFlick == 31))
    _img = 1;

draw_sprite(sprite_index, _img, round(x), floor(y));
