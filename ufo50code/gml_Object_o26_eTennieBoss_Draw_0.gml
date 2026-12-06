var _face;

if (!faceLeft)
    _face = 1;
else
    _face = -1;

var _x = x;
var _sprite = sprite_index;

if (blink > 0)
{
    _sprite = damageSprite;
    
    if (blink > 30)
        _x += scrChoose(-2, 2);
}

draw_sprite_ext(_sprite, image_index, floor(_x), floor(y), _face, 1, 0, c_white, 1);
