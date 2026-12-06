var _sprite;

if (num == 0)
    _sprite = s31_FxExplosionSmallP1;
else
    _sprite = s31_FxExplosionSmallP2;

draw_sprite(_sprite, step, x - 8, y - 8);
draw_sprite(_sprite, step, x - 8, y + 8);
draw_sprite(_sprite, step, x + 8, y - 8);
draw_sprite(_sprite, step, x + 8, y + 8);
