scrFlickerInit(id);
isFlickering = true;
resources = 3;

if (global.cheatID == 2)
    resources = 99999;

hitTimer = 0;
image_speed = 0;
depth = 2000;
w = instance_create(x, y, o33_WallUpLeft);
w.owner = id;
w = instance_create(x + 32, y, o33_WallUpRight);
w.owner = id;
w = instance_create(x, y + 32, o33_WallLeftSmall);
w.owner = id;
w = instance_create(x + 48, y + 32, o33_WallRightSmall);
w.owner = id;
w = instance_create(x, y + 48, o33_WallDownLeft);
w.owner = id;
w = instance_create(x + 32, y + 48, o33_WallDownRight);
w.owner = id;
