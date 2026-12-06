if (room == rm07_GravGuns)
    myScreen = ((x div o07__Game.screenWidth) * 100) + (y div o07__Game.screenHeight);
else
    myScreen = ((x div o07__Game.screenWidth) * 100) + (y div o07__Game.screenHeightEx);

if (room == rm07_GravGuns)
    currArea = ds_grid_get(o07__Game.areaGrid, x div o07__Game.screenWidth, y div o07__Game.screenHeight);
else
    currArea = ds_grid_get(o07__Game.areaGrid, x div o07__Game.screenWidth, y div o07__Game.screenHeightEx);

if (o07__Game.permaSwitch[0] == currArea || o07__Game.permaSwitch[1] == currArea || o07__Game.permaSwitch[2] == currArea || o07__Game.permaSwitch[3] == currArea)
{
    on = true;
    unlocked = true;
    image_index = 1;
    event_user(0);
}
