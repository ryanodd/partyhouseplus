scrInputClear();
EVENT_DEBUG = 0;
itemBank = array_create(10, false);
ITEM_BLOOD_SWORD = 0;
ITEM_NECKLACE = 1;
ITEM_PIN = 2;
ITEM_UMBRELLA = 3;
ITEM_CLIMB_CANDY = 4;
ITEM_KEY = 5;
ITEM_TRASH = 6;
ITEM_ROD = 7;
ITEM_BAT_ORB = 8;
p1 = instance_create(x + 8, y + 8, o40_Player);

with (p1)
{
    state = 0;
    attPower = 1;
    climbSpeed = 2;
    weapon = 0;
    face = 1;
}

var _xv = scrQuantize(p1.x, 256, 1) - 64;
var _yv = scrQuantize(p1.y, 192, 1) - 16;
set_view(_xv, _yv);
skullghost = instance_create(384, 96, o40_Skullghost);
gameover = false;
gameend = 0;
tTrans = 0;
life = 6;
points = 0;
tEnd = 0;
tSpawn = 0;
reSpawn = 0;
rTrans = 0;
scrLoadGame();
scrResetSpeedRun();
GARDEN_GOAL = 25;
depth = -100;
