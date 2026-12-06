if (faceLeft)
    image_xscale = -1;
else
    image_xscale = 1;

var _frame;

if (state == 2)
    _frame = image_index;
else
    _frame = 0;

if (blink > 0 && blinkToggle)
    exit;

draw_sprite(sprite_index, _frame, x, y);
