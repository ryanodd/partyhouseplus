if (room == rm07_GravGuns)
{
    var _xside = (x % o07__Game.screenWidth) > (o07__Game.screenWidth * 0.5);
    var _la = ds_grid_get(o07__Game.areaGrid, floor(x / o07__Game.screenWidth) - !_xside, floor(y / o07__Game.screenHeight));
    var _ra = ds_grid_get(o07__Game.areaGrid, floor(x / o07__Game.screenWidth) + _xside, floor(y / o07__Game.screenHeight));
    leftArea = _la;
    rightArea = _ra;
}
else
{
    var _xside = (x % o07__Game.screenWidth) > (o07__Game.screenWidth * 0.5);
    var _la = ds_grid_get(o07__Game.areaGrid, floor(x / o07__Game.screenWidth) - !_xside, floor(y / o07__Game.screenHeightEx));
    var _ra = ds_grid_get(o07__Game.areaGrid, floor(x / o07__Game.screenWidth) + _xside, floor(y / o07__Game.screenHeightEx));
    leftArea = _la;
    rightArea = _ra;
}
