event_inherited();
dir = 90;

if (place_meeting(x, y - 1, oBlockPar))
    dir = 270;

rDir = scrIRandomRange(15, 45) * scrChoose(-1, 1);
spd = 2;
track = 0.7;
image_speed = 0.05;

if (instance_exists(o19_Mas))
    scrSfx(o19_Mas.soundMapEnemySpawn, 25);
