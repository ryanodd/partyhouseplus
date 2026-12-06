scrSfx(sfx_collect00, 80);

if (o15_Game.level == 3)
    o15_Game.key3 = true;
else if (o15_Game.level == 2)
    o15_Game.key2 = true;
else
    o15_Game.key1 = true;

var _numKeys = o15_Game.key1 + o15_Game.key2 + o15_Game.key3;

if (_numKeys >= o15_Game.GARDEN_GOAL)
    scrWin(global.GARDEN_WIN);

with (other)
    instance_destroy();
