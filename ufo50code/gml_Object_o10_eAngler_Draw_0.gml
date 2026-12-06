if (faceLeft)
    image_xscale = -1;
else
    image_xscale = 1;

var _draw = false;
var _inShadow = false;
var _px = -999;
var _pfaceleft = false;
var _dist = 9999;

if (instance_exists(o10_Player))
{
    _px = o10_Player.x;
    _pfaceleft = o10_Player.faceLeft;
    _dist = point_distance(o10_Player.x, o10_Player.y, x, y);
}

if (_dist < 96)
{
    if ((x > _px && _pfaceleft) || (x < _px && !_pfaceleft))
        inDarkness = approach(inDarkness, 1, 0.1);
    else
        inDarkness = approach(inDarkness, 0, 0.05);
    
    if (_dist < 72 || (moveCount % 2) == 0)
        _draw = true;
    
    if ((inDarkness % 1) != 0)
        _inShadow = moveCount % 2;
    else
        _inShadow = inDarkness;
}
else
{
    inDarkness = approach(inDarkness, 1, 0.1);
    
    if ((inDarkness % 1) != 0 && (moveCount % 2) == 0)
        _draw = true;
}

if (_draw && !(blinkToggle && blink))
{
    if (_inShadow)
        scrSpriteColored(sprite_index, image_index, x, y, image_xscale, image_yscale, 0);
    else
        draw_self();
}

draw_sprite_ext(s10_AnglerBulb, moveCount, x, y, image_xscale, image_yscale, 0, global.palette[0], 1);
