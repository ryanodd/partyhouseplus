var _gridLock = 1;

if (o35_Game.descending == 0 && o35_Game.isFlying == 0)
    _gridLock = 8;

y = ystart + ((134 + o35_Background.y) - o35_Background.ystart);
y = round(y / _gridLock) * _gridLock;
