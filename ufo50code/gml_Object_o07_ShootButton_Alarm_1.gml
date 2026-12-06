if (room == rm07_GravGuns)
    myScreen = ((x div o07__Game.screenWidth) * 100) + (y div o07__Game.screenHeight);
else
    myScreen = ((x div o07__Game.screenWidth) * 100) + (y div o07__Game.screenHeightEx);

if (!forceInvis)
    visible = true;

image_index = 0;
