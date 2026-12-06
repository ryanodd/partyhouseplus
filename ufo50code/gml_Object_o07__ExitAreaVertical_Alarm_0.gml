var _rh = o07__Game.screenHeight;

if (room != rm07_GravGuns)
    _rh = o07__Game.screenHeightEx;

var _yside = (y % _rh) > (_rh * 0.5);
var _ua = ds_grid_get(o07__Game.areaGrid, x div o07__Game.screenWidth, (y div _rh) - !_yside);
var _da = ds_grid_get(o07__Game.areaGrid, x div o07__Game.screenWidth, (y div _rh) + _yside);
upArea = _ua;
downArea = _da;
