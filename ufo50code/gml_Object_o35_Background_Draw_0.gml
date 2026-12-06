var _gridLock = 1;

if (o35_Game.descending == 0 && o35_Game.isFlying == 0)
    _gridLock = 8;

if (o35_Game.currentEnviron == 1)
    draw_sprite(s35_2_BackgroundB, 0, round(x / _gridLock) * _gridLock, round(y / _gridLock) * _gridLock);
else if (o35_Game.currentEnviron == 2)
    draw_sprite(s35_3_BackgroundB, 0, round(x / _gridLock) * _gridLock, round(y / _gridLock) * _gridLock);
else
    draw_sprite(sprite_index, 0, round(x / _gridLock) * _gridLock, round(y / _gridLock) * _gridLock);
