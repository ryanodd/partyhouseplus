event_inherited();
depth = 101;
image_speed = 0.2;
origSpeed = 1;
speed = origSpeed;
noLeech = true;
checkDist = 16;

if (instance_place(x + checkDist, y, o07_Path))
    direction = 0;
else if (instance_place(x, y - checkDist, o07_Path))
    direction = 90;
else if (instance_place(x - checkDist, y, o07_Path))
    direction = 180;
else
    direction = 270;

maxHP = 9999;
hp = maxHP;
damage = 20;
