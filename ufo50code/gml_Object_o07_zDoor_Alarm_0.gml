var exitCollider = instance_create(x + 16, y, o07__ExitArea);
exitCollider.alarm[0] = -1;

if (room == rm07_GravGuns)
{
    var _xside = (x % o07__Game.screenWidth) > (o07__Game.screenWidth * 0.5);
    var _la = ds_grid_get(o07__Game.areaGrid, (x div o07__Game.screenWidth) - !_xside, y div o07__Game.screenHeight);
    var _ra = ds_grid_get(o07__Game.areaGrid, (x div o07__Game.screenWidth) + _xside, y div o07__Game.screenHeight);
    exitCollider.leftArea = _la;
    exitCollider.rightArea = _ra;
}
else
{
    var _xside = (x % o07__Game.screenWidth) > (o07__Game.screenWidth * 0.5);
    var _la = ds_grid_get(o07__Game.areaGrid, (x div o07__Game.screenWidth) - !_xside, y div o07__Game.screenHeightEx);
    var _ra = ds_grid_get(o07__Game.areaGrid, (x div o07__Game.screenWidth) + _xside, y div o07__Game.screenHeightEx);
    exitCollider.leftArea = _la;
    exitCollider.rightArea = _ra;
}
