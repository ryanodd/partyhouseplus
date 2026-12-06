event_inherited();
spd = 0.5;
cooldown = 60;
var dir = 0;

while ((dir % 90) == 0)
    dir = scrIRandomRange(0, 35) * 10;

xsp = lengthdir_x(spd, dir);
ysp = lengthdir_y(spd, dir);
dirAim = dir;
turn = 120;
image_speed = 0.16666666666666666;
