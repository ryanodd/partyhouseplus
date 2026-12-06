var xscale = 1;

if (faceLeft)
    xscale = -1;

var _angle = 0;

if (animState == ANIM_SPIN)
    _angle = (((y + x) div 8) * 90) % 360;
else
    _angle = 0;

if (blinkToggle)
    draw_sprite_ext(sprite_index, animState, x, y, xscale, image_yscale, _angle, image_blend, image_alpha);

if ((animState == ANIM_DASH || animState == (ANIM_DASH + 1)) && (round(x % 16) != 0 || (moveCount % 2) == 0))
    draw_sprite_ext(sprite_index, ANIM_DASH + 2, x + (xscale * 16), y, xscale, image_yscale, _angle, image_blend, image_alpha);
