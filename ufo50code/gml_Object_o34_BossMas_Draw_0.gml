var _xOffset = 0;

if (global.halfTime && state == 20)
    _xOffset = scrIRandomRange(-3, 3);

draw_sprite(s34_BossBody, 0, (xEye - 16) + _xOffset, yEye - 32);

if (state == 20)
    draw_sprite(s34_BossEye, 2, xEye + _xOffset, yEye);
